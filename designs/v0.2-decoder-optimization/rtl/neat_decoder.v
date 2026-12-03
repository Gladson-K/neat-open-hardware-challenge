// v0.2 design: two-timescale event-driven linear decoder.
//
// 96 input channels, two signed 8-bit weights per channel per axis:
//   fast weights: bits 7:0 (x) and 15:8 (y)
//   slow weights: bits 23:16 (x) and 31:24 (y)
//
// Every event updates a fast and a slow accumulator. On tick both become leaky
// integrators with different time constants. The output is their signed sum:
//   out = fast + slow
// The host applies a session affine, exactly as for the challenge starter.
//
// The design uses the same port contract as INTERFACE.md. It has no memory
// macro, no multiplier, and no floating-point arithmetic.
module neat_decoder (
  input  wire        clk,
  input  wire        reset,
  input  wire        cfg_valid,
  output wire        cfg_ready,
  input  wire [15:0] cfg_addr,
  input  wire [31:0] cfg_data,
  input  wire        ev_valid,
  output wire        ev_ready,
  input  wire [6:0]  ev_ch,
  input  wire        tick,
  output reg         out_valid,
  output wire [31:0] out_x,
  output wire [31:0] out_y,
  output wire        clk_req
);
  localparam integer K_FAST = 2;
  localparam integer K_SLOW = 6;
  localparam integer A_BITS = 15;                 // |sum of 96 signed bytes| < 2^14
  localparam integer SF_BITS = A_BITS + K_FAST;   // fast state width
  localparam integer SS_BITS = A_BITS + K_SLOW;   // slow state width

  reg signed [7:0] wfx [0:95];
  reg signed [7:0] wfy [0:95];
  reg signed [7:0] wsx [0:95];
  reg signed [7:0] wsy [0:95];

  always @(posedge clk)
    if (cfg_valid) begin
      wfx[cfg_addr[6:0]] <= cfg_data[7:0];
      wfy[cfg_addr[6:0]] <= cfg_data[15:8];
      wsx[cfg_addr[6:0]] <= cfg_data[23:16];
      wsy[cfg_addr[6:0]] <= cfg_data[31:24];
    end

  reg signed [A_BITS-1:0] afx, afy, asx, asy;
  reg signed [SF_BITS-1:0] sfx, sfy;
  reg signed [SS_BITS-1:0] ssx, ssy;

  always @(posedge clk)
    if (reset) begin
      afx <= 0; afy <= 0; asx <= 0; asy <= 0;
      sfx <= 0; sfy <= 0; ssx <= 0; ssy <= 0;
      out_valid <= 1'b0;
    end else begin
      out_valid <= tick;
      if (tick) begin
        sfx <= sfx - (sfx >>> K_FAST) + afx;
        sfy <= sfy - (sfy >>> K_FAST) + afy;
        ssx <= ssx - (ssx >>> K_SLOW) + asx;
        ssy <= ssy - (ssy >>> K_SLOW) + asy;
        afx <= 0; afy <= 0; asx <= 0; asy <= 0;
      end else if (ev_valid) begin
        afx <= afx + wfx[ev_ch];
        afy <= afy + wfy[ev_ch];
        asx <= asx + wsx[ev_ch];
        asy <= asy + wsy[ev_ch];
      end
    end

  wire signed [SS_BITS:0] sum_x = sfx + ssx;
  wire signed [SS_BITS:0] sum_y = sfy + ssy;

  assign ev_ready  = 1'b1;
  assign cfg_ready = 1'b1;
  assign clk_req   = tick | out_valid;
  assign out_x = {{(32 - (SS_BITS + 1)){sum_x[SS_BITS]}}, sum_x};
  assign out_y = {{(32 - (SS_BITS + 1)){sum_y[SS_BITS]}}, sum_y};
endmodule
