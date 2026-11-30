`timescale 1ns/1ps
`include "neat_config.vh"       // generated: NEAT_H, NEAT_SRAM_NEURONS (the neurons with input weights in the SRAM)
`include "neat_weights.vh"      // generated: the shared constant weights as modules (neat_rom)
// NEAT Open Hardware Challenge: the alternative baseline, constants, an SRAM22 block and latches in one circuit.
//
// An event-driven integer SNN: 96 inputs -> H recurrent LIF neurons -> 2 non-spiking leaky integrators, int8 weights,
// bit-exact with pipeline/snn_int.py. Per bin, saturating adds in this order:
//   v[j] += W1[c][j]   for every event c of the bin, in arrival order (ascending channel)
//   v[j] += Wr[k][j]   for every neuron k that fired in the previous bin
//   v[j] += B[j]       the bias row
//   vl = v - (v >>> K1);  s = (vl >= THETA);  v = s ? 0 : vl
//   o[i] = o[i] - (o[i] >>> K2);  then o[i] = sat(o[i] + W2[j][i]) for every firing neuron j, ascending
//   out_x = o[0], out_y = o[1], sign-extended to 32 bits
//
// Storage: the input weights of neurons 0..NS-1 are per session and live in one SRAM22 block (channel c, word w at
// address c * NS/4 + w holds the weights of neurons 4w..4w+3); the input weights of neurons NS..H-1 and the recurrent
// weights are shared by the sessions and hardwired (neat_rom, one ROM column module per neuron); the bias row and the
// two W2 columns are per session in latches. Memory map of the configuration port (32-bit words): addresses 0..2047
// are the SRAM block; word w of latch row r is at 32 r + w (row 96 the bias, rows 97+H and 98+H the W2 columns, H/4
// words each).
//
// Pipeline: the row of an event is assembled in the row register from the ROM (one cycle) and from the SRAM (NS/4
// words, one per cycle), then added to all H membranes in one cycle; the recurrent rows and the bias row take one
// cycle each. On the tick: the recurrent rows, the bias row, leak/threshold/reset of all neurons, W2 of each spiking
// neuron, out_valid. The SRAM's output reaches the row register through a small demultiplexer next to the block
// (neat_sram_demux): one gated bus per group of four word slices, so that a word charges only the wires to the slices
// it can be written to. Clocking: an always-on enable register drives the core clock gate (the core is unclocked when
// idle, and clk_req is low). The row register is H/4 word slices with a gate each, so that an SRAM word clocks 32
// flip-flops and not 8H; the membrane bank, the spike registers and the outputs have their own gates; the SRAM and
// the latch write path have gates that run only while they are accessed. The core clock runs about 22 cycles per
// event (the SRAM fetch), so what it clocks in every cycle is kept small. Under synthesis (NEAT_SYNTH) the gate cells
// are instantiated directly (macro NEAT_ICG), in simulation as neat_clkgate.
`ifdef NEAT_SYNTH
  `define NEAT_ICG(name, c, e, g) sky130_fd_sc_hd__dlclkp_4 name (.CLK(c), .GATE(e), .GCLK(g));
`else
  `define NEAT_ICG(name, c, e, g) neat_clkgate name (.clk(c), .en(e), .gclk(g));
`endif
module neat_decoder #(
  parameter integer H      = `NEAT_H, // hidden neurons, from neat_config.vh (<= 128: the first-set finders below)
  parameter integer THETA  = 256,   // firing threshold
  parameter integer K1     = 4,     // membrane leak shift: v -= v >>> K1 per bin
  parameter integer K2     = 4,     // output leak shift
  parameter integer V_BITS = 14,    // membrane width
  parameter integer O_BITS = 16     // output accumulator width (<= 32)
)(
  input  wire        clk,
  input  wire        reset,       // synchronous, active high
  input  wire        cfg_valid,   // configuration write: a word of the memory map, accepted when cfg_valid & cfg_ready
  output wire        cfg_ready,
  input  wire [15:0] cfg_addr,
  input  wire [31:0] cfg_data,
  input  wire        ev_valid,
  output wire        ev_ready,
  input  wire [6:0]  ev_ch,       // 0..95
  input  wire        tick,        // one-cycle pulse after the last event of the bin
  output reg         out_valid,   // one cycle per bin
  output wire [31:0] out_x,
  output wire [31:0] out_y,
  output wire        clk_req      // 0: the clock may be stopped
);
  localparam integer WB  = 8 * H;                                // bits of a weight row
  localparam integer NW  = WB / 32;                              // 32-bit words per row: H/4
  localparam integer WSH = 5;                                    // address bits of a word in a latch row (stride 32)
  localparam integer NS  = `NEAT_SRAM_NEURONS;                   // neurons with per-session input weights (SRAM)
  localparam integer NSW = NS / 4;                               // SRAM words per input row
  localparam [7:0] ROW_BIAS = 8'd96, ROW_REC0 = 8'd97;         // rows beyond the 96 input channels
  localparam integer N_ROWS = 97 + H;                          // weight rows: inputs, bias, recurrent
  localparam [7:0] ROW_W2_0 = N_ROWS, ROW_W2_1 = N_ROWS + 1;   // W2 columns as two more rows of the memory map
  localparam [2:0] S_IDLE = 3'd0, S_FETCH = 3'd1, S_REC = 3'd2, S_TICK = 3'd3, S_SCAN = 3'd4, S_OUT = 3'd5;

  // ------------------------------------------------------------------ always-on domain (clk)
  // state, f_valid, a_valid and rd_q are written on core_clk; declared here because the clock enable reads them
  reg  [2:0] state;
  reg        en_q, tick_q, f_valid, a_valid, rd_q;
  wire       wr_busy;                                           // configuration words being written
  wire       tick_take = (state == S_IDLE) & tick_q;           // the tick is consumed when the core is idle
  wire       en_d = reset | ev_valid | tick | tick_q | (state != S_IDLE) | f_valid | a_valid | rd_q | out_valid;
  always @(posedge clk) begin
    en_q <= en_d;
    if (reset) tick_q <= 1'b0;
    else if (tick) tick_q <= 1'b1;                              // latched: the tick must be accepted unconditionally
    else if (tick_take) tick_q <= 1'b0;
  end
  assign clk_req = en_d | en_q | wr_busy;
  wire core_clk;
  `NEAT_ICG(u_icg_core, clk, en_q, core_clk)

  // ------------------------------------------------------------------ gated domain (core_clk)
  reg  [7:0]               f_row;      // weight row to fetch (ROM and, for input rows, the SRAM)
  reg  [WB-1:0]            w_row_r;    // the row being assembled / added
  reg  [4:0]               fw, fw_q;   // SRAM word of the row being fetched; the word whose data arrives this cycle
  reg  [H-1:0]             s_r;        // hidden spikes of this bin, cleared one by one in S_OUT
  reg  signed [V_BITS-1:0] v [0:H-1];
  reg  signed [O_BITS-1:0] o0, o1;
  assign out_x = {{(32-O_BITS){o0[O_BITS-1]}}, o0};
  assign out_y = {{(32-O_BITS){o1[O_BITS-1]}}, o1};
  localparam signed [V_BITS:0] V_MAX = (1 << (V_BITS - 1)) - 1;
  localparam signed [V_BITS:0] V_MIN = -(1 << (V_BITS - 1));
  localparam signed [O_BITS:0] O_MAX = (1 << (O_BITS - 1)) - 1;
  localparam signed [O_BITS:0] O_MIN = -(1 << (O_BITS - 1));

  // datapath clock gates: the membrane bank in the A stage and the tick scan; the spike registers and the outputs
  // around the tick (S_REC, S_SCAN, S_OUT and the idle cycle that takes the tick); the row register per slice below
  wire v_en = reset | a_valid | (state == S_SCAN);
  wire s_en = reset | tick_take | (state == S_REC) | (state == S_SCAN) | (state == S_OUT);
  wire v_clk, s_clk;
  `NEAT_ICG(u_icg_v, core_clk, v_en, v_clk)
  `NEAT_ICG(u_icg_s, core_clk, s_en, s_clk)

  // ------------------------------------------------------------------ configuration port and write path
  reg        wr_en_q, wr_en_q2, wr_v1, wr_v2;
  always @(posedge clk) begin wr_en_q <= cfg_valid & ~reset; wr_en_q2 <= wr_en_q; end
  assign cfg_ready = wr_en_q & (state == S_IDLE) & ~rd_q;       // a word per cycle once the write clock runs, core idle
  assign wr_busy   = wr_en_q | wr_en_q2 | wr_v1 | wr_v2;
  wire   wr_clk;                                                // runs while words arrive, plus two cycles to drain
  `NEAT_ICG(u_icg_wr, clk, wr_busy, wr_clk)
  wire        wr_take = cfg_valid & cfg_ready;
  wire        wr_sram = (cfg_addr[15:11] == 5'd0);              // addresses 0..2047: the SRAM block
  wire [7:0]  wr_row  = cfg_addr[WSH +: 8];
  wire        wr_last = (cfg_addr[WSH-1:0] == NW - 1);          // last word of a latch row
  reg  [10:0]   wr_addr_q1;                                     // an SRAM address, or the word of a latch row
  reg  [31:0]   wr_data_q1;
  reg           wr_sram_q1;
  reg  [WB-1:0] stage;                                          // the latch row being assembled
  reg           bias_we_q1, w2_we0_q1, w2_we1_q1;               // strobes: a latch row is complete
  always @(posedge wr_clk) begin
    wr_v1 <= wr_take; wr_v2 <= wr_v1;
    wr_addr_q1 <= cfg_addr[10:0]; wr_data_q1 <= cfg_data; wr_sram_q1 <= wr_sram;
    bias_we_q1 <= wr_take & wr_last & ~wr_sram & (wr_row == ROW_BIAS);
    w2_we0_q1  <= wr_take & wr_last & ~wr_sram & (wr_row == ROW_W2_0);
    w2_we1_q1  <= wr_take & wr_last & ~wr_sram & (wr_row == ROW_W2_1);
    if (wr_v1 && !wr_sram_q1) stage[32 * wr_addr_q1[WSH-1:0] +: 32] <= wr_data_q1;
  end
  // one integrated clock gate per latched row: the strobe of cycle n (last word of the row) opens the row's latches in
  // cycle n+1, when the staging register holds the complete row; the latches close half a cycle before it changes
  wire bias_gclk, w2_gclk0, w2_gclk1;
  reg  [WB-1:0] bias_lat, w2_0, w2_1;
  `NEAT_ICG(u_icg_bias, wr_clk, bias_we_q1, bias_gclk)
  `NEAT_ICG(u_icg_w2_0, wr_clk, w2_we0_q1, w2_gclk0)
  `NEAT_ICG(u_icg_w2_1, wr_clk, w2_we1_q1, w2_gclk1)
  always @* if (bias_gclk) bias_lat = stage;
  always @* if (w2_gclk0) w2_0 = stage;
  always @* if (w2_gclk1) w2_1 = stage;

  // ------------------------------------------------------------------ the SRAM block: per-session input weights
  // written word by word during the configuration (the cycle after the word was accepted), read one word per cycle
  // while an input row is fetched; its clock pulses only in those cycles
  wire        mem_we   = wr_v1 & wr_sram_q1;
  wire        mem_rd   = (state == S_FETCH);
  wire        mem_ce   = mem_we | mem_rd;
  wire [10:0] rd_addr  = f_row[6:0] * NSW + fw;                 // channel * NS/4 + word
  wire [10:0] mem_addr = mem_we ? wr_addr_q1 : rd_addr;
  wire [31:0] mem_dout;
  wire        mem_gclk, mem_clk;
  `NEAT_ICG(u_icg_mem, clk, mem_ce, mem_gclk)
  // The block's clock pin (0.29 pF) has a slew limit of 0.351 ns. Driven by the gate alone it saw 1.15 ns at the
  // typical corner. Under synthesis the gate drives the pin through two clock inverters, the second the largest of the
  // library: in OpenSTA's report the pin meets its limit at the typical (0.27 ns) and fast (0.21 ns) corners and not at
  // the slow one (0.43 ns), where no cell of the library can (flow/LESSONS.md, section 4: the macro's liberty measures
  // slews from 10 % to 90 % of the swing, the cells' liberties from 20 % to 80 %).
`ifdef NEAT_SYNTH
  wire        mem_clk_n;
  sky130_fd_sc_hd__clkinv_4  u_mem_ck0 (.A(mem_gclk), .Y(mem_clk_n));
  sky130_fd_sc_hd__clkinv_16 u_mem_ck1 (.A(mem_clk_n), .Y(mem_clk));
`else
  assign mem_clk = mem_gclk;
`endif
  sram22_2048x32m8w8 u_mem (.clk(mem_clk), .rstb(~reset), .ce(mem_ce), .we(mem_we), .wmask(4'hF), .addr(mem_addr),
                            .din(wr_data_q1), .dout(mem_dout));

  // ------------------------------------------------------------------ the hardwired weights; the row the A stage adds
  wire [WB-1:0] w_row;                                          // row f_row of the constants (SRAM part, row 96 zero)
  neat_rom u_rom (.r(f_row), .row(w_row));
  reg  a_bias;                                                  // the row in the A stage is the bias row: the latches
  wire [WB-1:0] a_row = a_bias ? bias_lat : w_row_r;
  wire f_input = f_valid & ~f_row[7] & (f_row[6:0] < 7'd96);   // an input row is being fetched (SRAM words follow)

  // events are accepted while the core is idle and awake, no tick is pending, no SRAM word is still arriving and no
  // configuration word is offered
  assign ev_ready = (state == S_IDLE) & en_q & ~tick_q & ~rd_q & ~cfg_valid & ~wr_busy;

  // ------------------------------------------------------------------ arithmetic
  function signed [V_BITS-1:0] sat_add_v(input signed [V_BITS-1:0] a, input signed [7:0] w);
    reg signed [V_BITS:0] s;
    begin
      s = {a[V_BITS-1], a} + {{(V_BITS-7){w[7]}}, w};
      if (s > V_MAX)      sat_add_v = V_MAX[V_BITS-1:0];
      else if (s < V_MIN) sat_add_v = V_MIN[V_BITS-1:0];
      else                sat_add_v = s[V_BITS-1:0];
    end
  endfunction
  function signed [O_BITS-1:0] sat_add_o(input signed [O_BITS-1:0] a, input signed [7:0] w);
    reg signed [O_BITS:0] s;
    begin
      s = {a[O_BITS-1], a} + {{(O_BITS-7){w[7]}}, w};
      if (s > O_MAX)      sat_add_o = O_MAX[O_BITS-1:0];
      else if (s < O_MIN) sat_add_o = O_MIN[O_BITS-1:0];
      else                sat_add_o = s[O_BITS-1:0];
    end
  endfunction

  // leak / threshold of all neurons (used in S_SCAN)
  wire signed [V_BITS-1:0] vl  [0:H-1];
  wire                     spk [0:H-1];
  wire [H-1:0]             spk_vec;
  genvar gk;
  generate for (gk = 0; gk < H; gk = gk + 1) begin : g_lif
    assign vl[gk]      = v[gk] - (v[gk] >>> K1);
    assign spk[gk]     = (vl[gk] >= THETA);
    assign spk_vec[gk] = spk[gk];
  end endgenerate

  // first-set finder, {found, index}: a balanced tree
  function [7:0] ffs128(input [127:0] s);
    reg [127:0] a; reg [895:0] ix; integer l, i;
    begin
      a = s;
      for (i = 0; i < 128; i = i + 1) ix[7*i +: 7] = i[6:0];
      for (l = 0; l < 7; l = l + 1)
        for (i = 0; i < 64; i = i + 1)
          if (i < (128 >> (l + 1))) begin
            ix[7*i +: 7] = a[2*i] ? ix[7*(2*i) +: 7] : ix[7*(2*i+1) +: 7];
            a[i]         = a[2*i] | a[2*i+1];
          end
      ffs128 = {a[0], ix[6:0]};
    end
  endfunction
  wire [7:0]  ffs_out = ffs128({{(128-H){1'b0}}, s_r});       // next spiking neuron for the W2 accumulation
  wire        any_spk = ffs_out[7];
  wire [6:0]  j_sel   = ffs_out[6:0];
  wire signed [7:0] w2sel_0 = w2_0[8*j_sel +: 8];
  wire signed [7:0] w2sel_1 = w2_1[8*j_sel +: 8];
  reg  [H-1:0] s_prev;                                          // the spikes of the previous bin: the recurrent input
  reg  [H-1:0] s_rec;                                           // working copy, consumed one spike per cycle in S_REC
  wire [7:0]   ffs_rec = ffs128({{(128-H){1'b0}}, s_rec});
  wire         any_rec = ffs_rec[7];
  wire [6:0]   k_sel   = ffs_rec[6:0];

  // ---- row register, NW word slices with a clock gate each: a recurrent or bias row loads every slice from the ROM in
  // the cycle after f_row was set; an input row loads the slices of the hardwired neurons from the ROM and the others
  // from the SRAM (through the bus of their group), one word per cycle
  localparam integer NG = (NSW + 3) / 4;                         // groups of four SRAM word slices
  wire [32*NG-1:0] sram_bus;
  neat_sram_demux #(.NG(NG)) u_demux (.d(mem_dout), .word(fw_q), .valid(rd_q), .bus(sram_bus));
  wire [NW-1:0] ws_en, ws_clk;
  genvar gw;
  generate for (gw = 0; gw < NW; gw = gw + 1) begin : g_ws
    if (gw < NSW) begin : g_sram
      assign ws_en[gw] = reset | (f_valid & ~f_input) | (rd_q & (fw_q == gw));
      `NEAT_ICG(u_icg, core_clk, ws_en[gw], ws_clk[gw])
      always @(posedge ws_clk[gw]) begin
        if (reset) w_row_r[32 * gw +: 32] <= 32'd0;
        else if (f_valid) w_row_r[32 * gw +: 32] <= w_row[32 * gw +: 32];
        else w_row_r[32 * gw +: 32] <= sram_bus[32 * (gw / 4) +: 32];
      end
    end else begin : g_rom                                       // hardwired neurons: the ROM only
      assign ws_en[gw] = reset | f_valid;
      `NEAT_ICG(u_icg, core_clk, ws_en[gw], ws_clk[gw])
      always @(posedge ws_clk[gw]) begin
        if (reset) w_row_r[32 * gw +: 32] <= 32'd0;
        else w_row_r[32 * gw +: 32] <= w_row[32 * gw +: 32];
      end
    end
  end endgenerate
  always @(posedge core_clk) begin
    if (reset) a_bias <= 1'b0;
    else if (f_valid) a_bias <= (f_row == ROW_BIAS);
  end

  // ---- membrane bank (v_clk: pulses in A-stage cycles and in the tick scan, never both in one cycle)
  integer n;
  always @(posedge v_clk) begin
    if (reset) begin
      for (n = 0; n < H; n = n + 1) v[n] <= {V_BITS{1'b0}};
    end else begin
      for (n = 0; n < H; n = n + 1)
        v[n] <= (state == S_SCAN) ? (spk[n] ? {V_BITS{1'b0}} : vl[n]) : sat_add_v(v[n], a_row[8*n +: 8]);
    end
  end

  // ---- spike registers and outputs (s_clk: pulses in the tick cycles only)
  always @(posedge s_clk) begin
    if (reset) begin
      s_r <= {H{1'b0}}; s_prev <= {H{1'b0}}; s_rec <= {H{1'b0}}; o0 <= {O_BITS{1'b0}}; o1 <= {O_BITS{1'b0}};
    end else begin
      case (state)
        S_IDLE: if (tick_q) s_rec <= s_prev;      // the tick is taken: the recurrent rows of the previous bin's spikes
        S_REC:  if (any_rec) s_rec[k_sel] <= 1'b0;
        S_SCAN: begin                             // all neurons leak / fire / reset (membranes, v_clk); outputs leak
          s_r <= spk_vec;
          s_prev <= spk_vec;
          o0 <= o0 - (o0 >>> K2);
          o1 <= o1 - (o1 >>> K2);
        end
        S_OUT:  if (any_spk) begin                // accumulate W2 of the spiking neurons, one per cycle
          o0 <= sat_add_o(o0, w2sel_0);
          o1 <= sat_add_o(o1, w2sel_1);
          s_r[j_sel] <= 1'b0;
        end
        default: ;
      endcase
    end
  end

  // ---- control (core_clk)
  always @(posedge core_clk) begin
    if (reset) begin
      state <= S_IDLE; f_row <= 8'd0; f_valid <= 1'b0; a_valid <= 1'b0; rd_q <= 1'b0; fw <= 5'd0; fw_q <= 5'd0;
      out_valid <= 1'b0;
    end else begin
      out_valid <= 1'b0;
      f_valid <= 1'b0;
      rd_q <= mem_rd; fw_q <= fw;                               // the word read this cycle arrives next cycle
      // the row is complete one cycle after its ROM fetch (recurrent and bias rows) or after its last SRAM word
      a_valid <= (f_valid & (state != S_FETCH)) | (rd_q & (fw_q == NSW - 1));
      case (state)
        S_IDLE: begin
          if (tick_q) begin                       // end of bin
            if (|s_prev) state <= S_REC;
            else begin f_row <= ROW_BIAS; f_valid <= 1'b1; state <= S_TICK; end
          end else if (ev_valid && ev_ready) begin // an input row: the ROM part next cycle, then the SRAM words
            f_row <= {1'b0, ev_ch}; f_valid <= 1'b1; fw <= 5'd0; state <= S_FETCH;
          end
        end
        S_FETCH: begin                            // one SRAM read per cycle; the last one's data arrives in S_IDLE
          fw <= fw + 5'd1;
          if (fw == NSW - 1) state <= S_IDLE;
        end
        S_REC: begin                              // one recurrent row per spike of the previous bin, then the bias row
          if (any_rec) begin
            f_row <= ROW_REC0 + {1'b0, k_sel}; f_valid <= 1'b1;
          end else begin
            f_row <= ROW_BIAS; f_valid <= 1'b1; state <= S_TICK;
          end
        end
        S_TICK: begin                             // wait until the bias row (the last row) is being added
          if (a_valid && !f_valid) state <= S_SCAN;
        end
        S_SCAN: state <= S_OUT;
        S_OUT: if (!any_spk) begin out_valid <= 1'b1; state <= S_IDLE; end
        default: state <= S_IDLE;
      endcase
    end
  end
endmodule

// The SRAM output split into one bus per group of four word slices; a bus carries the word only while a word of its
// arrives and is zero otherwise. A module of its own (keep_hierarchy) so that synthesis keeps the gating next to the
// block instead of merging it into the slices, where the block's output would again reach every slice.
(* keep_hierarchy *)
module neat_sram_demux #(parameter integer NG = 5) (
  input  wire [31:0]      d,
  input  wire [4:0]       word,     // the SRAM word arriving now
  input  wire             valid,
  output wire [32*NG-1:0] bus
);
  genvar g;
  generate for (g = 0; g < NG; g = g + 1) begin : g_grp
    wire sel = valid & (word[4:2] == g);
    assign bus[32 * g +: 32] = d & {32{sel}};
  end endgenerate
endmodule
