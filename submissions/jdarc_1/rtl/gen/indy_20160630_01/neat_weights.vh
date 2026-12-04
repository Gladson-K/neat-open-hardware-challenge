// Auto-generated lossless delta-event PoT3 ROM+MAC units
(* keep_hierarchy *)
module neat_l1_nrn_0 (
  input  wire               mac_clk,
  input  wire               reset,
  input  wire               rom_en,
  input  wire               mac_en,
  input  wire [6:0]         rom_addr,
  input  wire               d_sign,
  input  wire [7:0]         d_mag,
  output wire signed [15:0] acc
);
  reg [2:0] rom_code;
  always @* begin
    case (rom_addr)
      7'd 0: rom_code = 3'd7;
      7'd 2: rom_code = 3'd2;
      7'd 3: rom_code = 3'd1;
      7'd 4: rom_code = 3'd1;
      7'd 5: rom_code = 3'd5;
      7'd 6: rom_code = 3'd3;
      7'd 7: rom_code = 3'd7;
      7'd 8: rom_code = 3'd6;
      7'd 9: rom_code = 3'd5;
      7'd10: rom_code = 3'd1;
      7'd11: rom_code = 3'd5;
      7'd12: rom_code = 3'd5;
      7'd13: rom_code = 3'd1;
      7'd14: rom_code = 3'd2;
      7'd15: rom_code = 3'd7;
      7'd16: rom_code = 3'd2;
      7'd17: rom_code = 3'd6;
      7'd18: rom_code = 3'd1;
      7'd19: rom_code = 3'd2;
      7'd20: rom_code = 3'd7;
      7'd21: rom_code = 3'd2;
      7'd22: rom_code = 3'd1;
      7'd23: rom_code = 3'd3;
      7'd24: rom_code = 3'd3;
      7'd26: rom_code = 3'd3;
      7'd27: rom_code = 3'd7;
      7'd28: rom_code = 3'd5;
      7'd30: rom_code = 3'd3;
      7'd31: rom_code = 3'd5;
      7'd32: rom_code = 3'd2;
      7'd33: rom_code = 3'd1;
      7'd34: rom_code = 3'd2;
      7'd35: rom_code = 3'd7;
      7'd36: rom_code = 3'd1;
      7'd37: rom_code = 3'd6;
      7'd39: rom_code = 3'd2;
      7'd40: rom_code = 3'd7;
      7'd41: rom_code = 3'd5;
      7'd42: rom_code = 3'd6;
      7'd44: rom_code = 3'd6;
      7'd45: rom_code = 3'd2;
      7'd46: rom_code = 3'd6;
      7'd48: rom_code = 3'd7;
      7'd50: rom_code = 3'd3;
      7'd51: rom_code = 3'd5;
      7'd52: rom_code = 3'd1;
      7'd53: rom_code = 3'd1;
      7'd54: rom_code = 3'd2;
      7'd55: rom_code = 3'd2;
      7'd57: rom_code = 3'd7;
      7'd58: rom_code = 3'd6;
      7'd59: rom_code = 3'd2;
      7'd60: rom_code = 3'd5;
      7'd61: rom_code = 3'd5;
      7'd63: rom_code = 3'd6;
      7'd64: rom_code = 3'd5;
      7'd65: rom_code = 3'd5;
      7'd66: rom_code = 3'd5;
      7'd67: rom_code = 3'd6;
      7'd68: rom_code = 3'd7;
      7'd69: rom_code = 3'd2;
      7'd70: rom_code = 3'd1;
      7'd71: rom_code = 3'd5;
      7'd72: rom_code = 3'd6;
      7'd73: rom_code = 3'd3;
      7'd76: rom_code = 3'd6;
      7'd77: rom_code = 3'd7;
      7'd78: rom_code = 3'd5;
      7'd79: rom_code = 3'd5;
      default: rom_code = 3'd0;
    endcase
  end
  neat_pot3_nrn u_nrn (
    .mac_clk(mac_clk), .reset(reset), .rom_en(rom_en), .mac_en(mac_en),
    .rom_code(rom_code), .d_sign(d_sign), .d_mag(d_mag), .acc(acc)
  );
endmodule

(* keep_hierarchy *)
module neat_l1_nrn_1 (
  input  wire               mac_clk,
  input  wire               reset,
  input  wire               rom_en,
  input  wire               mac_en,
  input  wire [6:0]         rom_addr,
  input  wire               d_sign,
  input  wire [7:0]         d_mag,
  output wire signed [15:0] acc
);
  reg [2:0] rom_code;
  always @* begin
    case (rom_addr)
      7'd 1: rom_code = 3'd1;
      7'd 2: rom_code = 3'd3;
      7'd 3: rom_code = 3'd3;
      7'd 4: rom_code = 3'd5;
      7'd 5: rom_code = 3'd2;
      7'd 8: rom_code = 3'd7;
      7'd 9: rom_code = 3'd2;
      7'd10: rom_code = 3'd1;
      7'd11: rom_code = 3'd7;
      7'd12: rom_code = 3'd7;
      7'd13: rom_code = 3'd1;
      7'd14: rom_code = 3'd7;
      7'd15: rom_code = 3'd2;
      7'd17: rom_code = 3'd1;
      7'd18: rom_code = 3'd6;
      7'd20: rom_code = 3'd5;
      7'd21: rom_code = 3'd5;
      7'd23: rom_code = 3'd2;
      7'd24: rom_code = 3'd7;
      7'd25: rom_code = 3'd3;
      7'd26: rom_code = 3'd7;
      7'd27: rom_code = 3'd7;
      7'd28: rom_code = 3'd6;
      7'd29: rom_code = 3'd5;
      7'd30: rom_code = 3'd5;
      7'd31: rom_code = 3'd7;
      7'd32: rom_code = 3'd2;
      7'd33: rom_code = 3'd3;
      7'd34: rom_code = 3'd5;
      7'd35: rom_code = 3'd3;
      7'd36: rom_code = 3'd7;
      7'd37: rom_code = 3'd6;
      7'd38: rom_code = 3'd6;
      7'd39: rom_code = 3'd1;
      7'd40: rom_code = 3'd3;
      7'd42: rom_code = 3'd6;
      7'd43: rom_code = 3'd2;
      7'd44: rom_code = 3'd7;
      7'd45: rom_code = 3'd7;
      7'd46: rom_code = 3'd5;
      7'd47: rom_code = 3'd1;
      7'd48: rom_code = 3'd2;
      7'd49: rom_code = 3'd1;
      7'd50: rom_code = 3'd7;
      7'd51: rom_code = 3'd7;
      7'd52: rom_code = 3'd7;
      7'd53: rom_code = 3'd1;
      7'd54: rom_code = 3'd2;
      7'd55: rom_code = 3'd7;
      7'd57: rom_code = 3'd6;
      7'd58: rom_code = 3'd2;
      7'd59: rom_code = 3'd1;
      7'd60: rom_code = 3'd3;
      7'd62: rom_code = 3'd2;
      7'd63: rom_code = 3'd2;
      7'd64: rom_code = 3'd6;
      7'd67: rom_code = 3'd1;
      7'd68: rom_code = 3'd5;
      7'd69: rom_code = 3'd6;
      7'd70: rom_code = 3'd7;
      7'd71: rom_code = 3'd5;
      7'd72: rom_code = 3'd1;
      7'd73: rom_code = 3'd5;
      7'd75: rom_code = 3'd7;
      7'd76: rom_code = 3'd1;
      7'd77: rom_code = 3'd2;
      7'd78: rom_code = 3'd2;
      default: rom_code = 3'd0;
    endcase
  end
  neat_pot3_nrn u_nrn (
    .mac_clk(mac_clk), .reset(reset), .rom_en(rom_en), .mac_en(mac_en),
    .rom_code(rom_code), .d_sign(d_sign), .d_mag(d_mag), .acc(acc)
  );
endmodule

(* keep_hierarchy *)
module neat_l1_nrn_2 (
  input  wire               mac_clk,
  input  wire               reset,
  input  wire               rom_en,
  input  wire               mac_en,
  input  wire [6:0]         rom_addr,
  input  wire               d_sign,
  input  wire [7:0]         d_mag,
  output wire signed [15:0] acc
);
  reg [2:0] rom_code;
  always @* begin
    case (rom_addr)
      7'd 0: rom_code = 3'd1;
      7'd 1: rom_code = 3'd2;
      7'd 2: rom_code = 3'd5;
      7'd 3: rom_code = 3'd5;
      7'd 4: rom_code = 3'd1;
      7'd 6: rom_code = 3'd2;
      7'd 7: rom_code = 3'd1;
      7'd 9: rom_code = 3'd5;
      7'd10: rom_code = 3'd6;
      7'd11: rom_code = 3'd5;
      7'd12: rom_code = 3'd1;
      7'd14: rom_code = 3'd1;
      7'd16: rom_code = 3'd1;
      7'd18: rom_code = 3'd1;
      7'd20: rom_code = 3'd5;
      7'd22: rom_code = 3'd7;
      7'd24: rom_code = 3'd2;
      7'd25: rom_code = 3'd5;
      7'd26: rom_code = 3'd5;
      7'd27: rom_code = 3'd2;
      7'd28: rom_code = 3'd3;
      7'd29: rom_code = 3'd5;
      7'd30: rom_code = 3'd1;
      7'd31: rom_code = 3'd2;
      7'd32: rom_code = 3'd2;
      7'd33: rom_code = 3'd1;
      7'd34: rom_code = 3'd2;
      7'd35: rom_code = 3'd5;
      7'd36: rom_code = 3'd3;
      7'd37: rom_code = 3'd2;
      7'd38: rom_code = 3'd1;
      7'd39: rom_code = 3'd2;
      7'd40: rom_code = 3'd5;
      7'd41: rom_code = 3'd5;
      7'd42: rom_code = 3'd7;
      7'd44: rom_code = 3'd1;
      7'd45: rom_code = 3'd6;
      7'd46: rom_code = 3'd3;
      7'd47: rom_code = 3'd5;
      7'd48: rom_code = 3'd6;
      7'd49: rom_code = 3'd1;
      7'd50: rom_code = 3'd6;
      7'd51: rom_code = 3'd6;
      7'd52: rom_code = 3'd3;
      7'd53: rom_code = 3'd7;
      7'd54: rom_code = 3'd6;
      7'd55: rom_code = 3'd7;
      7'd57: rom_code = 3'd1;
      7'd58: rom_code = 3'd7;
      7'd59: rom_code = 3'd1;
      7'd60: rom_code = 3'd1;
      7'd61: rom_code = 3'd1;
      7'd63: rom_code = 3'd2;
      7'd64: rom_code = 3'd2;
      7'd65: rom_code = 3'd6;
      7'd66: rom_code = 3'd2;
      7'd68: rom_code = 3'd6;
      7'd69: rom_code = 3'd1;
      7'd70: rom_code = 3'd3;
      7'd72: rom_code = 3'd5;
      7'd73: rom_code = 3'd5;
      7'd74: rom_code = 3'd1;
      7'd75: rom_code = 3'd1;
      default: rom_code = 3'd0;
    endcase
  end
  neat_pot3_nrn u_nrn (
    .mac_clk(mac_clk), .reset(reset), .rom_en(rom_en), .mac_en(mac_en),
    .rom_code(rom_code), .d_sign(d_sign), .d_mag(d_mag), .acc(acc)
  );
endmodule

(* keep_hierarchy *)
module neat_l1_nrn_3 (
  input  wire               mac_clk,
  input  wire               reset,
  input  wire               rom_en,
  input  wire               mac_en,
  input  wire [6:0]         rom_addr,
  input  wire               d_sign,
  input  wire [7:0]         d_mag,
  output wire signed [15:0] acc
);
  reg [2:0] rom_code;
  always @* begin
    case (rom_addr)
      7'd 0: rom_code = 3'd6;
      7'd 2: rom_code = 3'd3;
      7'd 3: rom_code = 3'd3;
      7'd 4: rom_code = 3'd2;
      7'd 5: rom_code = 3'd1;
      7'd 7: rom_code = 3'd5;
      7'd 9: rom_code = 3'd2;
      7'd10: rom_code = 3'd6;
      7'd12: rom_code = 3'd2;
      7'd13: rom_code = 3'd6;
      7'd14: rom_code = 3'd7;
      7'd15: rom_code = 3'd1;
      7'd16: rom_code = 3'd1;
      7'd19: rom_code = 3'd2;
      7'd20: rom_code = 3'd6;
      7'd21: rom_code = 3'd2;
      7'd22: rom_code = 3'd3;
      7'd23: rom_code = 3'd5;
      7'd24: rom_code = 3'd1;
      7'd25: rom_code = 3'd5;
      7'd26: rom_code = 3'd2;
      7'd29: rom_code = 3'd6;
      7'd30: rom_code = 3'd6;
      7'd32: rom_code = 3'd7;
      7'd33: rom_code = 3'd6;
      7'd35: rom_code = 3'd3;
      7'd36: rom_code = 3'd1;
      7'd37: rom_code = 3'd1;
      7'd38: rom_code = 3'd2;
      7'd39: rom_code = 3'd5;
      7'd40: rom_code = 3'd3;
      7'd41: rom_code = 3'd1;
      7'd43: rom_code = 3'd6;
      7'd44: rom_code = 3'd1;
      7'd45: rom_code = 3'd7;
      7'd46: rom_code = 3'd5;
      7'd48: rom_code = 3'd1;
      7'd49: rom_code = 3'd6;
      7'd50: rom_code = 3'd1;
      7'd51: rom_code = 3'd2;
      7'd52: rom_code = 3'd7;
      7'd53: rom_code = 3'd3;
      7'd54: rom_code = 3'd6;
      7'd55: rom_code = 3'd7;
      7'd56: rom_code = 3'd2;
      7'd57: rom_code = 3'd1;
      7'd58: rom_code = 3'd2;
      7'd59: rom_code = 3'd6;
      7'd62: rom_code = 3'd5;
      7'd63: rom_code = 3'd6;
      7'd64: rom_code = 3'd1;
      7'd65: rom_code = 3'd6;
      7'd66: rom_code = 3'd2;
      7'd67: rom_code = 3'd6;
      7'd70: rom_code = 3'd2;
      7'd72: rom_code = 3'd5;
      7'd73: rom_code = 3'd2;
      7'd74: rom_code = 3'd1;
      7'd75: rom_code = 3'd6;
      7'd76: rom_code = 3'd5;
      7'd78: rom_code = 3'd5;
      7'd79: rom_code = 3'd2;
      default: rom_code = 3'd0;
    endcase
  end
  neat_pot3_nrn u_nrn (
    .mac_clk(mac_clk), .reset(reset), .rom_en(rom_en), .mac_en(mac_en),
    .rom_code(rom_code), .d_sign(d_sign), .d_mag(d_mag), .acc(acc)
  );
endmodule

(* keep_hierarchy *)
module neat_l1_nrn_4 (
  input  wire               mac_clk,
  input  wire               reset,
  input  wire               rom_en,
  input  wire               mac_en,
  input  wire [6:0]         rom_addr,
  input  wire               d_sign,
  input  wire [7:0]         d_mag,
  output wire signed [15:0] acc
);
  reg [2:0] rom_code;
  always @* begin
    case (rom_addr)
      7'd 0: rom_code = 3'd1;
      7'd 1: rom_code = 3'd1;
      7'd 2: rom_code = 3'd2;
      7'd 3: rom_code = 3'd2;
      7'd 4: rom_code = 3'd6;
      7'd 6: rom_code = 3'd6;
      7'd 7: rom_code = 3'd5;
      7'd 8: rom_code = 3'd5;
      7'd 9: rom_code = 3'd1;
      7'd10: rom_code = 3'd1;
      7'd11: rom_code = 3'd1;
      7'd12: rom_code = 3'd1;
      7'd13: rom_code = 3'd1;
      7'd14: rom_code = 3'd6;
      7'd15: rom_code = 3'd1;
      7'd16: rom_code = 3'd2;
      7'd17: rom_code = 3'd2;
      7'd18: rom_code = 3'd1;
      7'd19: rom_code = 3'd6;
      7'd20: rom_code = 3'd2;
      7'd21: rom_code = 3'd1;
      7'd22: rom_code = 3'd3;
      7'd23: rom_code = 3'd5;
      7'd24: rom_code = 3'd6;
      7'd25: rom_code = 3'd6;
      7'd26: rom_code = 3'd1;
      7'd27: rom_code = 3'd1;
      7'd28: rom_code = 3'd6;
      7'd29: rom_code = 3'd7;
      7'd30: rom_code = 3'd5;
      7'd31: rom_code = 3'd1;
      7'd32: rom_code = 3'd6;
      7'd33: rom_code = 3'd1;
      7'd34: rom_code = 3'd6;
      7'd35: rom_code = 3'd3;
      7'd36: rom_code = 3'd1;
      7'd37: rom_code = 3'd3;
      7'd38: rom_code = 3'd3;
      7'd39: rom_code = 3'd7;
      7'd40: rom_code = 3'd2;
      7'd41: rom_code = 3'd2;
      7'd42: rom_code = 3'd1;
      7'd43: rom_code = 3'd6;
      7'd47: rom_code = 3'd5;
      7'd50: rom_code = 3'd6;
      7'd52: rom_code = 3'd7;
      7'd54: rom_code = 3'd6;
      7'd55: rom_code = 3'd6;
      7'd56: rom_code = 3'd5;
      7'd57: rom_code = 3'd1;
      7'd58: rom_code = 3'd5;
      7'd59: rom_code = 3'd2;
      7'd62: rom_code = 3'd5;
      7'd63: rom_code = 3'd6;
      7'd64: rom_code = 3'd1;
      7'd65: rom_code = 3'd1;
      7'd66: rom_code = 3'd6;
      7'd67: rom_code = 3'd6;
      7'd68: rom_code = 3'd1;
      7'd69: rom_code = 3'd1;
      7'd70: rom_code = 3'd5;
      7'd71: rom_code = 3'd5;
      7'd73: rom_code = 3'd1;
      7'd74: rom_code = 3'd5;
      7'd77: rom_code = 3'd6;
      7'd78: rom_code = 3'd7;
      7'd79: rom_code = 3'd1;
      default: rom_code = 3'd0;
    endcase
  end
  neat_pot3_nrn u_nrn (
    .mac_clk(mac_clk), .reset(reset), .rom_en(rom_en), .mac_en(mac_en),
    .rom_code(rom_code), .d_sign(d_sign), .d_mag(d_mag), .acc(acc)
  );
endmodule

(* keep_hierarchy *)
module neat_l1_nrn_5 (
  input  wire               mac_clk,
  input  wire               reset,
  input  wire               rom_en,
  input  wire               mac_en,
  input  wire [6:0]         rom_addr,
  input  wire               d_sign,
  input  wire [7:0]         d_mag,
  output wire signed [15:0] acc
);
  reg [2:0] rom_code;
  always @* begin
    case (rom_addr)
      7'd 0: rom_code = 3'd5;
      7'd 1: rom_code = 3'd6;
      7'd 2: rom_code = 3'd3;
      7'd 3: rom_code = 3'd5;
      7'd 4: rom_code = 3'd1;
      7'd 5: rom_code = 3'd2;
      7'd 6: rom_code = 3'd7;
      7'd 7: rom_code = 3'd3;
      7'd 8: rom_code = 3'd1;
      7'd 9: rom_code = 3'd5;
      7'd10: rom_code = 3'd2;
      7'd12: rom_code = 3'd1;
      7'd13: rom_code = 3'd2;
      7'd14: rom_code = 3'd3;
      7'd15: rom_code = 3'd6;
      7'd16: rom_code = 3'd2;
      7'd17: rom_code = 3'd5;
      7'd18: rom_code = 3'd5;
      7'd19: rom_code = 3'd5;
      7'd20: rom_code = 3'd7;
      7'd24: rom_code = 3'd2;
      7'd25: rom_code = 3'd2;
      7'd26: rom_code = 3'd5;
      7'd27: rom_code = 3'd2;
      7'd28: rom_code = 3'd2;
      7'd29: rom_code = 3'd7;
      7'd30: rom_code = 3'd6;
      7'd31: rom_code = 3'd5;
      7'd32: rom_code = 3'd3;
      7'd33: rom_code = 3'd7;
      7'd34: rom_code = 3'd3;
      7'd35: rom_code = 3'd5;
      7'd37: rom_code = 3'd1;
      7'd40: rom_code = 3'd6;
      7'd41: rom_code = 3'd2;
      7'd42: rom_code = 3'd5;
      7'd43: rom_code = 3'd5;
      7'd44: rom_code = 3'd1;
      7'd45: rom_code = 3'd6;
      7'd46: rom_code = 3'd3;
      7'd47: rom_code = 3'd6;
      7'd48: rom_code = 3'd7;
      7'd49: rom_code = 3'd5;
      7'd50: rom_code = 3'd6;
      7'd51: rom_code = 3'd7;
      7'd52: rom_code = 3'd6;
      7'd53: rom_code = 3'd6;
      7'd54: rom_code = 3'd7;
      7'd55: rom_code = 3'd7;
      7'd56: rom_code = 3'd5;
      7'd58: rom_code = 3'd2;
      7'd59: rom_code = 3'd3;
      7'd60: rom_code = 3'd1;
      7'd62: rom_code = 3'd7;
      7'd63: rom_code = 3'd6;
      7'd65: rom_code = 3'd7;
      7'd66: rom_code = 3'd5;
      7'd68: rom_code = 3'd1;
      7'd69: rom_code = 3'd1;
      7'd70: rom_code = 3'd2;
      7'd71: rom_code = 3'd2;
      7'd73: rom_code = 3'd1;
      7'd74: rom_code = 3'd6;
      7'd75: rom_code = 3'd2;
      7'd76: rom_code = 3'd5;
      7'd78: rom_code = 3'd5;
      7'd79: rom_code = 3'd2;
      default: rom_code = 3'd0;
    endcase
  end
  neat_pot3_nrn u_nrn (
    .mac_clk(mac_clk), .reset(reset), .rom_en(rom_en), .mac_en(mac_en),
    .rom_code(rom_code), .d_sign(d_sign), .d_mag(d_mag), .acc(acc)
  );
endmodule

(* keep_hierarchy *)
module neat_l1_nrn_6 (
  input  wire               mac_clk,
  input  wire               reset,
  input  wire               rom_en,
  input  wire               mac_en,
  input  wire [6:0]         rom_addr,
  input  wire               d_sign,
  input  wire [7:0]         d_mag,
  output wire signed [15:0] acc
);
  reg [2:0] rom_code;
  always @* begin
    case (rom_addr)
      7'd 0: rom_code = 3'd2;
      7'd 1: rom_code = 3'd1;
      7'd 2: rom_code = 3'd5;
      7'd 3: rom_code = 3'd7;
      7'd 4: rom_code = 3'd5;
      7'd 5: rom_code = 3'd6;
      7'd 6: rom_code = 3'd5;
      7'd 7: rom_code = 3'd5;
      7'd 9: rom_code = 3'd2;
      7'd10: rom_code = 3'd7;
      7'd12: rom_code = 3'd5;
      7'd13: rom_code = 3'd1;
      7'd14: rom_code = 3'd6;
      7'd15: rom_code = 3'd1;
      7'd16: rom_code = 3'd7;
      7'd18: rom_code = 3'd1;
      7'd19: rom_code = 3'd5;
      7'd20: rom_code = 3'd2;
      7'd21: rom_code = 3'd5;
      7'd22: rom_code = 3'd2;
      7'd23: rom_code = 3'd7;
      7'd25: rom_code = 3'd6;
      7'd26: rom_code = 3'd2;
      7'd27: rom_code = 3'd1;
      7'd28: rom_code = 3'd2;
      7'd29: rom_code = 3'd2;
      7'd30: rom_code = 3'd2;
      7'd31: rom_code = 3'd3;
      7'd32: rom_code = 3'd5;
      7'd33: rom_code = 3'd3;
      7'd34: rom_code = 3'd3;
      7'd35: rom_code = 3'd3;
      7'd37: rom_code = 3'd6;
      7'd38: rom_code = 3'd3;
      7'd40: rom_code = 3'd7;
      7'd41: rom_code = 3'd5;
      7'd43: rom_code = 3'd3;
      7'd44: rom_code = 3'd2;
      7'd45: rom_code = 3'd3;
      7'd46: rom_code = 3'd5;
      7'd47: rom_code = 3'd1;
      7'd48: rom_code = 3'd1;
      7'd49: rom_code = 3'd6;
      7'd51: rom_code = 3'd5;
      7'd53: rom_code = 3'd7;
      7'd55: rom_code = 3'd1;
      7'd56: rom_code = 3'd3;
      7'd57: rom_code = 3'd1;
      7'd58: rom_code = 3'd1;
      7'd59: rom_code = 3'd2;
      7'd60: rom_code = 3'd7;
      7'd63: rom_code = 3'd2;
      7'd64: rom_code = 3'd6;
      7'd65: rom_code = 3'd1;
      7'd66: rom_code = 3'd5;
      7'd67: rom_code = 3'd5;
      7'd68: rom_code = 3'd5;
      7'd69: rom_code = 3'd6;
      7'd70: rom_code = 3'd6;
      7'd71: rom_code = 3'd6;
      7'd72: rom_code = 3'd1;
      7'd73: rom_code = 3'd2;
      7'd75: rom_code = 3'd6;
      7'd76: rom_code = 3'd6;
      7'd77: rom_code = 3'd2;
      7'd78: rom_code = 3'd6;
      default: rom_code = 3'd0;
    endcase
  end
  neat_pot3_nrn u_nrn (
    .mac_clk(mac_clk), .reset(reset), .rom_en(rom_en), .mac_en(mac_en),
    .rom_code(rom_code), .d_sign(d_sign), .d_mag(d_mag), .acc(acc)
  );
endmodule

(* keep_hierarchy *)
module neat_l1_nrn_7 (
  input  wire               mac_clk,
  input  wire               reset,
  input  wire               rom_en,
  input  wire               mac_en,
  input  wire [6:0]         rom_addr,
  input  wire               d_sign,
  input  wire [7:0]         d_mag,
  output wire signed [15:0] acc
);
  reg [2:0] rom_code;
  always @* begin
    case (rom_addr)
      7'd 0: rom_code = 3'd1;
      7'd 1: rom_code = 3'd5;
      7'd 2: rom_code = 3'd3;
      7'd 3: rom_code = 3'd6;
      7'd 4: rom_code = 3'd1;
      7'd 5: rom_code = 3'd6;
      7'd 6: rom_code = 3'd7;
      7'd 7: rom_code = 3'd5;
      7'd 8: rom_code = 3'd5;
      7'd 9: rom_code = 3'd1;
      7'd10: rom_code = 3'd1;
      7'd12: rom_code = 3'd7;
      7'd13: rom_code = 3'd7;
      7'd14: rom_code = 3'd5;
      7'd15: rom_code = 3'd1;
      7'd16: rom_code = 3'd2;
      7'd17: rom_code = 3'd5;
      7'd18: rom_code = 3'd1;
      7'd19: rom_code = 3'd5;
      7'd20: rom_code = 3'd2;
      7'd21: rom_code = 3'd6;
      7'd23: rom_code = 3'd5;
      7'd24: rom_code = 3'd5;
      7'd25: rom_code = 3'd5;
      7'd26: rom_code = 3'd6;
      7'd27: rom_code = 3'd2;
      7'd28: rom_code = 3'd2;
      7'd29: rom_code = 3'd1;
      7'd30: rom_code = 3'd2;
      7'd32: rom_code = 3'd7;
      7'd33: rom_code = 3'd7;
      7'd34: rom_code = 3'd5;
      7'd35: rom_code = 3'd7;
      7'd36: rom_code = 3'd1;
      7'd37: rom_code = 3'd1;
      7'd38: rom_code = 3'd5;
      7'd39: rom_code = 3'd5;
      7'd40: rom_code = 3'd2;
      7'd41: rom_code = 3'd1;
      7'd42: rom_code = 3'd6;
      7'd44: rom_code = 3'd1;
      7'd45: rom_code = 3'd5;
      7'd46: rom_code = 3'd1;
      7'd47: rom_code = 3'd6;
      7'd48: rom_code = 3'd7;
      7'd49: rom_code = 3'd1;
      7'd50: rom_code = 3'd5;
      7'd51: rom_code = 3'd1;
      7'd52: rom_code = 3'd6;
      7'd53: rom_code = 3'd3;
      7'd55: rom_code = 3'd7;
      7'd56: rom_code = 3'd7;
      7'd57: rom_code = 3'd6;
      7'd58: rom_code = 3'd6;
      7'd59: rom_code = 3'd2;
      7'd60: rom_code = 3'd3;
      7'd61: rom_code = 3'd1;
      7'd62: rom_code = 3'd5;
      7'd63: rom_code = 3'd6;
      7'd64: rom_code = 3'd2;
      7'd65: rom_code = 3'd5;
      7'd66: rom_code = 3'd1;
      7'd67: rom_code = 3'd6;
      7'd68: rom_code = 3'd6;
      7'd69: rom_code = 3'd5;
      7'd71: rom_code = 3'd2;
      7'd73: rom_code = 3'd1;
      7'd74: rom_code = 3'd1;
      7'd75: rom_code = 3'd5;
      7'd77: rom_code = 3'd7;
      7'd78: rom_code = 3'd7;
      7'd79: rom_code = 3'd5;
      default: rom_code = 3'd0;
    endcase
  end
  neat_pot3_nrn u_nrn (
    .mac_clk(mac_clk), .reset(reset), .rom_en(rom_en), .mac_en(mac_en),
    .rom_code(rom_code), .d_sign(d_sign), .d_mag(d_mag), .acc(acc)
  );
endmodule

(* keep_hierarchy *)
module neat_l1_nrn_8 (
  input  wire               mac_clk,
  input  wire               reset,
  input  wire               rom_en,
  input  wire               mac_en,
  input  wire [6:0]         rom_addr,
  input  wire               d_sign,
  input  wire [7:0]         d_mag,
  output wire signed [15:0] acc
);
  reg [2:0] rom_code;
  always @* begin
    case (rom_addr)
      7'd 1: rom_code = 3'd7;
      7'd 2: rom_code = 3'd3;
      7'd 3: rom_code = 3'd6;
      7'd 4: rom_code = 3'd2;
      7'd 5: rom_code = 3'd7;
      7'd 6: rom_code = 3'd7;
      7'd 7: rom_code = 3'd2;
      7'd 8: rom_code = 3'd3;
      7'd 9: rom_code = 3'd5;
      7'd10: rom_code = 3'd6;
      7'd11: rom_code = 3'd3;
      7'd12: rom_code = 3'd1;
      7'd13: rom_code = 3'd2;
      7'd14: rom_code = 3'd3;
      7'd15: rom_code = 3'd6;
      7'd16: rom_code = 3'd1;
      7'd17: rom_code = 3'd5;
      7'd18: rom_code = 3'd2;
      7'd22: rom_code = 3'd1;
      7'd23: rom_code = 3'd5;
      7'd25: rom_code = 3'd5;
      7'd27: rom_code = 3'd5;
      7'd28: rom_code = 3'd1;
      7'd29: rom_code = 3'd5;
      7'd30: rom_code = 3'd6;
      7'd32: rom_code = 3'd6;
      7'd33: rom_code = 3'd7;
      7'd34: rom_code = 3'd1;
      7'd35: rom_code = 3'd6;
      7'd36: rom_code = 3'd1;
      7'd37: rom_code = 3'd2;
      7'd38: rom_code = 3'd1;
      7'd40: rom_code = 3'd6;
      7'd41: rom_code = 3'd2;
      7'd42: rom_code = 3'd1;
      7'd43: rom_code = 3'd2;
      7'd44: rom_code = 3'd2;
      7'd45: rom_code = 3'd3;
      7'd46: rom_code = 3'd3;
      7'd47: rom_code = 3'd5;
      7'd48: rom_code = 3'd7;
      7'd50: rom_code = 3'd7;
      7'd51: rom_code = 3'd6;
      7'd52: rom_code = 3'd6;
      7'd53: rom_code = 3'd7;
      7'd54: rom_code = 3'd7;
      7'd56: rom_code = 3'd6;
      7'd57: rom_code = 3'd2;
      7'd59: rom_code = 3'd6;
      7'd60: rom_code = 3'd2;
      7'd61: rom_code = 3'd5;
      7'd62: rom_code = 3'd7;
      7'd63: rom_code = 3'd7;
      7'd65: rom_code = 3'd5;
      7'd66: rom_code = 3'd5;
      7'd68: rom_code = 3'd2;
      7'd69: rom_code = 3'd3;
      7'd70: rom_code = 3'd2;
      7'd71: rom_code = 3'd5;
      7'd72: rom_code = 3'd2;
      7'd73: rom_code = 3'd3;
      7'd74: rom_code = 3'd6;
      7'd75: rom_code = 3'd1;
      7'd77: rom_code = 3'd5;
      7'd78: rom_code = 3'd7;
      7'd79: rom_code = 3'd1;
      default: rom_code = 3'd0;
    endcase
  end
  neat_pot3_nrn u_nrn (
    .mac_clk(mac_clk), .reset(reset), .rom_en(rom_en), .mac_en(mac_en),
    .rom_code(rom_code), .d_sign(d_sign), .d_mag(d_mag), .acc(acc)
  );
endmodule

(* keep_hierarchy *)
module neat_l1_nrn_9 (
  input  wire               mac_clk,
  input  wire               reset,
  input  wire               rom_en,
  input  wire               mac_en,
  input  wire [6:0]         rom_addr,
  input  wire               d_sign,
  input  wire [7:0]         d_mag,
  output wire signed [15:0] acc
);
  reg [2:0] rom_code;
  always @* begin
    case (rom_addr)
      7'd 0: rom_code = 3'd6;
      7'd 1: rom_code = 3'd2;
      7'd 3: rom_code = 3'd6;
      7'd 4: rom_code = 3'd2;
      7'd 5: rom_code = 3'd7;
      7'd 6: rom_code = 3'd2;
      7'd 7: rom_code = 3'd6;
      7'd10: rom_code = 3'd1;
      7'd12: rom_code = 3'd7;
      7'd13: rom_code = 3'd5;
      7'd14: rom_code = 3'd1;
      7'd16: rom_code = 3'd2;
      7'd18: rom_code = 3'd2;
      7'd19: rom_code = 3'd5;
      7'd20: rom_code = 3'd6;
      7'd21: rom_code = 3'd2;
      7'd22: rom_code = 3'd2;
      7'd23: rom_code = 3'd6;
      7'd24: rom_code = 3'd2;
      7'd25: rom_code = 3'd5;
      7'd26: rom_code = 3'd2;
      7'd27: rom_code = 3'd5;
      7'd29: rom_code = 3'd6;
      7'd30: rom_code = 3'd3;
      7'd31: rom_code = 3'd2;
      7'd32: rom_code = 3'd5;
      7'd33: rom_code = 3'd1;
      7'd34: rom_code = 3'd3;
      7'd35: rom_code = 3'd7;
      7'd36: rom_code = 3'd1;
      7'd37: rom_code = 3'd7;
      7'd38: rom_code = 3'd6;
      7'd39: rom_code = 3'd5;
      7'd40: rom_code = 3'd1;
      7'd41: rom_code = 3'd7;
      7'd42: rom_code = 3'd7;
      7'd43: rom_code = 3'd5;
      7'd44: rom_code = 3'd6;
      7'd45: rom_code = 3'd3;
      7'd46: rom_code = 3'd6;
      7'd47: rom_code = 3'd3;
      7'd48: rom_code = 3'd2;
      7'd49: rom_code = 3'd7;
      7'd50: rom_code = 3'd1;
      7'd51: rom_code = 3'd7;
      7'd52: rom_code = 3'd1;
      7'd53: rom_code = 3'd2;
      7'd54: rom_code = 3'd1;
      7'd55: rom_code = 3'd6;
      7'd56: rom_code = 3'd2;
      7'd57: rom_code = 3'd7;
      7'd58: rom_code = 3'd6;
      7'd59: rom_code = 3'd2;
      7'd60: rom_code = 3'd7;
      7'd61: rom_code = 3'd6;
      7'd62: rom_code = 3'd5;
      7'd64: rom_code = 3'd7;
      7'd65: rom_code = 3'd6;
      7'd66: rom_code = 3'd5;
      7'd67: rom_code = 3'd5;
      7'd69: rom_code = 3'd5;
      7'd70: rom_code = 3'd6;
      7'd71: rom_code = 3'd7;
      7'd72: rom_code = 3'd6;
      7'd73: rom_code = 3'd1;
      7'd74: rom_code = 3'd7;
      7'd75: rom_code = 3'd6;
      7'd76: rom_code = 3'd1;
      7'd77: rom_code = 3'd1;
      7'd78: rom_code = 3'd1;
      7'd79: rom_code = 3'd5;
      default: rom_code = 3'd0;
    endcase
  end
  neat_pot3_nrn u_nrn (
    .mac_clk(mac_clk), .reset(reset), .rom_en(rom_en), .mac_en(mac_en),
    .rom_code(rom_code), .d_sign(d_sign), .d_mag(d_mag), .acc(acc)
  );
endmodule

(* keep_hierarchy *)
module neat_l1_nrn_10 (
  input  wire               mac_clk,
  input  wire               reset,
  input  wire               rom_en,
  input  wire               mac_en,
  input  wire [6:0]         rom_addr,
  input  wire               d_sign,
  input  wire [7:0]         d_mag,
  output wire signed [15:0] acc
);
  reg [2:0] rom_code;
  always @* begin
    case (rom_addr)
      7'd 1: rom_code = 3'd5;
      7'd 2: rom_code = 3'd6;
      7'd 3: rom_code = 3'd3;
      7'd 4: rom_code = 3'd2;
      7'd 5: rom_code = 3'd7;
      7'd 6: rom_code = 3'd6;
      7'd 7: rom_code = 3'd3;
      7'd 8: rom_code = 3'd5;
      7'd 9: rom_code = 3'd3;
      7'd10: rom_code = 3'd3;
      7'd11: rom_code = 3'd7;
      7'd12: rom_code = 3'd6;
      7'd14: rom_code = 3'd5;
      7'd15: rom_code = 3'd6;
      7'd16: rom_code = 3'd2;
      7'd17: rom_code = 3'd2;
      7'd18: rom_code = 3'd7;
      7'd21: rom_code = 3'd6;
      7'd22: rom_code = 3'd3;
      7'd23: rom_code = 3'd7;
      7'd24: rom_code = 3'd5;
      7'd25: rom_code = 3'd7;
      7'd26: rom_code = 3'd1;
      7'd27: rom_code = 3'd5;
      7'd29: rom_code = 3'd3;
      7'd30: rom_code = 3'd5;
      7'd31: rom_code = 3'd7;
      7'd32: rom_code = 3'd7;
      7'd33: rom_code = 3'd1;
      7'd35: rom_code = 3'd5;
      7'd36: rom_code = 3'd5;
      7'd37: rom_code = 3'd3;
      7'd38: rom_code = 3'd6;
      7'd39: rom_code = 3'd6;
      7'd40: rom_code = 3'd1;
      7'd41: rom_code = 3'd2;
      7'd42: rom_code = 3'd5;
      7'd43: rom_code = 3'd7;
      7'd44: rom_code = 3'd7;
      7'd45: rom_code = 3'd5;
      7'd46: rom_code = 3'd2;
      7'd47: rom_code = 3'd5;
      7'd48: rom_code = 3'd2;
      7'd49: rom_code = 3'd5;
      7'd50: rom_code = 3'd7;
      7'd51: rom_code = 3'd7;
      7'd52: rom_code = 3'd6;
      7'd53: rom_code = 3'd6;
      7'd54: rom_code = 3'd1;
      7'd55: rom_code = 3'd7;
      7'd56: rom_code = 3'd7;
      7'd57: rom_code = 3'd6;
      7'd58: rom_code = 3'd2;
      7'd59: rom_code = 3'd6;
      7'd63: rom_code = 3'd6;
      7'd64: rom_code = 3'd5;
      7'd65: rom_code = 3'd7;
      7'd66: rom_code = 3'd3;
      7'd67: rom_code = 3'd6;
      7'd69: rom_code = 3'd2;
      7'd70: rom_code = 3'd1;
      7'd73: rom_code = 3'd1;
      7'd74: rom_code = 3'd1;
      7'd75: rom_code = 3'd6;
      7'd76: rom_code = 3'd1;
      7'd77: rom_code = 3'd1;
      7'd78: rom_code = 3'd1;
      default: rom_code = 3'd0;
    endcase
  end
  neat_pot3_nrn u_nrn (
    .mac_clk(mac_clk), .reset(reset), .rom_en(rom_en), .mac_en(mac_en),
    .rom_code(rom_code), .d_sign(d_sign), .d_mag(d_mag), .acc(acc)
  );
endmodule

(* keep_hierarchy *)
module neat_l1_nrn_11 (
  input  wire               mac_clk,
  input  wire               reset,
  input  wire               rom_en,
  input  wire               mac_en,
  input  wire [6:0]         rom_addr,
  input  wire               d_sign,
  input  wire [7:0]         d_mag,
  output wire signed [15:0] acc
);
  reg [2:0] rom_code;
  always @* begin
    case (rom_addr)
      7'd 0: rom_code = 3'd5;
      7'd 1: rom_code = 3'd2;
      7'd 2: rom_code = 3'd7;
      7'd 3: rom_code = 3'd6;
      7'd 4: rom_code = 3'd2;
      7'd 5: rom_code = 3'd6;
      7'd 6: rom_code = 3'd3;
      7'd 8: rom_code = 3'd2;
      7'd11: rom_code = 3'd5;
      7'd12: rom_code = 3'd2;
      7'd13: rom_code = 3'd5;
      7'd14: rom_code = 3'd1;
      7'd15: rom_code = 3'd7;
      7'd16: rom_code = 3'd5;
      7'd17: rom_code = 3'd2;
      7'd18: rom_code = 3'd6;
      7'd19: rom_code = 3'd2;
      7'd22: rom_code = 3'd6;
      7'd23: rom_code = 3'd7;
      7'd24: rom_code = 3'd3;
      7'd25: rom_code = 3'd6;
      7'd27: rom_code = 3'd5;
      7'd28: rom_code = 3'd2;
      7'd29: rom_code = 3'd5;
      7'd30: rom_code = 3'd3;
      7'd31: rom_code = 3'd3;
      7'd32: rom_code = 3'd1;
      7'd33: rom_code = 3'd3;
      7'd34: rom_code = 3'd2;
      7'd35: rom_code = 3'd6;
      7'd36: rom_code = 3'd3;
      7'd40: rom_code = 3'd2;
      7'd41: rom_code = 3'd5;
      7'd42: rom_code = 3'd1;
      7'd43: rom_code = 3'd1;
      7'd44: rom_code = 3'd7;
      7'd45: rom_code = 3'd5;
      7'd46: rom_code = 3'd5;
      7'd47: rom_code = 3'd3;
      7'd48: rom_code = 3'd2;
      7'd49: rom_code = 3'd2;
      7'd50: rom_code = 3'd5;
      7'd51: rom_code = 3'd5;
      7'd53: rom_code = 3'd2;
      7'd55: rom_code = 3'd7;
      7'd56: rom_code = 3'd2;
      7'd58: rom_code = 3'd7;
      7'd59: rom_code = 3'd3;
      7'd60: rom_code = 3'd5;
      7'd61: rom_code = 3'd1;
      7'd62: rom_code = 3'd3;
      7'd63: rom_code = 3'd1;
      7'd64: rom_code = 3'd5;
      7'd66: rom_code = 3'd1;
      7'd67: rom_code = 3'd6;
      7'd68: rom_code = 3'd5;
      7'd69: rom_code = 3'd6;
      7'd70: rom_code = 3'd6;
      7'd71: rom_code = 3'd7;
      7'd72: rom_code = 3'd1;
      7'd74: rom_code = 3'd2;
      7'd75: rom_code = 3'd6;
      7'd77: rom_code = 3'd1;
      7'd79: rom_code = 3'd5;
      default: rom_code = 3'd0;
    endcase
  end
  neat_pot3_nrn u_nrn (
    .mac_clk(mac_clk), .reset(reset), .rom_en(rom_en), .mac_en(mac_en),
    .rom_code(rom_code), .d_sign(d_sign), .d_mag(d_mag), .acc(acc)
  );
endmodule

(* keep_hierarchy *)
module neat_l1_nrn_12 (
  input  wire               mac_clk,
  input  wire               reset,
  input  wire               rom_en,
  input  wire               mac_en,
  input  wire [6:0]         rom_addr,
  input  wire               d_sign,
  input  wire [7:0]         d_mag,
  output wire signed [15:0] acc
);
  reg [2:0] rom_code;
  always @* begin
    case (rom_addr)
      7'd 0: rom_code = 3'd5;
      7'd 1: rom_code = 3'd1;
      7'd 2: rom_code = 3'd7;
      7'd 3: rom_code = 3'd2;
      7'd 4: rom_code = 3'd3;
      7'd 6: rom_code = 3'd1;
      7'd 7: rom_code = 3'd5;
      7'd 8: rom_code = 3'd2;
      7'd 9: rom_code = 3'd1;
      7'd10: rom_code = 3'd7;
      7'd11: rom_code = 3'd6;
      7'd12: rom_code = 3'd5;
      7'd13: rom_code = 3'd3;
      7'd14: rom_code = 3'd3;
      7'd15: rom_code = 3'd2;
      7'd16: rom_code = 3'd2;
      7'd19: rom_code = 3'd2;
      7'd20: rom_code = 3'd5;
      7'd21: rom_code = 3'd7;
      7'd22: rom_code = 3'd7;
      7'd23: rom_code = 3'd1;
      7'd24: rom_code = 3'd2;
      7'd25: rom_code = 3'd6;
      7'd26: rom_code = 3'd7;
      7'd27: rom_code = 3'd1;
      7'd28: rom_code = 3'd3;
      7'd29: rom_code = 3'd5;
      7'd30: rom_code = 3'd6;
      7'd31: rom_code = 3'd1;
      7'd32: rom_code = 3'd1;
      7'd33: rom_code = 3'd2;
      7'd34: rom_code = 3'd2;
      7'd35: rom_code = 3'd1;
      7'd37: rom_code = 3'd3;
      7'd39: rom_code = 3'd1;
      7'd41: rom_code = 3'd6;
      7'd42: rom_code = 3'd5;
      7'd43: rom_code = 3'd5;
      7'd44: rom_code = 3'd6;
      7'd45: rom_code = 3'd6;
      7'd46: rom_code = 3'd5;
      7'd47: rom_code = 3'd6;
      7'd48: rom_code = 3'd2;
      7'd49: rom_code = 3'd3;
      7'd50: rom_code = 3'd3;
      7'd52: rom_code = 3'd1;
      7'd54: rom_code = 3'd6;
      7'd55: rom_code = 3'd6;
      7'd56: rom_code = 3'd1;
      7'd57: rom_code = 3'd2;
      7'd58: rom_code = 3'd7;
      7'd59: rom_code = 3'd6;
      7'd60: rom_code = 3'd6;
      7'd61: rom_code = 3'd2;
      7'd63: rom_code = 3'd1;
      7'd64: rom_code = 3'd5;
      7'd69: rom_code = 3'd5;
      7'd71: rom_code = 3'd5;
      7'd72: rom_code = 3'd5;
      7'd73: rom_code = 3'd2;
      7'd75: rom_code = 3'd1;
      7'd78: rom_code = 3'd5;
      7'd79: rom_code = 3'd5;
      default: rom_code = 3'd0;
    endcase
  end
  neat_pot3_nrn u_nrn (
    .mac_clk(mac_clk), .reset(reset), .rom_en(rom_en), .mac_en(mac_en),
    .rom_code(rom_code), .d_sign(d_sign), .d_mag(d_mag), .acc(acc)
  );
endmodule

(* keep_hierarchy *)
module neat_l1_nrn_13 (
  input  wire               mac_clk,
  input  wire               reset,
  input  wire               rom_en,
  input  wire               mac_en,
  input  wire [6:0]         rom_addr,
  input  wire               d_sign,
  input  wire [7:0]         d_mag,
  output wire signed [15:0] acc
);
  reg [2:0] rom_code;
  always @* begin
    case (rom_addr)
      7'd 0: rom_code = 3'd5;
      7'd 1: rom_code = 3'd6;
      7'd 2: rom_code = 3'd3;
      7'd 4: rom_code = 3'd5;
      7'd 5: rom_code = 3'd2;
      7'd 6: rom_code = 3'd6;
      7'd 8: rom_code = 3'd2;
      7'd 9: rom_code = 3'd5;
      7'd10: rom_code = 3'd1;
      7'd11: rom_code = 3'd2;
      7'd12: rom_code = 3'd2;
      7'd14: rom_code = 3'd3;
      7'd15: rom_code = 3'd6;
      7'd17: rom_code = 3'd5;
      7'd18: rom_code = 3'd2;
      7'd19: rom_code = 3'd5;
      7'd20: rom_code = 3'd5;
      7'd21: rom_code = 3'd3;
      7'd22: rom_code = 3'd6;
      7'd23: rom_code = 3'd2;
      7'd24: rom_code = 3'd2;
      7'd25: rom_code = 3'd1;
      7'd26: rom_code = 3'd3;
      7'd27: rom_code = 3'd2;
      7'd28: rom_code = 3'd6;
      7'd29: rom_code = 3'd7;
      7'd31: rom_code = 3'd5;
      7'd32: rom_code = 3'd3;
      7'd33: rom_code = 3'd7;
      7'd34: rom_code = 3'd2;
      7'd35: rom_code = 3'd7;
      7'd36: rom_code = 3'd3;
      7'd37: rom_code = 3'd2;
      7'd38: rom_code = 3'd2;
      7'd39: rom_code = 3'd2;
      7'd40: rom_code = 3'd7;
      7'd41: rom_code = 3'd6;
      7'd42: rom_code = 3'd7;
      7'd43: rom_code = 3'd3;
      7'd44: rom_code = 3'd2;
      7'd45: rom_code = 3'd1;
      7'd46: rom_code = 3'd1;
      7'd47: rom_code = 3'd7;
      7'd48: rom_code = 3'd6;
      7'd49: rom_code = 3'd5;
      7'd50: rom_code = 3'd6;
      7'd51: rom_code = 3'd7;
      7'd53: rom_code = 3'd6;
      7'd54: rom_code = 3'd7;
      7'd55: rom_code = 3'd5;
      7'd56: rom_code = 3'd6;
      7'd57: rom_code = 3'd6;
      7'd58: rom_code = 3'd6;
      7'd59: rom_code = 3'd1;
      7'd60: rom_code = 3'd3;
      7'd61: rom_code = 3'd6;
      7'd62: rom_code = 3'd6;
      7'd65: rom_code = 3'd6;
      7'd66: rom_code = 3'd6;
      7'd67: rom_code = 3'd2;
      7'd68: rom_code = 3'd2;
      7'd70: rom_code = 3'd2;
      7'd72: rom_code = 3'd1;
      7'd73: rom_code = 3'd1;
      7'd75: rom_code = 3'd3;
      7'd77: rom_code = 3'd1;
      7'd79: rom_code = 3'd3;
      default: rom_code = 3'd0;
    endcase
  end
  neat_pot3_nrn u_nrn (
    .mac_clk(mac_clk), .reset(reset), .rom_en(rom_en), .mac_en(mac_en),
    .rom_code(rom_code), .d_sign(d_sign), .d_mag(d_mag), .acc(acc)
  );
endmodule

(* keep_hierarchy *)
module neat_l1_nrn_14 (
  input  wire               mac_clk,
  input  wire               reset,
  input  wire               rom_en,
  input  wire               mac_en,
  input  wire [6:0]         rom_addr,
  input  wire               d_sign,
  input  wire [7:0]         d_mag,
  output wire signed [15:0] acc
);
  reg [2:0] rom_code;
  always @* begin
    case (rom_addr)
      7'd 0: rom_code = 3'd2;
      7'd 1: rom_code = 3'd2;
      7'd 2: rom_code = 3'd2;
      7'd 3: rom_code = 3'd1;
      7'd 4: rom_code = 3'd7;
      7'd 5: rom_code = 3'd1;
      7'd 6: rom_code = 3'd5;
      7'd 9: rom_code = 3'd1;
      7'd10: rom_code = 3'd5;
      7'd11: rom_code = 3'd6;
      7'd13: rom_code = 3'd2;
      7'd14: rom_code = 3'd3;
      7'd15: rom_code = 3'd5;
      7'd16: rom_code = 3'd2;
      7'd17: rom_code = 3'd1;
      7'd18: rom_code = 3'd2;
      7'd19: rom_code = 3'd1;
      7'd20: rom_code = 3'd6;
      7'd21: rom_code = 3'd3;
      7'd23: rom_code = 3'd5;
      7'd25: rom_code = 3'd7;
      7'd26: rom_code = 3'd3;
      7'd27: rom_code = 3'd1;
      7'd28: rom_code = 3'd6;
      7'd29: rom_code = 3'd7;
      7'd30: rom_code = 3'd6;
      7'd31: rom_code = 3'd5;
      7'd33: rom_code = 3'd6;
      7'd34: rom_code = 3'd6;
      7'd35: rom_code = 3'd6;
      7'd36: rom_code = 3'd2;
      7'd37: rom_code = 3'd1;
      7'd38: rom_code = 3'd3;
      7'd40: rom_code = 3'd2;
      7'd41: rom_code = 3'd7;
      7'd42: rom_code = 3'd7;
      7'd44: rom_code = 3'd6;
      7'd45: rom_code = 3'd6;
      7'd47: rom_code = 3'd1;
      7'd48: rom_code = 3'd3;
      7'd49: rom_code = 3'd3;
      7'd50: rom_code = 3'd3;
      7'd52: rom_code = 3'd2;
      7'd53: rom_code = 3'd7;
      7'd54: rom_code = 3'd1;
      7'd55: rom_code = 3'd7;
      7'd57: rom_code = 3'd2;
      7'd58: rom_code = 3'd7;
      7'd59: rom_code = 3'd1;
      7'd60: rom_code = 3'd2;
      7'd61: rom_code = 3'd1;
      7'd64: rom_code = 3'd6;
      7'd65: rom_code = 3'd7;
      7'd67: rom_code = 3'd5;
      7'd68: rom_code = 3'd1;
      7'd69: rom_code = 3'd2;
      7'd70: rom_code = 3'd5;
      7'd71: rom_code = 3'd2;
      7'd72: rom_code = 3'd7;
      7'd73: rom_code = 3'd5;
      7'd75: rom_code = 3'd5;
      7'd76: rom_code = 3'd6;
      7'd78: rom_code = 3'd2;
      7'd79: rom_code = 3'd5;
      default: rom_code = 3'd0;
    endcase
  end
  neat_pot3_nrn u_nrn (
    .mac_clk(mac_clk), .reset(reset), .rom_en(rom_en), .mac_en(mac_en),
    .rom_code(rom_code), .d_sign(d_sign), .d_mag(d_mag), .acc(acc)
  );
endmodule

(* keep_hierarchy *)
module neat_l1_nrn_15 (
  input  wire               mac_clk,
  input  wire               reset,
  input  wire               rom_en,
  input  wire               mac_en,
  input  wire [6:0]         rom_addr,
  input  wire               d_sign,
  input  wire [7:0]         d_mag,
  output wire signed [15:0] acc
);
  reg [2:0] rom_code;
  always @* begin
    case (rom_addr)
      7'd 0: rom_code = 3'd1;
      7'd 1: rom_code = 3'd5;
      7'd 2: rom_code = 3'd5;
      7'd 3: rom_code = 3'd3;
      7'd 4: rom_code = 3'd7;
      7'd 5: rom_code = 3'd2;
      7'd 7: rom_code = 3'd3;
      7'd 8: rom_code = 3'd5;
      7'd 9: rom_code = 3'd1;
      7'd10: rom_code = 3'd2;
      7'd11: rom_code = 3'd2;
      7'd12: rom_code = 3'd6;
      7'd13: rom_code = 3'd6;
      7'd14: rom_code = 3'd1;
      7'd16: rom_code = 3'd1;
      7'd17: rom_code = 3'd3;
      7'd18: rom_code = 3'd2;
      7'd20: rom_code = 3'd2;
      7'd21: rom_code = 3'd1;
      7'd22: rom_code = 3'd6;
      7'd24: rom_code = 3'd6;
      7'd25: rom_code = 3'd2;
      7'd26: rom_code = 3'd1;
      7'd27: rom_code = 3'd3;
      7'd28: rom_code = 3'd5;
      7'd29: rom_code = 3'd1;
      7'd30: rom_code = 3'd2;
      7'd31: rom_code = 3'd2;
      7'd32: rom_code = 3'd5;
      7'd34: rom_code = 3'd5;
      7'd35: rom_code = 3'd2;
      7'd38: rom_code = 3'd3;
      7'd39: rom_code = 3'd6;
      7'd41: rom_code = 3'd6;
      7'd42: rom_code = 3'd6;
      7'd43: rom_code = 3'd6;
      7'd44: rom_code = 3'd3;
      7'd46: rom_code = 3'd1;
      7'd47: rom_code = 3'd1;
      7'd48: rom_code = 3'd3;
      7'd49: rom_code = 3'd7;
      7'd52: rom_code = 3'd1;
      7'd53: rom_code = 3'd1;
      7'd54: rom_code = 3'd2;
      7'd56: rom_code = 3'd3;
      7'd57: rom_code = 3'd2;
      7'd58: rom_code = 3'd7;
      7'd59: rom_code = 3'd2;
      7'd61: rom_code = 3'd5;
      7'd62: rom_code = 3'd6;
      7'd63: rom_code = 3'd6;
      7'd64: rom_code = 3'd6;
      7'd65: rom_code = 3'd5;
      7'd66: rom_code = 3'd1;
      7'd67: rom_code = 3'd2;
      7'd68: rom_code = 3'd3;
      7'd69: rom_code = 3'd1;
      7'd71: rom_code = 3'd7;
      7'd72: rom_code = 3'd6;
      7'd73: rom_code = 3'd6;
      7'd74: rom_code = 3'd2;
      7'd75: rom_code = 3'd1;
      7'd76: rom_code = 3'd2;
      7'd77: rom_code = 3'd3;
      7'd78: rom_code = 3'd6;
      default: rom_code = 3'd0;
    endcase
  end
  neat_pot3_nrn u_nrn (
    .mac_clk(mac_clk), .reset(reset), .rom_en(rom_en), .mac_en(mac_en),
    .rom_code(rom_code), .d_sign(d_sign), .d_mag(d_mag), .acc(acc)
  );
endmodule

(* keep_hierarchy *)
module neat_l1_nrn_16 (
  input  wire               mac_clk,
  input  wire               reset,
  input  wire               rom_en,
  input  wire               mac_en,
  input  wire [6:0]         rom_addr,
  input  wire               d_sign,
  input  wire [7:0]         d_mag,
  output wire signed [15:0] acc
);
  reg [2:0] rom_code;
  always @* begin
    case (rom_addr)
      7'd 0: rom_code = 3'd1;
      7'd 1: rom_code = 3'd6;
      7'd 2: rom_code = 3'd5;
      7'd 3: rom_code = 3'd2;
      7'd 4: rom_code = 3'd2;
      7'd 5: rom_code = 3'd6;
      7'd 6: rom_code = 3'd1;
      7'd 7: rom_code = 3'd6;
      7'd 8: rom_code = 3'd7;
      7'd 9: rom_code = 3'd1;
      7'd10: rom_code = 3'd1;
      7'd11: rom_code = 3'd3;
      7'd12: rom_code = 3'd3;
      7'd14: rom_code = 3'd3;
      7'd15: rom_code = 3'd3;
      7'd16: rom_code = 3'd2;
      7'd17: rom_code = 3'd7;
      7'd18: rom_code = 3'd3;
      7'd19: rom_code = 3'd6;
      7'd20: rom_code = 3'd1;
      7'd21: rom_code = 3'd5;
      7'd23: rom_code = 3'd5;
      7'd25: rom_code = 3'd6;
      7'd26: rom_code = 3'd6;
      7'd28: rom_code = 3'd5;
      7'd29: rom_code = 3'd5;
      7'd30: rom_code = 3'd7;
      7'd31: rom_code = 3'd3;
      7'd32: rom_code = 3'd1;
      7'd34: rom_code = 3'd1;
      7'd35: rom_code = 3'd2;
      7'd36: rom_code = 3'd5;
      7'd37: rom_code = 3'd5;
      7'd38: rom_code = 3'd1;
      7'd40: rom_code = 3'd5;
      7'd42: rom_code = 3'd7;
      7'd43: rom_code = 3'd3;
      7'd45: rom_code = 3'd2;
      7'd46: rom_code = 3'd7;
      7'd47: rom_code = 3'd6;
      7'd48: rom_code = 3'd1;
      7'd49: rom_code = 3'd6;
      7'd50: rom_code = 3'd7;
      7'd51: rom_code = 3'd5;
      7'd52: rom_code = 3'd7;
      7'd53: rom_code = 3'd1;
      7'd54: rom_code = 3'd2;
      7'd55: rom_code = 3'd7;
      7'd56: rom_code = 3'd7;
      7'd57: rom_code = 3'd7;
      7'd58: rom_code = 3'd7;
      7'd60: rom_code = 3'd6;
      7'd61: rom_code = 3'd1;
      7'd62: rom_code = 3'd7;
      7'd63: rom_code = 3'd3;
      7'd64: rom_code = 3'd1;
      7'd65: rom_code = 3'd1;
      7'd66: rom_code = 3'd5;
      7'd67: rom_code = 3'd1;
      7'd68: rom_code = 3'd3;
      7'd69: rom_code = 3'd6;
      7'd70: rom_code = 3'd5;
      7'd71: rom_code = 3'd5;
      7'd72: rom_code = 3'd7;
      7'd73: rom_code = 3'd5;
      7'd74: rom_code = 3'd1;
      7'd75: rom_code = 3'd7;
      7'd76: rom_code = 3'd6;
      7'd78: rom_code = 3'd6;
      7'd79: rom_code = 3'd3;
      default: rom_code = 3'd0;
    endcase
  end
  neat_pot3_nrn u_nrn (
    .mac_clk(mac_clk), .reset(reset), .rom_en(rom_en), .mac_en(mac_en),
    .rom_code(rom_code), .d_sign(d_sign), .d_mag(d_mag), .acc(acc)
  );
endmodule

(* keep_hierarchy *)
module neat_l1_nrn_17 (
  input  wire               mac_clk,
  input  wire               reset,
  input  wire               rom_en,
  input  wire               mac_en,
  input  wire [6:0]         rom_addr,
  input  wire               d_sign,
  input  wire [7:0]         d_mag,
  output wire signed [15:0] acc
);
  reg [2:0] rom_code;
  always @* begin
    case (rom_addr)
      7'd 0: rom_code = 3'd5;
      7'd 1: rom_code = 3'd5;
      7'd 2: rom_code = 3'd1;
      7'd 3: rom_code = 3'd2;
      7'd 4: rom_code = 3'd7;
      7'd 5: rom_code = 3'd3;
      7'd 6: rom_code = 3'd7;
      7'd 7: rom_code = 3'd6;
      7'd 8: rom_code = 3'd7;
      7'd10: rom_code = 3'd3;
      7'd11: rom_code = 3'd5;
      7'd12: rom_code = 3'd7;
      7'd13: rom_code = 3'd1;
      7'd14: rom_code = 3'd7;
      7'd15: rom_code = 3'd3;
      7'd16: rom_code = 3'd1;
      7'd17: rom_code = 3'd3;
      7'd18: rom_code = 3'd1;
      7'd19: rom_code = 3'd7;
      7'd20: rom_code = 3'd5;
      7'd21: rom_code = 3'd5;
      7'd23: rom_code = 3'd1;
      7'd24: rom_code = 3'd5;
      7'd26: rom_code = 3'd7;
      7'd27: rom_code = 3'd7;
      7'd28: rom_code = 3'd7;
      7'd29: rom_code = 3'd5;
      7'd30: rom_code = 3'd3;
      7'd31: rom_code = 3'd6;
      7'd32: rom_code = 3'd5;
      7'd34: rom_code = 3'd1;
      7'd35: rom_code = 3'd3;
      7'd36: rom_code = 3'd1;
      7'd37: rom_code = 3'd7;
      7'd38: rom_code = 3'd2;
      7'd39: rom_code = 3'd1;
      7'd40: rom_code = 3'd3;
      7'd42: rom_code = 3'd7;
      7'd43: rom_code = 3'd1;
      7'd44: rom_code = 3'd2;
      7'd45: rom_code = 3'd1;
      7'd46: rom_code = 3'd1;
      7'd47: rom_code = 3'd5;
      7'd48: rom_code = 3'd3;
      7'd49: rom_code = 3'd2;
      7'd51: rom_code = 3'd6;
      7'd52: rom_code = 3'd1;
      7'd54: rom_code = 3'd2;
      7'd55: rom_code = 3'd6;
      7'd58: rom_code = 3'd6;
      7'd59: rom_code = 3'd5;
      7'd60: rom_code = 3'd1;
      7'd61: rom_code = 3'd7;
      7'd62: rom_code = 3'd2;
      7'd63: rom_code = 3'd1;
      7'd64: rom_code = 3'd6;
      7'd65: rom_code = 3'd1;
      7'd66: rom_code = 3'd1;
      7'd67: rom_code = 3'd5;
      7'd68: rom_code = 3'd3;
      7'd69: rom_code = 3'd5;
      7'd70: rom_code = 3'd6;
      7'd71: rom_code = 3'd6;
      7'd72: rom_code = 3'd1;
      7'd73: rom_code = 3'd2;
      7'd74: rom_code = 3'd1;
      7'd75: rom_code = 3'd5;
      7'd76: rom_code = 3'd2;
      7'd77: rom_code = 3'd3;
      7'd79: rom_code = 3'd5;
      default: rom_code = 3'd0;
    endcase
  end
  neat_pot3_nrn u_nrn (
    .mac_clk(mac_clk), .reset(reset), .rom_en(rom_en), .mac_en(mac_en),
    .rom_code(rom_code), .d_sign(d_sign), .d_mag(d_mag), .acc(acc)
  );
endmodule

(* keep_hierarchy *)
module neat_l1_nrn_18 (
  input  wire               mac_clk,
  input  wire               reset,
  input  wire               rom_en,
  input  wire               mac_en,
  input  wire [6:0]         rom_addr,
  input  wire               d_sign,
  input  wire [7:0]         d_mag,
  output wire signed [15:0] acc
);
  reg [2:0] rom_code;
  always @* begin
    case (rom_addr)
      7'd 0: rom_code = 3'd6;
      7'd 1: rom_code = 3'd1;
      7'd 2: rom_code = 3'd6;
      7'd 3: rom_code = 3'd7;
      7'd 5: rom_code = 3'd7;
      7'd 7: rom_code = 3'd1;
      7'd 8: rom_code = 3'd5;
      7'd 9: rom_code = 3'd5;
      7'd11: rom_code = 3'd2;
      7'd12: rom_code = 3'd5;
      7'd13: rom_code = 3'd6;
      7'd15: rom_code = 3'd1;
      7'd16: rom_code = 3'd6;
      7'd17: rom_code = 3'd6;
      7'd18: rom_code = 3'd7;
      7'd20: rom_code = 3'd6;
      7'd21: rom_code = 3'd1;
      7'd22: rom_code = 3'd7;
      7'd23: rom_code = 3'd7;
      7'd24: rom_code = 3'd3;
      7'd25: rom_code = 3'd5;
      7'd26: rom_code = 3'd1;
      7'd27: rom_code = 3'd6;
      7'd28: rom_code = 3'd1;
      7'd29: rom_code = 3'd7;
      7'd30: rom_code = 3'd1;
      7'd31: rom_code = 3'd2;
      7'd32: rom_code = 3'd2;
      7'd33: rom_code = 3'd7;
      7'd34: rom_code = 3'd5;
      7'd36: rom_code = 3'd5;
      7'd37: rom_code = 3'd7;
      7'd38: rom_code = 3'd7;
      7'd39: rom_code = 3'd6;
      7'd40: rom_code = 3'd2;
      7'd42: rom_code = 3'd1;
      7'd43: rom_code = 3'd2;
      7'd45: rom_code = 3'd5;
      7'd46: rom_code = 3'd1;
      7'd47: rom_code = 3'd2;
      7'd48: rom_code = 3'd2;
      7'd50: rom_code = 3'd2;
      7'd51: rom_code = 3'd6;
      7'd53: rom_code = 3'd5;
      7'd54: rom_code = 3'd5;
      7'd55: rom_code = 3'd6;
      7'd56: rom_code = 3'd2;
      7'd57: rom_code = 3'd6;
      7'd58: rom_code = 3'd7;
      7'd59: rom_code = 3'd3;
      7'd60: rom_code = 3'd1;
      7'd61: rom_code = 3'd7;
      7'd64: rom_code = 3'd1;
      7'd65: rom_code = 3'd6;
      7'd66: rom_code = 3'd1;
      7'd67: rom_code = 3'd1;
      7'd68: rom_code = 3'd1;
      7'd69: rom_code = 3'd5;
      7'd70: rom_code = 3'd6;
      7'd71: rom_code = 3'd6;
      7'd72: rom_code = 3'd5;
      7'd73: rom_code = 3'd5;
      7'd74: rom_code = 3'd5;
      7'd75: rom_code = 3'd1;
      7'd77: rom_code = 3'd2;
      7'd78: rom_code = 3'd2;
      default: rom_code = 3'd0;
    endcase
  end
  neat_pot3_nrn u_nrn (
    .mac_clk(mac_clk), .reset(reset), .rom_en(rom_en), .mac_en(mac_en),
    .rom_code(rom_code), .d_sign(d_sign), .d_mag(d_mag), .acc(acc)
  );
endmodule

(* keep_hierarchy *)
module neat_l1_nrn_19 (
  input  wire               mac_clk,
  input  wire               reset,
  input  wire               rom_en,
  input  wire               mac_en,
  input  wire [6:0]         rom_addr,
  input  wire               d_sign,
  input  wire [7:0]         d_mag,
  output wire signed [15:0] acc
);
  reg [2:0] rom_code;
  always @* begin
    case (rom_addr)
      7'd 0: rom_code = 3'd1;
      7'd 1: rom_code = 3'd1;
      7'd 2: rom_code = 3'd1;
      7'd 4: rom_code = 3'd6;
      7'd 5: rom_code = 3'd2;
      7'd 6: rom_code = 3'd6;
      7'd 7: rom_code = 3'd1;
      7'd 8: rom_code = 3'd5;
      7'd 9: rom_code = 3'd7;
      7'd10: rom_code = 3'd1;
      7'd11: rom_code = 3'd3;
      7'd12: rom_code = 3'd1;
      7'd13: rom_code = 3'd1;
      7'd14: rom_code = 3'd7;
      7'd15: rom_code = 3'd3;
      7'd16: rom_code = 3'd7;
      7'd18: rom_code = 3'd6;
      7'd19: rom_code = 3'd6;
      7'd20: rom_code = 3'd2;
      7'd21: rom_code = 3'd2;
      7'd22: rom_code = 3'd5;
      7'd23: rom_code = 3'd5;
      7'd24: rom_code = 3'd5;
      7'd26: rom_code = 3'd7;
      7'd27: rom_code = 3'd6;
      7'd28: rom_code = 3'd6;
      7'd29: rom_code = 3'd7;
      7'd30: rom_code = 3'd3;
      7'd31: rom_code = 3'd1;
      7'd33: rom_code = 3'd5;
      7'd34: rom_code = 3'd6;
      7'd35: rom_code = 3'd2;
      7'd36: rom_code = 3'd7;
      7'd37: rom_code = 3'd7;
      7'd38: rom_code = 3'd7;
      7'd39: rom_code = 3'd5;
      7'd41: rom_code = 3'd2;
      7'd42: rom_code = 3'd7;
      7'd43: rom_code = 3'd1;
      7'd44: rom_code = 3'd2;
      7'd45: rom_code = 3'd5;
      7'd46: rom_code = 3'd5;
      7'd47: rom_code = 3'd1;
      7'd48: rom_code = 3'd2;
      7'd49: rom_code = 3'd1;
      7'd50: rom_code = 3'd1;
      7'd51: rom_code = 3'd7;
      7'd52: rom_code = 3'd1;
      7'd54: rom_code = 3'd2;
      7'd55: rom_code = 3'd7;
      7'd56: rom_code = 3'd3;
      7'd57: rom_code = 3'd6;
      7'd58: rom_code = 3'd6;
      7'd59: rom_code = 3'd3;
      7'd60: rom_code = 3'd6;
      7'd63: rom_code = 3'd6;
      7'd65: rom_code = 3'd5;
      7'd67: rom_code = 3'd1;
      7'd68: rom_code = 3'd3;
      7'd69: rom_code = 3'd7;
      7'd70: rom_code = 3'd6;
      7'd71: rom_code = 3'd5;
      7'd72: rom_code = 3'd5;
      7'd73: rom_code = 3'd5;
      7'd74: rom_code = 3'd6;
      7'd75: rom_code = 3'd7;
      7'd76: rom_code = 3'd3;
      7'd77: rom_code = 3'd2;
      7'd78: rom_code = 3'd2;
      default: rom_code = 3'd0;
    endcase
  end
  neat_pot3_nrn u_nrn (
    .mac_clk(mac_clk), .reset(reset), .rom_en(rom_en), .mac_en(mac_en),
    .rom_code(rom_code), .d_sign(d_sign), .d_mag(d_mag), .acc(acc)
  );
endmodule

(* keep_hierarchy *)
module neat_l1_nrn_20 (
  input  wire               mac_clk,
  input  wire               reset,
  input  wire               rom_en,
  input  wire               mac_en,
  input  wire [6:0]         rom_addr,
  input  wire               d_sign,
  input  wire [7:0]         d_mag,
  output wire signed [15:0] acc
);
  reg [2:0] rom_code;
  always @* begin
    case (rom_addr)
      7'd 0: rom_code = 3'd6;
      7'd 1: rom_code = 3'd2;
      7'd 4: rom_code = 3'd1;
      7'd 5: rom_code = 3'd7;
      7'd 6: rom_code = 3'd5;
      7'd 7: rom_code = 3'd5;
      7'd 8: rom_code = 3'd6;
      7'd 9: rom_code = 3'd7;
      7'd10: rom_code = 3'd1;
      7'd11: rom_code = 3'd2;
      7'd12: rom_code = 3'd2;
      7'd13: rom_code = 3'd6;
      7'd14: rom_code = 3'd5;
      7'd15: rom_code = 3'd2;
      7'd17: rom_code = 3'd7;
      7'd19: rom_code = 3'd1;
      7'd20: rom_code = 3'd6;
      7'd21: rom_code = 3'd1;
      7'd22: rom_code = 3'd6;
      7'd24: rom_code = 3'd3;
      7'd25: rom_code = 3'd5;
      7'd26: rom_code = 3'd2;
      7'd27: rom_code = 3'd7;
      7'd28: rom_code = 3'd6;
      7'd29: rom_code = 3'd6;
      7'd31: rom_code = 3'd2;
      7'd32: rom_code = 3'd2;
      7'd33: rom_code = 3'd6;
      7'd34: rom_code = 3'd1;
      7'd35: rom_code = 3'd2;
      7'd36: rom_code = 3'd1;
      7'd37: rom_code = 3'd7;
      7'd38: rom_code = 3'd7;
      7'd40: rom_code = 3'd3;
      7'd41: rom_code = 3'd2;
      7'd42: rom_code = 3'd5;
      7'd43: rom_code = 3'd3;
      7'd44: rom_code = 3'd5;
      7'd45: rom_code = 3'd2;
      7'd46: rom_code = 3'd2;
      7'd47: rom_code = 3'd3;
      7'd48: rom_code = 3'd1;
      7'd50: rom_code = 3'd1;
      7'd51: rom_code = 3'd7;
      7'd53: rom_code = 3'd1;
      7'd54: rom_code = 3'd2;
      7'd55: rom_code = 3'd6;
      7'd56: rom_code = 3'd2;
      7'd57: rom_code = 3'd6;
      7'd59: rom_code = 3'd3;
      7'd60: rom_code = 3'd1;
      7'd61: rom_code = 3'd5;
      7'd62: rom_code = 3'd5;
      7'd63: rom_code = 3'd5;
      7'd64: rom_code = 3'd6;
      7'd65: rom_code = 3'd5;
      7'd66: rom_code = 3'd5;
      7'd67: rom_code = 3'd3;
      7'd68: rom_code = 3'd2;
      7'd70: rom_code = 3'd2;
      7'd71: rom_code = 3'd6;
      7'd72: rom_code = 3'd6;
      7'd75: rom_code = 3'd5;
      7'd76: rom_code = 3'd6;
      7'd77: rom_code = 3'd1;
      7'd78: rom_code = 3'd1;
      7'd79: rom_code = 3'd6;
      default: rom_code = 3'd0;
    endcase
  end
  neat_pot3_nrn u_nrn (
    .mac_clk(mac_clk), .reset(reset), .rom_en(rom_en), .mac_en(mac_en),
    .rom_code(rom_code), .d_sign(d_sign), .d_mag(d_mag), .acc(acc)
  );
endmodule

(* keep_hierarchy *)
module neat_l1_nrn_21 (
  input  wire               mac_clk,
  input  wire               reset,
  input  wire               rom_en,
  input  wire               mac_en,
  input  wire [6:0]         rom_addr,
  input  wire               d_sign,
  input  wire [7:0]         d_mag,
  output wire signed [15:0] acc
);
  reg [2:0] rom_code;
  always @* begin
    case (rom_addr)
      7'd 0: rom_code = 3'd5;
      7'd 1: rom_code = 3'd3;
      7'd 2: rom_code = 3'd5;
      7'd 3: rom_code = 3'd2;
      7'd 5: rom_code = 3'd6;
      7'd 7: rom_code = 3'd1;
      7'd 8: rom_code = 3'd6;
      7'd 9: rom_code = 3'd6;
      7'd11: rom_code = 3'd3;
      7'd12: rom_code = 3'd2;
      7'd13: rom_code = 3'd1;
      7'd14: rom_code = 3'd6;
      7'd15: rom_code = 3'd2;
      7'd16: rom_code = 3'd1;
      7'd17: rom_code = 3'd5;
      7'd18: rom_code = 3'd6;
      7'd19: rom_code = 3'd2;
      7'd20: rom_code = 3'd6;
      7'd21: rom_code = 3'd6;
      7'd23: rom_code = 3'd1;
      7'd24: rom_code = 3'd2;
      7'd25: rom_code = 3'd1;
      7'd26: rom_code = 3'd7;
      7'd27: rom_code = 3'd7;
      7'd28: rom_code = 3'd5;
      7'd29: rom_code = 3'd7;
      7'd30: rom_code = 3'd2;
      7'd31: rom_code = 3'd2;
      7'd32: rom_code = 3'd2;
      7'd33: rom_code = 3'd5;
      7'd34: rom_code = 3'd2;
      7'd35: rom_code = 3'd1;
      7'd36: rom_code = 3'd1;
      7'd37: rom_code = 3'd7;
      7'd38: rom_code = 3'd7;
      7'd39: rom_code = 3'd1;
      7'd40: rom_code = 3'd1;
      7'd41: rom_code = 3'd1;
      7'd42: rom_code = 3'd1;
      7'd43: rom_code = 3'd5;
      7'd44: rom_code = 3'd1;
      7'd46: rom_code = 3'd2;
      7'd48: rom_code = 3'd1;
      7'd49: rom_code = 3'd1;
      7'd50: rom_code = 3'd6;
      7'd51: rom_code = 3'd6;
      7'd52: rom_code = 3'd6;
      7'd54: rom_code = 3'd6;
      7'd55: rom_code = 3'd6;
      7'd58: rom_code = 3'd2;
      7'd59: rom_code = 3'd2;
      7'd60: rom_code = 3'd1;
      7'd61: rom_code = 3'd5;
      7'd62: rom_code = 3'd2;
      7'd65: rom_code = 3'd1;
      7'd68: rom_code = 3'd5;
      7'd69: rom_code = 3'd5;
      7'd70: rom_code = 3'd6;
      7'd71: rom_code = 3'd1;
      7'd72: rom_code = 3'd6;
      7'd73: rom_code = 3'd1;
      7'd75: rom_code = 3'd6;
      7'd77: rom_code = 3'd2;
      7'd78: rom_code = 3'd2;
      default: rom_code = 3'd0;
    endcase
  end
  neat_pot3_nrn u_nrn (
    .mac_clk(mac_clk), .reset(reset), .rom_en(rom_en), .mac_en(mac_en),
    .rom_code(rom_code), .d_sign(d_sign), .d_mag(d_mag), .acc(acc)
  );
endmodule

(* keep_hierarchy *)
module neat_l1_nrn_22 (
  input  wire               mac_clk,
  input  wire               reset,
  input  wire               rom_en,
  input  wire               mac_en,
  input  wire [6:0]         rom_addr,
  input  wire               d_sign,
  input  wire [7:0]         d_mag,
  output wire signed [15:0] acc
);
  reg [2:0] rom_code;
  always @* begin
    case (rom_addr)
      7'd 0: rom_code = 3'd5;
      7'd 1: rom_code = 3'd5;
      7'd 2: rom_code = 3'd5;
      7'd 3: rom_code = 3'd5;
      7'd 4: rom_code = 3'd6;
      7'd 5: rom_code = 3'd5;
      7'd 6: rom_code = 3'd6;
      7'd 7: rom_code = 3'd5;
      7'd 8: rom_code = 3'd6;
      7'd 9: rom_code = 3'd2;
      7'd10: rom_code = 3'd2;
      7'd11: rom_code = 3'd5;
      7'd12: rom_code = 3'd7;
      7'd13: rom_code = 3'd5;
      7'd14: rom_code = 3'd1;
      7'd15: rom_code = 3'd2;
      7'd16: rom_code = 3'd6;
      7'd18: rom_code = 3'd2;
      7'd20: rom_code = 3'd1;
      7'd21: rom_code = 3'd6;
      7'd22: rom_code = 3'd6;
      7'd23: rom_code = 3'd6;
      7'd24: rom_code = 3'd7;
      7'd25: rom_code = 3'd7;
      7'd26: rom_code = 3'd7;
      7'd27: rom_code = 3'd1;
      7'd28: rom_code = 3'd6;
      7'd29: rom_code = 3'd2;
      7'd30: rom_code = 3'd1;
      7'd31: rom_code = 3'd5;
      7'd32: rom_code = 3'd7;
      7'd33: rom_code = 3'd1;
      7'd34: rom_code = 3'd5;
      7'd35: rom_code = 3'd6;
      7'd36: rom_code = 3'd7;
      7'd37: rom_code = 3'd1;
      7'd39: rom_code = 3'd2;
      7'd41: rom_code = 3'd1;
      7'd42: rom_code = 3'd6;
      7'd43: rom_code = 3'd3;
      7'd44: rom_code = 3'd1;
      7'd45: rom_code = 3'd6;
      7'd46: rom_code = 3'd1;
      7'd48: rom_code = 3'd6;
      7'd49: rom_code = 3'd1;
      7'd50: rom_code = 3'd5;
      7'd52: rom_code = 3'd1;
      7'd53: rom_code = 3'd3;
      7'd55: rom_code = 3'd7;
      7'd56: rom_code = 3'd3;
      7'd57: rom_code = 3'd2;
      7'd60: rom_code = 3'd1;
      7'd64: rom_code = 3'd2;
      7'd65: rom_code = 3'd6;
      7'd68: rom_code = 3'd1;
      7'd69: rom_code = 3'd7;
      7'd70: rom_code = 3'd1;
      7'd71: rom_code = 3'd1;
      7'd73: rom_code = 3'd1;
      7'd74: rom_code = 3'd6;
      7'd75: rom_code = 3'd5;
      7'd76: rom_code = 3'd3;
      7'd78: rom_code = 3'd1;
      7'd79: rom_code = 3'd5;
      default: rom_code = 3'd0;
    endcase
  end
  neat_pot3_nrn u_nrn (
    .mac_clk(mac_clk), .reset(reset), .rom_en(rom_en), .mac_en(mac_en),
    .rom_code(rom_code), .d_sign(d_sign), .d_mag(d_mag), .acc(acc)
  );
endmodule

(* keep_hierarchy *)
module neat_l1_nrn_23 (
  input  wire               mac_clk,
  input  wire               reset,
  input  wire               rom_en,
  input  wire               mac_en,
  input  wire [6:0]         rom_addr,
  input  wire               d_sign,
  input  wire [7:0]         d_mag,
  output wire signed [15:0] acc
);
  reg [2:0] rom_code;
  always @* begin
    case (rom_addr)
      7'd 0: rom_code = 3'd5;
      7'd 1: rom_code = 3'd7;
      7'd 2: rom_code = 3'd7;
      7'd 4: rom_code = 3'd2;
      7'd 5: rom_code = 3'd6;
      7'd 8: rom_code = 3'd2;
      7'd 9: rom_code = 3'd1;
      7'd11: rom_code = 3'd6;
      7'd12: rom_code = 3'd5;
      7'd13: rom_code = 3'd7;
      7'd14: rom_code = 3'd3;
      7'd15: rom_code = 3'd7;
      7'd16: rom_code = 3'd1;
      7'd17: rom_code = 3'd2;
      7'd18: rom_code = 3'd1;
      7'd19: rom_code = 3'd3;
      7'd20: rom_code = 3'd1;
      7'd21: rom_code = 3'd7;
      7'd22: rom_code = 3'd7;
      7'd23: rom_code = 3'd2;
      7'd24: rom_code = 3'd1;
      7'd25: rom_code = 3'd3;
      7'd26: rom_code = 3'd5;
      7'd28: rom_code = 3'd5;
      7'd29: rom_code = 3'd2;
      7'd30: rom_code = 3'd3;
      7'd31: rom_code = 3'd7;
      7'd32: rom_code = 3'd7;
      7'd33: rom_code = 3'd6;
      7'd35: rom_code = 3'd1;
      7'd36: rom_code = 3'd2;
      7'd37: rom_code = 3'd3;
      7'd38: rom_code = 3'd6;
      7'd40: rom_code = 3'd2;
      7'd41: rom_code = 3'd7;
      7'd42: rom_code = 3'd6;
      7'd43: rom_code = 3'd7;
      7'd44: rom_code = 3'd7;
      7'd45: rom_code = 3'd5;
      7'd46: rom_code = 3'd7;
      7'd47: rom_code = 3'd7;
      7'd48: rom_code = 3'd6;
      7'd49: rom_code = 3'd5;
      7'd50: rom_code = 3'd6;
      7'd51: rom_code = 3'd6;
      7'd52: rom_code = 3'd3;
      7'd54: rom_code = 3'd3;
      7'd55: rom_code = 3'd3;
      7'd56: rom_code = 3'd7;
      7'd57: rom_code = 3'd5;
      7'd58: rom_code = 3'd6;
      7'd59: rom_code = 3'd7;
      7'd60: rom_code = 3'd2;
      7'd61: rom_code = 3'd5;
      7'd62: rom_code = 3'd6;
      7'd63: rom_code = 3'd6;
      7'd64: rom_code = 3'd5;
      7'd66: rom_code = 3'd6;
      7'd67: rom_code = 3'd6;
      7'd69: rom_code = 3'd2;
      7'd71: rom_code = 3'd6;
      7'd72: rom_code = 3'd2;
      7'd73: rom_code = 3'd5;
      7'd74: rom_code = 3'd3;
      7'd75: rom_code = 3'd5;
      7'd76: rom_code = 3'd7;
      7'd77: rom_code = 3'd6;
      7'd78: rom_code = 3'd6;
      7'd79: rom_code = 3'd2;
      default: rom_code = 3'd0;
    endcase
  end
  neat_pot3_nrn u_nrn (
    .mac_clk(mac_clk), .reset(reset), .rom_en(rom_en), .mac_en(mac_en),
    .rom_code(rom_code), .d_sign(d_sign), .d_mag(d_mag), .acc(acc)
  );
endmodule

(* keep_hierarchy *)
module neat_l1_nrn_24 (
  input  wire               mac_clk,
  input  wire               reset,
  input  wire               rom_en,
  input  wire               mac_en,
  input  wire [6:0]         rom_addr,
  input  wire               d_sign,
  input  wire [7:0]         d_mag,
  output wire signed [15:0] acc
);
  reg [2:0] rom_code;
  always @* begin
    case (rom_addr)
      7'd 0: rom_code = 3'd1;
      7'd 2: rom_code = 3'd7;
      7'd 3: rom_code = 3'd5;
      7'd 5: rom_code = 3'd1;
      7'd 6: rom_code = 3'd2;
      7'd 7: rom_code = 3'd2;
      7'd 8: rom_code = 3'd1;
      7'd 9: rom_code = 3'd2;
      7'd10: rom_code = 3'd1;
      7'd13: rom_code = 3'd1;
      7'd14: rom_code = 3'd5;
      7'd15: rom_code = 3'd1;
      7'd16: rom_code = 3'd6;
      7'd17: rom_code = 3'd2;
      7'd18: rom_code = 3'd5;
      7'd19: rom_code = 3'd7;
      7'd20: rom_code = 3'd2;
      7'd21: rom_code = 3'd7;
      7'd22: rom_code = 3'd1;
      7'd23: rom_code = 3'd6;
      7'd24: rom_code = 3'd3;
      7'd25: rom_code = 3'd6;
      7'd27: rom_code = 3'd2;
      7'd28: rom_code = 3'd3;
      7'd30: rom_code = 3'd3;
      7'd31: rom_code = 3'd3;
      7'd32: rom_code = 3'd5;
      7'd33: rom_code = 3'd2;
      7'd35: rom_code = 3'd2;
      7'd36: rom_code = 3'd2;
      7'd37: rom_code = 3'd1;
      7'd38: rom_code = 3'd2;
      7'd39: rom_code = 3'd5;
      7'd41: rom_code = 3'd6;
      7'd42: rom_code = 3'd2;
      7'd43: rom_code = 3'd7;
      7'd44: rom_code = 3'd6;
      7'd45: rom_code = 3'd6;
      7'd46: rom_code = 3'd7;
      7'd47: rom_code = 3'd6;
      7'd48: rom_code = 3'd3;
      7'd52: rom_code = 3'd5;
      7'd53: rom_code = 3'd5;
      7'd54: rom_code = 3'd1;
      7'd55: rom_code = 3'd5;
      7'd56: rom_code = 3'd5;
      7'd57: rom_code = 3'd2;
      7'd58: rom_code = 3'd5;
      7'd59: rom_code = 3'd2;
      7'd60: rom_code = 3'd6;
      7'd64: rom_code = 3'd6;
      7'd65: rom_code = 3'd6;
      7'd66: rom_code = 3'd5;
      7'd67: rom_code = 3'd6;
      7'd68: rom_code = 3'd5;
      7'd69: rom_code = 3'd5;
      7'd70: rom_code = 3'd5;
      7'd71: rom_code = 3'd7;
      7'd74: rom_code = 3'd1;
      7'd75: rom_code = 3'd1;
      7'd76: rom_code = 3'd5;
      7'd77: rom_code = 3'd5;
      7'd79: rom_code = 3'd2;
      default: rom_code = 3'd0;
    endcase
  end
  neat_pot3_nrn u_nrn (
    .mac_clk(mac_clk), .reset(reset), .rom_en(rom_en), .mac_en(mac_en),
    .rom_code(rom_code), .d_sign(d_sign), .d_mag(d_mag), .acc(acc)
  );
endmodule

(* keep_hierarchy *)
module neat_l1_nrn_25 (
  input  wire               mac_clk,
  input  wire               reset,
  input  wire               rom_en,
  input  wire               mac_en,
  input  wire [6:0]         rom_addr,
  input  wire               d_sign,
  input  wire [7:0]         d_mag,
  output wire signed [15:0] acc
);
  reg [2:0] rom_code;
  always @* begin
    case (rom_addr)
      7'd 0: rom_code = 3'd2;
      7'd 3: rom_code = 3'd6;
      7'd 4: rom_code = 3'd6;
      7'd 5: rom_code = 3'd6;
      7'd 6: rom_code = 3'd6;
      7'd 8: rom_code = 3'd1;
      7'd 9: rom_code = 3'd1;
      7'd10: rom_code = 3'd3;
      7'd11: rom_code = 3'd1;
      7'd12: rom_code = 3'd6;
      7'd13: rom_code = 3'd7;
      7'd15: rom_code = 3'd1;
      7'd16: rom_code = 3'd5;
      7'd18: rom_code = 3'd2;
      7'd19: rom_code = 3'd5;
      7'd20: rom_code = 3'd3;
      7'd22: rom_code = 3'd2;
      7'd23: rom_code = 3'd7;
      7'd24: rom_code = 3'd6;
      7'd25: rom_code = 3'd6;
      7'd26: rom_code = 3'd6;
      7'd28: rom_code = 3'd1;
      7'd29: rom_code = 3'd5;
      7'd30: rom_code = 3'd3;
      7'd31: rom_code = 3'd2;
      7'd32: rom_code = 3'd7;
      7'd33: rom_code = 3'd5;
      7'd34: rom_code = 3'd2;
      7'd35: rom_code = 3'd2;
      7'd36: rom_code = 3'd1;
      7'd38: rom_code = 3'd3;
      7'd39: rom_code = 3'd5;
      7'd40: rom_code = 3'd1;
      7'd42: rom_code = 3'd2;
      7'd44: rom_code = 3'd3;
      7'd45: rom_code = 3'd3;
      7'd46: rom_code = 3'd2;
      7'd48: rom_code = 3'd2;
      7'd49: rom_code = 3'd7;
      7'd50: rom_code = 3'd5;
      7'd51: rom_code = 3'd2;
      7'd52: rom_code = 3'd5;
      7'd54: rom_code = 3'd6;
      7'd55: rom_code = 3'd2;
      7'd56: rom_code = 3'd5;
      7'd57: rom_code = 3'd5;
      7'd59: rom_code = 3'd1;
      7'd60: rom_code = 3'd5;
      7'd62: rom_code = 3'd6;
      7'd63: rom_code = 3'd1;
      7'd64: rom_code = 3'd6;
      7'd65: rom_code = 3'd2;
      7'd67: rom_code = 3'd5;
      7'd69: rom_code = 3'd5;
      7'd70: rom_code = 3'd6;
      7'd71: rom_code = 3'd5;
      7'd72: rom_code = 3'd1;
      7'd74: rom_code = 3'd1;
      7'd75: rom_code = 3'd6;
      7'd76: rom_code = 3'd5;
      7'd77: rom_code = 3'd5;
      default: rom_code = 3'd0;
    endcase
  end
  neat_pot3_nrn u_nrn (
    .mac_clk(mac_clk), .reset(reset), .rom_en(rom_en), .mac_en(mac_en),
    .rom_code(rom_code), .d_sign(d_sign), .d_mag(d_mag), .acc(acc)
  );
endmodule

(* keep_hierarchy *)
module neat_l1_nrn_26 (
  input  wire               mac_clk,
  input  wire               reset,
  input  wire               rom_en,
  input  wire               mac_en,
  input  wire [6:0]         rom_addr,
  input  wire               d_sign,
  input  wire [7:0]         d_mag,
  output wire signed [15:0] acc
);
  reg [2:0] rom_code;
  always @* begin
    case (rom_addr)
      7'd 0: rom_code = 3'd3;
      7'd 1: rom_code = 3'd1;
      7'd 2: rom_code = 3'd1;
      7'd 3: rom_code = 3'd5;
      7'd 4: rom_code = 3'd5;
      7'd 5: rom_code = 3'd5;
      7'd 7: rom_code = 3'd7;
      7'd 8: rom_code = 3'd5;
      7'd11: rom_code = 3'd2;
      7'd12: rom_code = 3'd2;
      7'd13: rom_code = 3'd5;
      7'd14: rom_code = 3'd5;
      7'd15: rom_code = 3'd2;
      7'd16: rom_code = 3'd5;
      7'd17: rom_code = 3'd5;
      7'd18: rom_code = 3'd1;
      7'd20: rom_code = 3'd2;
      7'd22: rom_code = 3'd2;
      7'd23: rom_code = 3'd6;
      7'd24: rom_code = 3'd5;
      7'd25: rom_code = 3'd5;
      7'd26: rom_code = 3'd6;
      7'd27: rom_code = 3'd7;
      7'd28: rom_code = 3'd5;
      7'd29: rom_code = 3'd6;
      7'd31: rom_code = 3'd2;
      7'd32: rom_code = 3'd3;
      7'd34: rom_code = 3'd3;
      7'd35: rom_code = 3'd3;
      7'd36: rom_code = 3'd7;
      7'd37: rom_code = 3'd7;
      7'd38: rom_code = 3'd7;
      7'd40: rom_code = 3'd1;
      7'd42: rom_code = 3'd1;
      7'd43: rom_code = 3'd3;
      7'd44: rom_code = 3'd7;
      7'd45: rom_code = 3'd2;
      7'd46: rom_code = 3'd1;
      7'd47: rom_code = 3'd6;
      7'd48: rom_code = 3'd2;
      7'd49: rom_code = 3'd6;
      7'd50: rom_code = 3'd5;
      7'd51: rom_code = 3'd7;
      7'd52: rom_code = 3'd1;
      7'd53: rom_code = 3'd5;
      7'd54: rom_code = 3'd3;
      7'd55: rom_code = 3'd7;
      7'd56: rom_code = 3'd6;
      7'd57: rom_code = 3'd6;
      7'd58: rom_code = 3'd2;
      7'd60: rom_code = 3'd7;
      7'd61: rom_code = 3'd6;
      7'd63: rom_code = 3'd1;
      7'd64: rom_code = 3'd1;
      7'd66: rom_code = 3'd3;
      7'd67: rom_code = 3'd1;
      7'd68: rom_code = 3'd1;
      7'd71: rom_code = 3'd1;
      7'd73: rom_code = 3'd5;
      7'd74: rom_code = 3'd1;
      7'd75: rom_code = 3'd6;
      7'd77: rom_code = 3'd2;
      7'd78: rom_code = 3'd3;
      7'd79: rom_code = 3'd5;
      default: rom_code = 3'd0;
    endcase
  end
  neat_pot3_nrn u_nrn (
    .mac_clk(mac_clk), .reset(reset), .rom_en(rom_en), .mac_en(mac_en),
    .rom_code(rom_code), .d_sign(d_sign), .d_mag(d_mag), .acc(acc)
  );
endmodule

(* keep_hierarchy *)
module neat_l1_nrn_27 (
  input  wire               mac_clk,
  input  wire               reset,
  input  wire               rom_en,
  input  wire               mac_en,
  input  wire [6:0]         rom_addr,
  input  wire               d_sign,
  input  wire [7:0]         d_mag,
  output wire signed [15:0] acc
);
  reg [2:0] rom_code;
  always @* begin
    case (rom_addr)
      7'd 0: rom_code = 3'd2;
      7'd 1: rom_code = 3'd5;
      7'd 2: rom_code = 3'd3;
      7'd 4: rom_code = 3'd6;
      7'd 6: rom_code = 3'd7;
      7'd 7: rom_code = 3'd5;
      7'd 8: rom_code = 3'd2;
      7'd 9: rom_code = 3'd7;
      7'd11: rom_code = 3'd1;
      7'd13: rom_code = 3'd1;
      7'd14: rom_code = 3'd5;
      7'd16: rom_code = 3'd5;
      7'd17: rom_code = 3'd5;
      7'd19: rom_code = 3'd6;
      7'd21: rom_code = 3'd5;
      7'd22: rom_code = 3'd1;
      7'd24: rom_code = 3'd5;
      7'd25: rom_code = 3'd2;
      7'd26: rom_code = 3'd6;
      7'd27: rom_code = 3'd3;
      7'd28: rom_code = 3'd3;
      7'd29: rom_code = 3'd7;
      7'd30: rom_code = 3'd5;
      7'd31: rom_code = 3'd1;
      7'd32: rom_code = 3'd5;
      7'd33: rom_code = 3'd5;
      7'd34: rom_code = 3'd3;
      7'd35: rom_code = 3'd6;
      7'd36: rom_code = 3'd2;
      7'd37: rom_code = 3'd2;
      7'd38: rom_code = 3'd1;
      7'd39: rom_code = 3'd1;
      7'd40: rom_code = 3'd6;
      7'd41: rom_code = 3'd1;
      7'd42: rom_code = 3'd6;
      7'd43: rom_code = 3'd6;
      7'd44: rom_code = 3'd3;
      7'd45: rom_code = 3'd3;
      7'd46: rom_code = 3'd3;
      7'd48: rom_code = 3'd6;
      7'd49: rom_code = 3'd6;
      7'd50: rom_code = 3'd7;
      7'd52: rom_code = 3'd7;
      7'd53: rom_code = 3'd5;
      7'd54: rom_code = 3'd7;
      7'd55: rom_code = 3'd7;
      7'd56: rom_code = 3'd1;
      7'd57: rom_code = 3'd3;
      7'd58: rom_code = 3'd1;
      7'd59: rom_code = 3'd2;
      7'd60: rom_code = 3'd5;
      7'd62: rom_code = 3'd5;
      7'd63: rom_code = 3'd5;
      7'd64: rom_code = 3'd5;
      7'd65: rom_code = 3'd7;
      7'd66: rom_code = 3'd5;
      7'd67: rom_code = 3'd5;
      7'd68: rom_code = 3'd5;
      7'd69: rom_code = 3'd5;
      7'd71: rom_code = 3'd1;
      7'd73: rom_code = 3'd2;
      7'd74: rom_code = 3'd1;
      7'd75: rom_code = 3'd2;
      7'd76: rom_code = 3'd5;
      7'd77: rom_code = 3'd1;
      7'd79: rom_code = 3'd1;
      default: rom_code = 3'd0;
    endcase
  end
  neat_pot3_nrn u_nrn (
    .mac_clk(mac_clk), .reset(reset), .rom_en(rom_en), .mac_en(mac_en),
    .rom_code(rom_code), .d_sign(d_sign), .d_mag(d_mag), .acc(acc)
  );
endmodule

(* keep_hierarchy *)
module neat_l1_nrn_28 (
  input  wire               mac_clk,
  input  wire               reset,
  input  wire               rom_en,
  input  wire               mac_en,
  input  wire [6:0]         rom_addr,
  input  wire               d_sign,
  input  wire [7:0]         d_mag,
  output wire signed [15:0] acc
);
  reg [2:0] rom_code;
  always @* begin
    case (rom_addr)
      7'd 0: rom_code = 3'd2;
      7'd 1: rom_code = 3'd7;
      7'd 2: rom_code = 3'd2;
      7'd 3: rom_code = 3'd7;
      7'd 5: rom_code = 3'd7;
      7'd 6: rom_code = 3'd6;
      7'd 7: rom_code = 3'd2;
      7'd 8: rom_code = 3'd3;
      7'd11: rom_code = 3'd2;
      7'd12: rom_code = 3'd5;
      7'd13: rom_code = 3'd3;
      7'd14: rom_code = 3'd3;
      7'd15: rom_code = 3'd1;
      7'd16: rom_code = 3'd2;
      7'd17: rom_code = 3'd2;
      7'd18: rom_code = 3'd3;
      7'd19: rom_code = 3'd3;
      7'd21: rom_code = 3'd3;
      7'd22: rom_code = 3'd6;
      7'd23: rom_code = 3'd5;
      7'd24: rom_code = 3'd7;
      7'd25: rom_code = 3'd7;
      7'd26: rom_code = 3'd2;
      7'd27: rom_code = 3'd6;
      7'd28: rom_code = 3'd5;
      7'd30: rom_code = 3'd6;
      7'd31: rom_code = 3'd6;
      7'd32: rom_code = 3'd7;
      7'd34: rom_code = 3'd5;
      7'd35: rom_code = 3'd5;
      7'd38: rom_code = 3'd6;
      7'd39: rom_code = 3'd2;
      7'd40: rom_code = 3'd6;
      7'd42: rom_code = 3'd2;
      7'd43: rom_code = 3'd6;
      7'd44: rom_code = 3'd3;
      7'd45: rom_code = 3'd3;
      7'd46: rom_code = 3'd1;
      7'd47: rom_code = 3'd6;
      7'd48: rom_code = 3'd6;
      7'd49: rom_code = 3'd7;
      7'd50: rom_code = 3'd2;
      7'd51: rom_code = 3'd3;
      7'd52: rom_code = 3'd2;
      7'd53: rom_code = 3'd5;
      7'd55: rom_code = 3'd2;
      7'd56: rom_code = 3'd5;
      7'd57: rom_code = 3'd6;
      7'd58: rom_code = 3'd6;
      7'd59: rom_code = 3'd7;
      7'd60: rom_code = 3'd5;
      7'd61: rom_code = 3'd7;
      7'd62: rom_code = 3'd5;
      7'd63: rom_code = 3'd5;
      7'd64: rom_code = 3'd3;
      7'd65: rom_code = 3'd6;
      7'd66: rom_code = 3'd2;
      7'd67: rom_code = 3'd2;
      7'd68: rom_code = 3'd3;
      7'd69: rom_code = 3'd2;
      7'd70: rom_code = 3'd1;
      7'd71: rom_code = 3'd3;
      7'd73: rom_code = 3'd3;
      7'd74: rom_code = 3'd6;
      7'd75: rom_code = 3'd5;
      7'd76: rom_code = 3'd2;
      7'd77: rom_code = 3'd5;
      7'd78: rom_code = 3'd6;
      default: rom_code = 3'd0;
    endcase
  end
  neat_pot3_nrn u_nrn (
    .mac_clk(mac_clk), .reset(reset), .rom_en(rom_en), .mac_en(mac_en),
    .rom_code(rom_code), .d_sign(d_sign), .d_mag(d_mag), .acc(acc)
  );
endmodule

(* keep_hierarchy *)
module neat_l1_nrn_29 (
  input  wire               mac_clk,
  input  wire               reset,
  input  wire               rom_en,
  input  wire               mac_en,
  input  wire [6:0]         rom_addr,
  input  wire               d_sign,
  input  wire [7:0]         d_mag,
  output wire signed [15:0] acc
);
  reg [2:0] rom_code;
  always @* begin
    case (rom_addr)
      7'd 0: rom_code = 3'd6;
      7'd 1: rom_code = 3'd6;
      7'd 2: rom_code = 3'd6;
      7'd 3: rom_code = 3'd2;
      7'd 4: rom_code = 3'd5;
      7'd 5: rom_code = 3'd2;
      7'd 6: rom_code = 3'd5;
      7'd 7: rom_code = 3'd1;
      7'd 8: rom_code = 3'd5;
      7'd 9: rom_code = 3'd6;
      7'd11: rom_code = 3'd1;
      7'd12: rom_code = 3'd1;
      7'd13: rom_code = 3'd2;
      7'd14: rom_code = 3'd1;
      7'd15: rom_code = 3'd3;
      7'd16: rom_code = 3'd2;
      7'd17: rom_code = 3'd2;
      7'd18: rom_code = 3'd1;
      7'd19: rom_code = 3'd7;
      7'd20: rom_code = 3'd5;
      7'd21: rom_code = 3'd6;
      7'd22: rom_code = 3'd7;
      7'd24: rom_code = 3'd5;
      7'd25: rom_code = 3'd2;
      7'd26: rom_code = 3'd5;
      7'd27: rom_code = 3'd3;
      7'd28: rom_code = 3'd2;
      7'd30: rom_code = 3'd2;
      7'd31: rom_code = 3'd2;
      7'd32: rom_code = 3'd1;
      7'd33: rom_code = 3'd5;
      7'd34: rom_code = 3'd1;
      7'd36: rom_code = 3'd2;
      7'd37: rom_code = 3'd2;
      7'd38: rom_code = 3'd6;
      7'd39: rom_code = 3'd1;
      7'd40: rom_code = 3'd5;
      7'd42: rom_code = 3'd7;
      7'd43: rom_code = 3'd1;
      7'd44: rom_code = 3'd5;
      7'd45: rom_code = 3'd6;
      7'd46: rom_code = 3'd5;
      7'd47: rom_code = 3'd2;
      7'd48: rom_code = 3'd6;
      7'd49: rom_code = 3'd5;
      7'd51: rom_code = 3'd6;
      7'd53: rom_code = 3'd6;
      7'd54: rom_code = 3'd5;
      7'd55: rom_code = 3'd7;
      7'd57: rom_code = 3'd6;
      7'd58: rom_code = 3'd7;
      7'd59: rom_code = 3'd2;
      7'd62: rom_code = 3'd2;
      7'd64: rom_code = 3'd2;
      7'd66: rom_code = 3'd1;
      7'd67: rom_code = 3'd6;
      7'd68: rom_code = 3'd6;
      7'd69: rom_code = 3'd6;
      7'd70: rom_code = 3'd2;
      7'd73: rom_code = 3'd6;
      7'd74: rom_code = 3'd5;
      7'd76: rom_code = 3'd5;
      7'd77: rom_code = 3'd6;
      7'd78: rom_code = 3'd1;
      7'd79: rom_code = 3'd5;
      default: rom_code = 3'd0;
    endcase
  end
  neat_pot3_nrn u_nrn (
    .mac_clk(mac_clk), .reset(reset), .rom_en(rom_en), .mac_en(mac_en),
    .rom_code(rom_code), .d_sign(d_sign), .d_mag(d_mag), .acc(acc)
  );
endmodule

(* keep_hierarchy *)
module neat_l1_nrn_30 (
  input  wire               mac_clk,
  input  wire               reset,
  input  wire               rom_en,
  input  wire               mac_en,
  input  wire [6:0]         rom_addr,
  input  wire               d_sign,
  input  wire [7:0]         d_mag,
  output wire signed [15:0] acc
);
  reg [2:0] rom_code;
  always @* begin
    case (rom_addr)
      7'd 0: rom_code = 3'd5;
      7'd 1: rom_code = 3'd5;
      7'd 2: rom_code = 3'd7;
      7'd 3: rom_code = 3'd6;
      7'd 4: rom_code = 3'd1;
      7'd 5: rom_code = 3'd1;
      7'd 7: rom_code = 3'd6;
      7'd 8: rom_code = 3'd6;
      7'd 9: rom_code = 3'd1;
      7'd10: rom_code = 3'd1;
      7'd12: rom_code = 3'd6;
      7'd13: rom_code = 3'd6;
      7'd14: rom_code = 3'd2;
      7'd15: rom_code = 3'd2;
      7'd16: rom_code = 3'd5;
      7'd17: rom_code = 3'd3;
      7'd19: rom_code = 3'd7;
      7'd20: rom_code = 3'd2;
      7'd21: rom_code = 3'd6;
      7'd22: rom_code = 3'd1;
      7'd23: rom_code = 3'd1;
      7'd25: rom_code = 3'd5;
      7'd26: rom_code = 3'd1;
      7'd27: rom_code = 3'd2;
      7'd28: rom_code = 3'd1;
      7'd29: rom_code = 3'd2;
      7'd30: rom_code = 3'd2;
      7'd31: rom_code = 3'd3;
      7'd32: rom_code = 3'd5;
      7'd33: rom_code = 3'd2;
      7'd34: rom_code = 3'd5;
      7'd35: rom_code = 3'd3;
      7'd36: rom_code = 3'd1;
      7'd37: rom_code = 3'd5;
      7'd38: rom_code = 3'd3;
      7'd39: rom_code = 3'd6;
      7'd41: rom_code = 3'd6;
      7'd42: rom_code = 3'd2;
      7'd43: rom_code = 3'd3;
      7'd44: rom_code = 3'd3;
      7'd45: rom_code = 3'd3;
      7'd46: rom_code = 3'd6;
      7'd47: rom_code = 3'd2;
      7'd48: rom_code = 3'd3;
      7'd49: rom_code = 3'd5;
      7'd51: rom_code = 3'd2;
      7'd52: rom_code = 3'd2;
      7'd53: rom_code = 3'd6;
      7'd54: rom_code = 3'd5;
      7'd56: rom_code = 3'd2;
      7'd57: rom_code = 3'd5;
      7'd58: rom_code = 3'd7;
      7'd59: rom_code = 3'd2;
      7'd61: rom_code = 3'd1;
      7'd62: rom_code = 3'd5;
      7'd64: rom_code = 3'd5;
      7'd65: rom_code = 3'd1;
      7'd66: rom_code = 3'd1;
      7'd67: rom_code = 3'd5;
      7'd68: rom_code = 3'd1;
      7'd70: rom_code = 3'd6;
      7'd71: rom_code = 3'd6;
      7'd73: rom_code = 3'd5;
      7'd76: rom_code = 3'd5;
      7'd77: rom_code = 3'd5;
      default: rom_code = 3'd0;
    endcase
  end
  neat_pot3_nrn u_nrn (
    .mac_clk(mac_clk), .reset(reset), .rom_en(rom_en), .mac_en(mac_en),
    .rom_code(rom_code), .d_sign(d_sign), .d_mag(d_mag), .acc(acc)
  );
endmodule

(* keep_hierarchy *)
module neat_l1_nrn_31 (
  input  wire               mac_clk,
  input  wire               reset,
  input  wire               rom_en,
  input  wire               mac_en,
  input  wire [6:0]         rom_addr,
  input  wire               d_sign,
  input  wire [7:0]         d_mag,
  output wire signed [15:0] acc
);
  reg [2:0] rom_code;
  always @* begin
    case (rom_addr)
      7'd 0: rom_code = 3'd3;
      7'd 1: rom_code = 3'd1;
      7'd 2: rom_code = 3'd2;
      7'd 4: rom_code = 3'd3;
      7'd 5: rom_code = 3'd2;
      7'd 6: rom_code = 3'd3;
      7'd 7: rom_code = 3'd6;
      7'd 8: rom_code = 3'd5;
      7'd 9: rom_code = 3'd5;
      7'd10: rom_code = 3'd6;
      7'd11: rom_code = 3'd5;
      7'd12: rom_code = 3'd2;
      7'd13: rom_code = 3'd6;
      7'd16: rom_code = 3'd2;
      7'd17: rom_code = 3'd1;
      7'd18: rom_code = 3'd1;
      7'd19: rom_code = 3'd6;
      7'd20: rom_code = 3'd2;
      7'd21: rom_code = 3'd5;
      7'd22: rom_code = 3'd5;
      7'd24: rom_code = 3'd3;
      7'd27: rom_code = 3'd2;
      7'd28: rom_code = 3'd3;
      7'd29: rom_code = 3'd2;
      7'd30: rom_code = 3'd1;
      7'd31: rom_code = 3'd1;
      7'd32: rom_code = 3'd1;
      7'd34: rom_code = 3'd5;
      7'd35: rom_code = 3'd2;
      7'd36: rom_code = 3'd1;
      7'd37: rom_code = 3'd3;
      7'd39: rom_code = 3'd6;
      7'd40: rom_code = 3'd5;
      7'd41: rom_code = 3'd7;
      7'd42: rom_code = 3'd2;
      7'd44: rom_code = 3'd7;
      7'd45: rom_code = 3'd2;
      7'd46: rom_code = 3'd7;
      7'd47: rom_code = 3'd2;
      7'd48: rom_code = 3'd3;
      7'd49: rom_code = 3'd2;
      7'd51: rom_code = 3'd6;
      7'd53: rom_code = 3'd1;
      7'd54: rom_code = 3'd5;
      7'd55: rom_code = 3'd7;
      7'd57: rom_code = 3'd1;
      7'd58: rom_code = 3'd5;
      7'd59: rom_code = 3'd3;
      7'd60: rom_code = 3'd1;
      7'd61: rom_code = 3'd1;
      7'd62: rom_code = 3'd1;
      7'd63: rom_code = 3'd2;
      7'd64: rom_code = 3'd6;
      7'd65: rom_code = 3'd2;
      7'd66: rom_code = 3'd1;
      7'd67: rom_code = 3'd7;
      7'd68: rom_code = 3'd6;
      7'd69: rom_code = 3'd6;
      7'd70: rom_code = 3'd5;
      7'd71: rom_code = 3'd7;
      7'd72: rom_code = 3'd6;
      7'd73: rom_code = 3'd5;
      7'd74: rom_code = 3'd6;
      7'd77: rom_code = 3'd6;
      7'd78: rom_code = 3'd2;
      default: rom_code = 3'd0;
    endcase
  end
  neat_pot3_nrn u_nrn (
    .mac_clk(mac_clk), .reset(reset), .rom_en(rom_en), .mac_en(mac_en),
    .rom_code(rom_code), .d_sign(d_sign), .d_mag(d_mag), .acc(acc)
  );
endmodule

(* keep_hierarchy *)
module neat_l1_nrn_32 (
  input  wire               mac_clk,
  input  wire               reset,
  input  wire               rom_en,
  input  wire               mac_en,
  input  wire [6:0]         rom_addr,
  input  wire               d_sign,
  input  wire [7:0]         d_mag,
  output wire signed [15:0] acc
);
  reg [2:0] rom_code;
  always @* begin
    case (rom_addr)
      7'd 0: rom_code = 3'd3;
      7'd 1: rom_code = 3'd5;
      7'd 3: rom_code = 3'd6;
      7'd 5: rom_code = 3'd1;
      7'd 6: rom_code = 3'd1;
      7'd 7: rom_code = 3'd1;
      7'd 8: rom_code = 3'd3;
      7'd 9: rom_code = 3'd3;
      7'd10: rom_code = 3'd5;
      7'd11: rom_code = 3'd1;
      7'd13: rom_code = 3'd3;
      7'd14: rom_code = 3'd2;
      7'd15: rom_code = 3'd2;
      7'd16: rom_code = 3'd5;
      7'd17: rom_code = 3'd7;
      7'd18: rom_code = 3'd6;
      7'd19: rom_code = 3'd1;
      7'd20: rom_code = 3'd2;
      7'd22: rom_code = 3'd6;
      7'd23: rom_code = 3'd6;
      7'd24: rom_code = 3'd2;
      7'd25: rom_code = 3'd1;
      7'd27: rom_code = 3'd5;
      7'd28: rom_code = 3'd3;
      7'd30: rom_code = 3'd1;
      7'd31: rom_code = 3'd1;
      7'd32: rom_code = 3'd2;
      7'd33: rom_code = 3'd3;
      7'd35: rom_code = 3'd2;
      7'd36: rom_code = 3'd7;
      7'd37: rom_code = 3'd7;
      7'd38: rom_code = 3'd7;
      7'd39: rom_code = 3'd5;
      7'd40: rom_code = 3'd2;
      7'd41: rom_code = 3'd6;
      7'd42: rom_code = 3'd1;
      7'd43: rom_code = 3'd7;
      7'd44: rom_code = 3'd2;
      7'd45: rom_code = 3'd7;
      7'd47: rom_code = 3'd2;
      7'd48: rom_code = 3'd3;
      7'd49: rom_code = 3'd6;
      7'd50: rom_code = 3'd2;
      7'd51: rom_code = 3'd1;
      7'd52: rom_code = 3'd1;
      7'd53: rom_code = 3'd2;
      7'd54: rom_code = 3'd2;
      7'd55: rom_code = 3'd7;
      7'd56: rom_code = 3'd3;
      7'd57: rom_code = 3'd2;
      7'd58: rom_code = 3'd1;
      7'd61: rom_code = 3'd1;
      7'd62: rom_code = 3'd1;
      7'd63: rom_code = 3'd5;
      7'd64: rom_code = 3'd3;
      7'd65: rom_code = 3'd5;
      7'd67: rom_code = 3'd5;
      7'd68: rom_code = 3'd1;
      7'd69: rom_code = 3'd3;
      7'd70: rom_code = 3'd1;
      7'd71: rom_code = 3'd1;
      7'd72: rom_code = 3'd2;
      7'd73: rom_code = 3'd1;
      7'd74: rom_code = 3'd5;
      7'd75: rom_code = 3'd6;
      7'd76: rom_code = 3'd1;
      7'd77: rom_code = 3'd5;
      7'd78: rom_code = 3'd2;
      7'd79: rom_code = 3'd5;
      default: rom_code = 3'd0;
    endcase
  end
  neat_pot3_nrn u_nrn (
    .mac_clk(mac_clk), .reset(reset), .rom_en(rom_en), .mac_en(mac_en),
    .rom_code(rom_code), .d_sign(d_sign), .d_mag(d_mag), .acc(acc)
  );
endmodule

(* keep_hierarchy *)
module neat_l1_nrn_33 (
  input  wire               mac_clk,
  input  wire               reset,
  input  wire               rom_en,
  input  wire               mac_en,
  input  wire [6:0]         rom_addr,
  input  wire               d_sign,
  input  wire [7:0]         d_mag,
  output wire signed [15:0] acc
);
  reg [2:0] rom_code;
  always @* begin
    case (rom_addr)
      7'd 0: rom_code = 3'd6;
      7'd 2: rom_code = 3'd7;
      7'd 3: rom_code = 3'd6;
      7'd 4: rom_code = 3'd1;
      7'd 5: rom_code = 3'd5;
      7'd 8: rom_code = 3'd2;
      7'd 9: rom_code = 3'd6;
      7'd10: rom_code = 3'd1;
      7'd11: rom_code = 3'd2;
      7'd12: rom_code = 3'd2;
      7'd13: rom_code = 3'd5;
      7'd14: rom_code = 3'd1;
      7'd15: rom_code = 3'd7;
      7'd16: rom_code = 3'd1;
      7'd17: rom_code = 3'd7;
      7'd18: rom_code = 3'd7;
      7'd19: rom_code = 3'd5;
      7'd21: rom_code = 3'd6;
      7'd22: rom_code = 3'd5;
      7'd23: rom_code = 3'd6;
      7'd24: rom_code = 3'd5;
      7'd25: rom_code = 3'd6;
      7'd26: rom_code = 3'd3;
      7'd27: rom_code = 3'd1;
      7'd28: rom_code = 3'd2;
      7'd29: rom_code = 3'd5;
      7'd31: rom_code = 3'd2;
      7'd32: rom_code = 3'd3;
      7'd33: rom_code = 3'd2;
      7'd34: rom_code = 3'd1;
      7'd36: rom_code = 3'd2;
      7'd38: rom_code = 3'd2;
      7'd39: rom_code = 3'd5;
      7'd40: rom_code = 3'd2;
      7'd41: rom_code = 3'd2;
      7'd42: rom_code = 3'd1;
      7'd43: rom_code = 3'd3;
      7'd44: rom_code = 3'd2;
      7'd45: rom_code = 3'd2;
      7'd46: rom_code = 3'd3;
      7'd47: rom_code = 3'd1;
      7'd48: rom_code = 3'd5;
      7'd49: rom_code = 3'd2;
      7'd50: rom_code = 3'd7;
      7'd52: rom_code = 3'd6;
      7'd53: rom_code = 3'd5;
      7'd54: rom_code = 3'd7;
      7'd55: rom_code = 3'd5;
      7'd56: rom_code = 3'd2;
      7'd57: rom_code = 3'd2;
      7'd58: rom_code = 3'd3;
      7'd59: rom_code = 3'd3;
      7'd60: rom_code = 3'd5;
      7'd61: rom_code = 3'd1;
      7'd62: rom_code = 3'd5;
      7'd63: rom_code = 3'd2;
      7'd65: rom_code = 3'd5;
      7'd66: rom_code = 3'd6;
      7'd67: rom_code = 3'd7;
      7'd69: rom_code = 3'd5;
      7'd71: rom_code = 3'd7;
      7'd72: rom_code = 3'd2;
      7'd73: rom_code = 3'd6;
      7'd75: rom_code = 3'd1;
      7'd76: rom_code = 3'd6;
      7'd77: rom_code = 3'd6;
      7'd78: rom_code = 3'd5;
      7'd79: rom_code = 3'd3;
      default: rom_code = 3'd0;
    endcase
  end
  neat_pot3_nrn u_nrn (
    .mac_clk(mac_clk), .reset(reset), .rom_en(rom_en), .mac_en(mac_en),
    .rom_code(rom_code), .d_sign(d_sign), .d_mag(d_mag), .acc(acc)
  );
endmodule

(* keep_hierarchy *)
module neat_l1_nrn_34 (
  input  wire               mac_clk,
  input  wire               reset,
  input  wire               rom_en,
  input  wire               mac_en,
  input  wire [6:0]         rom_addr,
  input  wire               d_sign,
  input  wire [7:0]         d_mag,
  output wire signed [15:0] acc
);
  reg [2:0] rom_code;
  always @* begin
    case (rom_addr)
      7'd 0: rom_code = 3'd6;
      7'd 1: rom_code = 3'd1;
      7'd 2: rom_code = 3'd5;
      7'd 4: rom_code = 3'd7;
      7'd 5: rom_code = 3'd2;
      7'd 6: rom_code = 3'd5;
      7'd 7: rom_code = 3'd2;
      7'd 8: rom_code = 3'd2;
      7'd 9: rom_code = 3'd1;
      7'd10: rom_code = 3'd1;
      7'd11: rom_code = 3'd5;
      7'd13: rom_code = 3'd2;
      7'd16: rom_code = 3'd1;
      7'd17: rom_code = 3'd3;
      7'd18: rom_code = 3'd1;
      7'd19: rom_code = 3'd6;
      7'd20: rom_code = 3'd6;
      7'd21: rom_code = 3'd3;
      7'd22: rom_code = 3'd7;
      7'd23: rom_code = 3'd1;
      7'd24: rom_code = 3'd1;
      7'd25: rom_code = 3'd1;
      7'd27: rom_code = 3'd2;
      7'd28: rom_code = 3'd1;
      7'd29: rom_code = 3'd6;
      7'd30: rom_code = 3'd6;
      7'd31: rom_code = 3'd6;
      7'd32: rom_code = 3'd2;
      7'd33: rom_code = 3'd7;
      7'd34: rom_code = 3'd2;
      7'd36: rom_code = 3'd5;
      7'd37: rom_code = 3'd3;
      7'd38: rom_code = 3'd1;
      7'd40: rom_code = 3'd6;
      7'd42: rom_code = 3'd6;
      7'd43: rom_code = 3'd7;
      7'd44: rom_code = 3'd2;
      7'd45: rom_code = 3'd6;
      7'd46: rom_code = 3'd3;
      7'd47: rom_code = 3'd6;
      7'd48: rom_code = 3'd5;
      7'd50: rom_code = 3'd2;
      7'd53: rom_code = 3'd7;
      7'd54: rom_code = 3'd5;
      7'd55: rom_code = 3'd7;
      7'd56: rom_code = 3'd1;
      7'd57: rom_code = 3'd1;
      7'd58: rom_code = 3'd6;
      7'd59: rom_code = 3'd3;
      7'd60: rom_code = 3'd2;
      7'd62: rom_code = 3'd1;
      7'd64: rom_code = 3'd1;
      7'd65: rom_code = 3'd6;
      7'd66: rom_code = 3'd1;
      7'd68: rom_code = 3'd2;
      7'd70: rom_code = 3'd1;
      7'd71: rom_code = 3'd2;
      7'd72: rom_code = 3'd5;
      7'd73: rom_code = 3'd5;
      7'd74: rom_code = 3'd6;
      7'd75: rom_code = 3'd5;
      7'd76: rom_code = 3'd6;
      default: rom_code = 3'd0;
    endcase
  end
  neat_pot3_nrn u_nrn (
    .mac_clk(mac_clk), .reset(reset), .rom_en(rom_en), .mac_en(mac_en),
    .rom_code(rom_code), .d_sign(d_sign), .d_mag(d_mag), .acc(acc)
  );
endmodule

(* keep_hierarchy *)
module neat_l1_nrn_35 (
  input  wire               mac_clk,
  input  wire               reset,
  input  wire               rom_en,
  input  wire               mac_en,
  input  wire [6:0]         rom_addr,
  input  wire               d_sign,
  input  wire [7:0]         d_mag,
  output wire signed [15:0] acc
);
  reg [2:0] rom_code;
  always @* begin
    case (rom_addr)
      7'd 0: rom_code = 3'd7;
      7'd 1: rom_code = 3'd1;
      7'd 2: rom_code = 3'd1;
      7'd 3: rom_code = 3'd2;
      7'd 4: rom_code = 3'd1;
      7'd 5: rom_code = 3'd6;
      7'd 6: rom_code = 3'd6;
      7'd 7: rom_code = 3'd6;
      7'd 8: rom_code = 3'd6;
      7'd 9: rom_code = 3'd6;
      7'd10: rom_code = 3'd6;
      7'd11: rom_code = 3'd6;
      7'd12: rom_code = 3'd6;
      7'd13: rom_code = 3'd6;
      7'd14: rom_code = 3'd6;
      7'd15: rom_code = 3'd2;
      7'd18: rom_code = 3'd3;
      7'd19: rom_code = 3'd1;
      7'd20: rom_code = 3'd7;
      7'd21: rom_code = 3'd7;
      7'd22: rom_code = 3'd5;
      7'd23: rom_code = 3'd5;
      7'd25: rom_code = 3'd7;
      7'd26: rom_code = 3'd7;
      7'd27: rom_code = 3'd2;
      7'd28: rom_code = 3'd3;
      7'd30: rom_code = 3'd1;
      7'd31: rom_code = 3'd5;
      7'd32: rom_code = 3'd5;
      7'd33: rom_code = 3'd6;
      7'd34: rom_code = 3'd7;
      7'd35: rom_code = 3'd6;
      7'd36: rom_code = 3'd2;
      7'd37: rom_code = 3'd2;
      7'd39: rom_code = 3'd2;
      7'd40: rom_code = 3'd2;
      7'd41: rom_code = 3'd7;
      7'd42: rom_code = 3'd6;
      7'd43: rom_code = 3'd6;
      7'd44: rom_code = 3'd7;
      7'd45: rom_code = 3'd6;
      7'd47: rom_code = 3'd2;
      7'd48: rom_code = 3'd1;
      7'd49: rom_code = 3'd3;
      7'd51: rom_code = 3'd6;
      7'd53: rom_code = 3'd2;
      7'd54: rom_code = 3'd5;
      7'd55: rom_code = 3'd7;
      7'd56: rom_code = 3'd7;
      7'd57: rom_code = 3'd7;
      7'd58: rom_code = 3'd7;
      7'd59: rom_code = 3'd2;
      7'd60: rom_code = 3'd1;
      7'd61: rom_code = 3'd1;
      7'd62: rom_code = 3'd5;
      7'd63: rom_code = 3'd3;
      7'd64: rom_code = 3'd5;
      7'd65: rom_code = 3'd5;
      7'd66: rom_code = 3'd2;
      7'd67: rom_code = 3'd5;
      7'd68: rom_code = 3'd6;
      7'd69: rom_code = 3'd7;
      7'd70: rom_code = 3'd6;
      7'd71: rom_code = 3'd6;
      7'd72: rom_code = 3'd6;
      7'd73: rom_code = 3'd6;
      7'd74: rom_code = 3'd1;
      7'd75: rom_code = 3'd5;
      7'd76: rom_code = 3'd5;
      7'd77: rom_code = 3'd6;
      7'd78: rom_code = 3'd2;
      7'd79: rom_code = 3'd5;
      default: rom_code = 3'd0;
    endcase
  end
  neat_pot3_nrn u_nrn (
    .mac_clk(mac_clk), .reset(reset), .rom_en(rom_en), .mac_en(mac_en),
    .rom_code(rom_code), .d_sign(d_sign), .d_mag(d_mag), .acc(acc)
  );
endmodule

(* keep_hierarchy *)
module neat_l1_nrn_36 (
  input  wire               mac_clk,
  input  wire               reset,
  input  wire               rom_en,
  input  wire               mac_en,
  input  wire [6:0]         rom_addr,
  input  wire               d_sign,
  input  wire [7:0]         d_mag,
  output wire signed [15:0] acc
);
  reg [2:0] rom_code;
  always @* begin
    case (rom_addr)
      7'd 0: rom_code = 3'd2;
      7'd 1: rom_code = 3'd3;
      7'd 2: rom_code = 3'd2;
      7'd 3: rom_code = 3'd2;
      7'd 4: rom_code = 3'd1;
      7'd 5: rom_code = 3'd7;
      7'd 6: rom_code = 3'd1;
      7'd 7: rom_code = 3'd6;
      7'd 8: rom_code = 3'd3;
      7'd 9: rom_code = 3'd5;
      7'd10: rom_code = 3'd7;
      7'd11: rom_code = 3'd1;
      7'd12: rom_code = 3'd2;
      7'd13: rom_code = 3'd2;
      7'd14: rom_code = 3'd3;
      7'd15: rom_code = 3'd7;
      7'd17: rom_code = 3'd6;
      7'd18: rom_code = 3'd5;
      7'd19: rom_code = 3'd3;
      7'd20: rom_code = 3'd2;
      7'd21: rom_code = 3'd1;
      7'd22: rom_code = 3'd1;
      7'd23: rom_code = 3'd3;
      7'd24: rom_code = 3'd1;
      7'd25: rom_code = 3'd5;
      7'd26: rom_code = 3'd5;
      7'd27: rom_code = 3'd2;
      7'd28: rom_code = 3'd3;
      7'd30: rom_code = 3'd5;
      7'd31: rom_code = 3'd1;
      7'd33: rom_code = 3'd1;
      7'd34: rom_code = 3'd2;
      7'd35: rom_code = 3'd7;
      7'd36: rom_code = 3'd5;
      7'd37: rom_code = 3'd3;
      7'd39: rom_code = 3'd3;
      7'd40: rom_code = 3'd6;
      7'd41: rom_code = 3'd7;
      7'd43: rom_code = 3'd1;
      7'd44: rom_code = 3'd6;
      7'd45: rom_code = 3'd1;
      7'd46: rom_code = 3'd7;
      7'd47: rom_code = 3'd6;
      7'd48: rom_code = 3'd7;
      7'd49: rom_code = 3'd2;
      7'd50: rom_code = 3'd3;
      7'd51: rom_code = 3'd1;
      7'd53: rom_code = 3'd2;
      7'd54: rom_code = 3'd7;
      7'd55: rom_code = 3'd3;
      7'd56: rom_code = 3'd6;
      7'd57: rom_code = 3'd3;
      7'd58: rom_code = 3'd7;
      7'd59: rom_code = 3'd7;
      7'd60: rom_code = 3'd2;
      7'd61: rom_code = 3'd5;
      7'd62: rom_code = 3'd1;
      7'd63: rom_code = 3'd3;
      7'd64: rom_code = 3'd7;
      7'd65: rom_code = 3'd1;
      7'd66: rom_code = 3'd7;
      7'd67: rom_code = 3'd6;
      7'd68: rom_code = 3'd7;
      7'd69: rom_code = 3'd6;
      7'd71: rom_code = 3'd6;
      7'd72: rom_code = 3'd2;
      7'd73: rom_code = 3'd2;
      7'd74: rom_code = 3'd6;
      7'd75: rom_code = 3'd1;
      7'd76: rom_code = 3'd7;
      7'd78: rom_code = 3'd6;
      7'd79: rom_code = 3'd6;
      default: rom_code = 3'd0;
    endcase
  end
  neat_pot3_nrn u_nrn (
    .mac_clk(mac_clk), .reset(reset), .rom_en(rom_en), .mac_en(mac_en),
    .rom_code(rom_code), .d_sign(d_sign), .d_mag(d_mag), .acc(acc)
  );
endmodule

(* keep_hierarchy *)
module neat_l1_nrn_37 (
  input  wire               mac_clk,
  input  wire               reset,
  input  wire               rom_en,
  input  wire               mac_en,
  input  wire [6:0]         rom_addr,
  input  wire               d_sign,
  input  wire [7:0]         d_mag,
  output wire signed [15:0] acc
);
  reg [2:0] rom_code;
  always @* begin
    case (rom_addr)
      7'd 0: rom_code = 3'd7;
      7'd 1: rom_code = 3'd6;
      7'd 2: rom_code = 3'd2;
      7'd 3: rom_code = 3'd2;
      7'd 4: rom_code = 3'd6;
      7'd 5: rom_code = 3'd2;
      7'd 6: rom_code = 3'd1;
      7'd 7: rom_code = 3'd6;
      7'd 9: rom_code = 3'd1;
      7'd10: rom_code = 3'd2;
      7'd11: rom_code = 3'd6;
      7'd12: rom_code = 3'd5;
      7'd13: rom_code = 3'd3;
      7'd14: rom_code = 3'd6;
      7'd15: rom_code = 3'd2;
      7'd16: rom_code = 3'd6;
      7'd17: rom_code = 3'd3;
      7'd18: rom_code = 3'd2;
      7'd19: rom_code = 3'd1;
      7'd20: rom_code = 3'd6;
      7'd21: rom_code = 3'd1;
      7'd23: rom_code = 3'd5;
      7'd24: rom_code = 3'd7;
      7'd25: rom_code = 3'd6;
      7'd26: rom_code = 3'd7;
      7'd27: rom_code = 3'd7;
      7'd28: rom_code = 3'd6;
      7'd29: rom_code = 3'd5;
      7'd31: rom_code = 3'd6;
      7'd32: rom_code = 3'd6;
      7'd33: rom_code = 3'd1;
      7'd34: rom_code = 3'd1;
      7'd35: rom_code = 3'd3;
      7'd36: rom_code = 3'd7;
      7'd37: rom_code = 3'd1;
      7'd38: rom_code = 3'd1;
      7'd39: rom_code = 3'd1;
      7'd40: rom_code = 3'd2;
      7'd41: rom_code = 3'd1;
      7'd42: rom_code = 3'd6;
      7'd43: rom_code = 3'd3;
      7'd44: rom_code = 3'd6;
      7'd45: rom_code = 3'd7;
      7'd46: rom_code = 3'd5;
      7'd48: rom_code = 3'd2;
      7'd49: rom_code = 3'd1;
      7'd51: rom_code = 3'd6;
      7'd52: rom_code = 3'd5;
      7'd53: rom_code = 3'd5;
      7'd54: rom_code = 3'd3;
      7'd55: rom_code = 3'd7;
      7'd57: rom_code = 3'd6;
      7'd59: rom_code = 3'd2;
      7'd60: rom_code = 3'd1;
      7'd61: rom_code = 3'd5;
      7'd62: rom_code = 3'd1;
      7'd63: rom_code = 3'd1;
      7'd64: rom_code = 3'd6;
      7'd65: rom_code = 3'd5;
      7'd67: rom_code = 3'd1;
      7'd69: rom_code = 3'd5;
      7'd70: rom_code = 3'd1;
      7'd72: rom_code = 3'd1;
      7'd76: rom_code = 3'd3;
      7'd77: rom_code = 3'd2;
      7'd78: rom_code = 3'd2;
      default: rom_code = 3'd0;
    endcase
  end
  neat_pot3_nrn u_nrn (
    .mac_clk(mac_clk), .reset(reset), .rom_en(rom_en), .mac_en(mac_en),
    .rom_code(rom_code), .d_sign(d_sign), .d_mag(d_mag), .acc(acc)
  );
endmodule

(* keep_hierarchy *)
module neat_l1_nrn_38 (
  input  wire               mac_clk,
  input  wire               reset,
  input  wire               rom_en,
  input  wire               mac_en,
  input  wire [6:0]         rom_addr,
  input  wire               d_sign,
  input  wire [7:0]         d_mag,
  output wire signed [15:0] acc
);
  reg [2:0] rom_code;
  always @* begin
    case (rom_addr)
      7'd 0: rom_code = 3'd7;
      7'd 1: rom_code = 3'd6;
      7'd 2: rom_code = 3'd6;
      7'd 5: rom_code = 3'd2;
      7'd 6: rom_code = 3'd5;
      7'd 7: rom_code = 3'd6;
      7'd 8: rom_code = 3'd1;
      7'd 9: rom_code = 3'd5;
      7'd10: rom_code = 3'd6;
      7'd11: rom_code = 3'd1;
      7'd12: rom_code = 3'd3;
      7'd13: rom_code = 3'd3;
      7'd14: rom_code = 3'd2;
      7'd15: rom_code = 3'd2;
      7'd16: rom_code = 3'd2;
      7'd17: rom_code = 3'd1;
      7'd18: rom_code = 3'd1;
      7'd20: rom_code = 3'd7;
      7'd21: rom_code = 3'd5;
      7'd22: rom_code = 3'd7;
      7'd23: rom_code = 3'd1;
      7'd24: rom_code = 3'd6;
      7'd25: rom_code = 3'd5;
      7'd26: rom_code = 3'd7;
      7'd27: rom_code = 3'd2;
      7'd28: rom_code = 3'd3;
      7'd30: rom_code = 3'd1;
      7'd32: rom_code = 3'd2;
      7'd33: rom_code = 3'd1;
      7'd34: rom_code = 3'd2;
      7'd35: rom_code = 3'd5;
      7'd36: rom_code = 3'd2;
      7'd37: rom_code = 3'd3;
      7'd38: rom_code = 3'd7;
      7'd39: rom_code = 3'd1;
      7'd40: rom_code = 3'd1;
      7'd41: rom_code = 3'd5;
      7'd42: rom_code = 3'd5;
      7'd43: rom_code = 3'd5;
      7'd44: rom_code = 3'd6;
      7'd45: rom_code = 3'd1;
      7'd49: rom_code = 3'd3;
      7'd50: rom_code = 3'd2;
      7'd51: rom_code = 3'd2;
      7'd54: rom_code = 3'd1;
      7'd55: rom_code = 3'd6;
      7'd56: rom_code = 3'd6;
      7'd58: rom_code = 3'd5;
      7'd59: rom_code = 3'd2;
      7'd60: rom_code = 3'd2;
      7'd61: rom_code = 3'd2;
      7'd62: rom_code = 3'd1;
      7'd63: rom_code = 3'd2;
      7'd64: rom_code = 3'd2;
      7'd66: rom_code = 3'd5;
      7'd67: rom_code = 3'd5;
      7'd68: rom_code = 3'd6;
      7'd69: rom_code = 3'd6;
      7'd70: rom_code = 3'd5;
      7'd71: rom_code = 3'd1;
      7'd72: rom_code = 3'd6;
      7'd73: rom_code = 3'd1;
      7'd75: rom_code = 3'd3;
      7'd77: rom_code = 3'd5;
      7'd79: rom_code = 3'd6;
      default: rom_code = 3'd0;
    endcase
  end
  neat_pot3_nrn u_nrn (
    .mac_clk(mac_clk), .reset(reset), .rom_en(rom_en), .mac_en(mac_en),
    .rom_code(rom_code), .d_sign(d_sign), .d_mag(d_mag), .acc(acc)
  );
endmodule

(* keep_hierarchy *)
module neat_l1_nrn_39 (
  input  wire               mac_clk,
  input  wire               reset,
  input  wire               rom_en,
  input  wire               mac_en,
  input  wire [6:0]         rom_addr,
  input  wire               d_sign,
  input  wire [7:0]         d_mag,
  output wire signed [15:0] acc
);
  reg [2:0] rom_code;
  always @* begin
    case (rom_addr)
      7'd 0: rom_code = 3'd7;
      7'd 1: rom_code = 3'd2;
      7'd 3: rom_code = 3'd2;
      7'd 4: rom_code = 3'd1;
      7'd 5: rom_code = 3'd5;
      7'd 6: rom_code = 3'd6;
      7'd 8: rom_code = 3'd5;
      7'd 9: rom_code = 3'd5;
      7'd10: rom_code = 3'd2;
      7'd11: rom_code = 3'd2;
      7'd12: rom_code = 3'd3;
      7'd13: rom_code = 3'd1;
      7'd14: rom_code = 3'd6;
      7'd15: rom_code = 3'd6;
      7'd16: rom_code = 3'd2;
      7'd18: rom_code = 3'd5;
      7'd20: rom_code = 3'd7;
      7'd21: rom_code = 3'd2;
      7'd23: rom_code = 3'd2;
      7'd24: rom_code = 3'd3;
      7'd25: rom_code = 3'd6;
      7'd26: rom_code = 3'd3;
      7'd27: rom_code = 3'd5;
      7'd28: rom_code = 3'd7;
      7'd29: rom_code = 3'd7;
      7'd30: rom_code = 3'd5;
      7'd31: rom_code = 3'd1;
      7'd32: rom_code = 3'd1;
      7'd33: rom_code = 3'd5;
      7'd34: rom_code = 3'd5;
      7'd35: rom_code = 3'd5;
      7'd36: rom_code = 3'd3;
      7'd37: rom_code = 3'd7;
      7'd39: rom_code = 3'd1;
      7'd40: rom_code = 3'd2;
      7'd41: rom_code = 3'd2;
      7'd42: rom_code = 3'd1;
      7'd44: rom_code = 3'd1;
      7'd45: rom_code = 3'd5;
      7'd46: rom_code = 3'd3;
      7'd47: rom_code = 3'd5;
      7'd50: rom_code = 3'd6;
      7'd52: rom_code = 3'd2;
      7'd54: rom_code = 3'd5;
      7'd55: rom_code = 3'd3;
      7'd56: rom_code = 3'd5;
      7'd58: rom_code = 3'd2;
      7'd59: rom_code = 3'd2;
      7'd60: rom_code = 3'd3;
      7'd61: rom_code = 3'd6;
      7'd63: rom_code = 3'd7;
      7'd64: rom_code = 3'd1;
      7'd65: rom_code = 3'd7;
      7'd66: rom_code = 3'd6;
      7'd67: rom_code = 3'd1;
      7'd68: rom_code = 3'd1;
      7'd69: rom_code = 3'd3;
      7'd70: rom_code = 3'd2;
      7'd71: rom_code = 3'd2;
      7'd72: rom_code = 3'd2;
      7'd73: rom_code = 3'd1;
      7'd74: rom_code = 3'd6;
      7'd76: rom_code = 3'd5;
      7'd77: rom_code = 3'd1;
      7'd78: rom_code = 3'd7;
      7'd79: rom_code = 3'd1;
      default: rom_code = 3'd0;
    endcase
  end
  neat_pot3_nrn u_nrn (
    .mac_clk(mac_clk), .reset(reset), .rom_en(rom_en), .mac_en(mac_en),
    .rom_code(rom_code), .d_sign(d_sign), .d_mag(d_mag), .acc(acc)
  );
endmodule

(* keep_hierarchy *)
module neat_l1_nrn_40 (
  input  wire               mac_clk,
  input  wire               reset,
  input  wire               rom_en,
  input  wire               mac_en,
  input  wire [6:0]         rom_addr,
  input  wire               d_sign,
  input  wire [7:0]         d_mag,
  output wire signed [15:0] acc
);
  reg [2:0] rom_code;
  always @* begin
    case (rom_addr)
      7'd 0: rom_code = 3'd6;
      7'd 1: rom_code = 3'd7;
      7'd 2: rom_code = 3'd7;
      7'd 3: rom_code = 3'd1;
      7'd 5: rom_code = 3'd3;
      7'd 6: rom_code = 3'd6;
      7'd 7: rom_code = 3'd2;
      7'd 8: rom_code = 3'd2;
      7'd 9: rom_code = 3'd6;
      7'd10: rom_code = 3'd5;
      7'd11: rom_code = 3'd5;
      7'd12: rom_code = 3'd2;
      7'd13: rom_code = 3'd1;
      7'd14: rom_code = 3'd6;
      7'd17: rom_code = 3'd2;
      7'd18: rom_code = 3'd6;
      7'd19: rom_code = 3'd6;
      7'd20: rom_code = 3'd5;
      7'd21: rom_code = 3'd6;
      7'd22: rom_code = 3'd6;
      7'd23: rom_code = 3'd6;
      7'd24: rom_code = 3'd2;
      7'd25: rom_code = 3'd6;
      7'd27: rom_code = 3'd1;
      7'd28: rom_code = 3'd2;
      7'd29: rom_code = 3'd7;
      7'd30: rom_code = 3'd2;
      7'd32: rom_code = 3'd3;
      7'd33: rom_code = 3'd2;
      7'd34: rom_code = 3'd6;
      7'd35: rom_code = 3'd2;
      7'd36: rom_code = 3'd3;
      7'd37: rom_code = 3'd2;
      7'd38: rom_code = 3'd3;
      7'd39: rom_code = 3'd7;
      7'd40: rom_code = 3'd2;
      7'd42: rom_code = 3'd3;
      7'd43: rom_code = 3'd6;
      7'd44: rom_code = 3'd6;
      7'd45: rom_code = 3'd5;
      7'd46: rom_code = 3'd2;
      7'd47: rom_code = 3'd2;
      7'd48: rom_code = 3'd2;
      7'd50: rom_code = 3'd5;
      7'd51: rom_code = 3'd2;
      7'd52: rom_code = 3'd6;
      7'd53: rom_code = 3'd6;
      7'd54: rom_code = 3'd6;
      7'd55: rom_code = 3'd6;
      7'd56: rom_code = 3'd1;
      7'd57: rom_code = 3'd3;
      7'd58: rom_code = 3'd6;
      7'd59: rom_code = 3'd2;
      7'd60: rom_code = 3'd1;
      7'd63: rom_code = 3'd2;
      7'd64: rom_code = 3'd5;
      7'd66: rom_code = 3'd6;
      7'd68: rom_code = 3'd5;
      7'd70: rom_code = 3'd5;
      7'd71: rom_code = 3'd1;
      7'd73: rom_code = 3'd5;
      7'd74: rom_code = 3'd3;
      7'd75: rom_code = 3'd1;
      7'd77: rom_code = 3'd5;
      7'd78: rom_code = 3'd5;
      7'd79: rom_code = 3'd1;
      default: rom_code = 3'd0;
    endcase
  end
  neat_pot3_nrn u_nrn (
    .mac_clk(mac_clk), .reset(reset), .rom_en(rom_en), .mac_en(mac_en),
    .rom_code(rom_code), .d_sign(d_sign), .d_mag(d_mag), .acc(acc)
  );
endmodule

(* keep_hierarchy *)
module neat_l1_nrn_41 (
  input  wire               mac_clk,
  input  wire               reset,
  input  wire               rom_en,
  input  wire               mac_en,
  input  wire [6:0]         rom_addr,
  input  wire               d_sign,
  input  wire [7:0]         d_mag,
  output wire signed [15:0] acc
);
  reg [2:0] rom_code;
  always @* begin
    case (rom_addr)
      7'd 0: rom_code = 3'd6;
      7'd 1: rom_code = 3'd1;
      7'd 2: rom_code = 3'd6;
      7'd 3: rom_code = 3'd1;
      7'd 5: rom_code = 3'd1;
      7'd 6: rom_code = 3'd6;
      7'd 8: rom_code = 3'd5;
      7'd 9: rom_code = 3'd2;
      7'd10: rom_code = 3'd1;
      7'd11: rom_code = 3'd6;
      7'd12: rom_code = 3'd2;
      7'd13: rom_code = 3'd2;
      7'd14: rom_code = 3'd7;
      7'd15: rom_code = 3'd1;
      7'd17: rom_code = 3'd1;
      7'd18: rom_code = 3'd6;
      7'd19: rom_code = 3'd6;
      7'd20: rom_code = 3'd6;
      7'd21: rom_code = 3'd6;
      7'd22: rom_code = 3'd1;
      7'd23: rom_code = 3'd1;
      7'd24: rom_code = 3'd2;
      7'd25: rom_code = 3'd7;
      7'd26: rom_code = 3'd6;
      7'd27: rom_code = 3'd3;
      7'd28: rom_code = 3'd2;
      7'd29: rom_code = 3'd1;
      7'd30: rom_code = 3'd2;
      7'd31: rom_code = 3'd3;
      7'd32: rom_code = 3'd2;
      7'd33: rom_code = 3'd1;
      7'd35: rom_code = 3'd1;
      7'd36: rom_code = 3'd2;
      7'd37: rom_code = 3'd2;
      7'd38: rom_code = 3'd1;
      7'd39: rom_code = 3'd6;
      7'd40: rom_code = 3'd2;
      7'd41: rom_code = 3'd5;
      7'd42: rom_code = 3'd5;
      7'd43: rom_code = 3'd1;
      7'd44: rom_code = 3'd6;
      7'd45: rom_code = 3'd6;
      7'd46: rom_code = 3'd3;
      7'd47: rom_code = 3'd3;
      7'd48: rom_code = 3'd3;
      7'd49: rom_code = 3'd3;
      7'd51: rom_code = 3'd6;
      7'd52: rom_code = 3'd5;
      7'd53: rom_code = 3'd5;
      7'd54: rom_code = 3'd6;
      7'd55: rom_code = 3'd7;
      7'd56: rom_code = 3'd7;
      7'd57: rom_code = 3'd2;
      7'd58: rom_code = 3'd1;
      7'd59: rom_code = 3'd3;
      7'd61: rom_code = 3'd2;
      7'd62: rom_code = 3'd1;
      7'd63: rom_code = 3'd2;
      7'd64: rom_code = 3'd5;
      7'd65: rom_code = 3'd7;
      7'd66: rom_code = 3'd1;
      7'd67: rom_code = 3'd6;
      7'd68: rom_code = 3'd5;
      7'd69: rom_code = 3'd5;
      7'd70: rom_code = 3'd5;
      7'd71: rom_code = 3'd5;
      7'd72: rom_code = 3'd5;
      7'd75: rom_code = 3'd5;
      7'd77: rom_code = 3'd6;
      7'd78: rom_code = 3'd2;
      7'd79: rom_code = 3'd2;
      default: rom_code = 3'd0;
    endcase
  end
  neat_pot3_nrn u_nrn (
    .mac_clk(mac_clk), .reset(reset), .rom_en(rom_en), .mac_en(mac_en),
    .rom_code(rom_code), .d_sign(d_sign), .d_mag(d_mag), .acc(acc)
  );
endmodule

(* keep_hierarchy *)
module neat_l1_nrn_42 (
  input  wire               mac_clk,
  input  wire               reset,
  input  wire               rom_en,
  input  wire               mac_en,
  input  wire [6:0]         rom_addr,
  input  wire               d_sign,
  input  wire [7:0]         d_mag,
  output wire signed [15:0] acc
);
  reg [2:0] rom_code;
  always @* begin
    case (rom_addr)
      7'd 0: rom_code = 3'd2;
      7'd 1: rom_code = 3'd5;
      7'd 2: rom_code = 3'd7;
      7'd 3: rom_code = 3'd2;
      7'd 4: rom_code = 3'd6;
      7'd 5: rom_code = 3'd7;
      7'd 6: rom_code = 3'd2;
      7'd 7: rom_code = 3'd2;
      7'd 8: rom_code = 3'd3;
      7'd 9: rom_code = 3'd3;
      7'd10: rom_code = 3'd6;
      7'd11: rom_code = 3'd6;
      7'd13: rom_code = 3'd2;
      7'd14: rom_code = 3'd3;
      7'd15: rom_code = 3'd7;
      7'd16: rom_code = 3'd7;
      7'd17: rom_code = 3'd7;
      7'd18: rom_code = 3'd7;
      7'd19: rom_code = 3'd3;
      7'd20: rom_code = 3'd1;
      7'd21: rom_code = 3'd5;
      7'd22: rom_code = 3'd7;
      7'd23: rom_code = 3'd2;
      7'd24: rom_code = 3'd5;
      7'd25: rom_code = 3'd1;
      7'd26: rom_code = 3'd6;
      7'd28: rom_code = 3'd2;
      7'd29: rom_code = 3'd1;
      7'd30: rom_code = 3'd6;
      7'd31: rom_code = 3'd7;
      7'd32: rom_code = 3'd2;
      7'd33: rom_code = 3'd6;
      7'd34: rom_code = 3'd3;
      7'd35: rom_code = 3'd6;
      7'd36: rom_code = 3'd6;
      7'd37: rom_code = 3'd3;
      7'd38: rom_code = 3'd2;
      7'd40: rom_code = 3'd7;
      7'd42: rom_code = 3'd5;
      7'd43: rom_code = 3'd1;
      7'd44: rom_code = 3'd5;
      7'd45: rom_code = 3'd3;
      7'd46: rom_code = 3'd7;
      7'd47: rom_code = 3'd1;
      7'd48: rom_code = 3'd5;
      7'd49: rom_code = 3'd5;
      7'd50: rom_code = 3'd3;
      7'd51: rom_code = 3'd1;
      7'd52: rom_code = 3'd1;
      7'd53: rom_code = 3'd7;
      7'd54: rom_code = 3'd6;
      7'd55: rom_code = 3'd3;
      7'd56: rom_code = 3'd3;
      7'd57: rom_code = 3'd2;
      7'd58: rom_code = 3'd3;
      7'd59: rom_code = 3'd7;
      7'd60: rom_code = 3'd1;
      7'd61: rom_code = 3'd2;
      7'd62: rom_code = 3'd5;
      7'd63: rom_code = 3'd5;
      7'd64: rom_code = 3'd5;
      7'd66: rom_code = 3'd7;
      7'd70: rom_code = 3'd2;
      7'd71: rom_code = 3'd6;
      7'd72: rom_code = 3'd1;
      7'd73: rom_code = 3'd5;
      7'd74: rom_code = 3'd5;
      7'd75: rom_code = 3'd5;
      7'd78: rom_code = 3'd5;
      7'd79: rom_code = 3'd5;
      default: rom_code = 3'd0;
    endcase
  end
  neat_pot3_nrn u_nrn (
    .mac_clk(mac_clk), .reset(reset), .rom_en(rom_en), .mac_en(mac_en),
    .rom_code(rom_code), .d_sign(d_sign), .d_mag(d_mag), .acc(acc)
  );
endmodule

(* keep_hierarchy *)
module neat_l1_nrn_43 (
  input  wire               mac_clk,
  input  wire               reset,
  input  wire               rom_en,
  input  wire               mac_en,
  input  wire [6:0]         rom_addr,
  input  wire               d_sign,
  input  wire [7:0]         d_mag,
  output wire signed [15:0] acc
);
  reg [2:0] rom_code;
  always @* begin
    case (rom_addr)
      7'd 0: rom_code = 3'd5;
      7'd 1: rom_code = 3'd7;
      7'd 2: rom_code = 3'd5;
      7'd 3: rom_code = 3'd3;
      7'd 5: rom_code = 3'd1;
      7'd 6: rom_code = 3'd5;
      7'd 7: rom_code = 3'd2;
      7'd 8: rom_code = 3'd5;
      7'd 9: rom_code = 3'd5;
      7'd10: rom_code = 3'd2;
      7'd11: rom_code = 3'd2;
      7'd13: rom_code = 3'd3;
      7'd14: rom_code = 3'd2;
      7'd15: rom_code = 3'd3;
      7'd16: rom_code = 3'd2;
      7'd18: rom_code = 3'd2;
      7'd19: rom_code = 3'd7;
      7'd20: rom_code = 3'd5;
      7'd21: rom_code = 3'd6;
      7'd22: rom_code = 3'd6;
      7'd24: rom_code = 3'd7;
      7'd25: rom_code = 3'd5;
      7'd26: rom_code = 3'd7;
      7'd27: rom_code = 3'd7;
      7'd28: rom_code = 3'd6;
      7'd29: rom_code = 3'd6;
      7'd31: rom_code = 3'd7;
      7'd32: rom_code = 3'd3;
      7'd33: rom_code = 3'd1;
      7'd34: rom_code = 3'd2;
      7'd35: rom_code = 3'd2;
      7'd36: rom_code = 3'd7;
      7'd38: rom_code = 3'd7;
      7'd39: rom_code = 3'd5;
      7'd40: rom_code = 3'd1;
      7'd41: rom_code = 3'd1;
      7'd42: rom_code = 3'd7;
      7'd43: rom_code = 3'd2;
      7'd44: rom_code = 3'd2;
      7'd45: rom_code = 3'd5;
      7'd46: rom_code = 3'd6;
      7'd47: rom_code = 3'd1;
      7'd48: rom_code = 3'd2;
      7'd49: rom_code = 3'd1;
      7'd50: rom_code = 3'd5;
      7'd52: rom_code = 3'd6;
      7'd53: rom_code = 3'd3;
      7'd55: rom_code = 3'd7;
      7'd56: rom_code = 3'd6;
      7'd57: rom_code = 3'd5;
      7'd58: rom_code = 3'd6;
      7'd59: rom_code = 3'd2;
      7'd60: rom_code = 3'd1;
      7'd61: rom_code = 3'd5;
      7'd62: rom_code = 3'd2;
      7'd63: rom_code = 3'd3;
      7'd64: rom_code = 3'd1;
      7'd65: rom_code = 3'd1;
      7'd66: rom_code = 3'd1;
      7'd67: rom_code = 3'd1;
      7'd68: rom_code = 3'd5;
      7'd69: rom_code = 3'd6;
      7'd72: rom_code = 3'd1;
      7'd73: rom_code = 3'd1;
      7'd74: rom_code = 3'd6;
      7'd75: rom_code = 3'd5;
      7'd76: rom_code = 3'd2;
      default: rom_code = 3'd0;
    endcase
  end
  neat_pot3_nrn u_nrn (
    .mac_clk(mac_clk), .reset(reset), .rom_en(rom_en), .mac_en(mac_en),
    .rom_code(rom_code), .d_sign(d_sign), .d_mag(d_mag), .acc(acc)
  );
endmodule

(* keep_hierarchy *)
module neat_l1_nrn_44 (
  input  wire               mac_clk,
  input  wire               reset,
  input  wire               rom_en,
  input  wire               mac_en,
  input  wire [6:0]         rom_addr,
  input  wire               d_sign,
  input  wire [7:0]         d_mag,
  output wire signed [15:0] acc
);
  reg [2:0] rom_code;
  always @* begin
    case (rom_addr)
      7'd 0: rom_code = 3'd5;
      7'd 3: rom_code = 3'd3;
      7'd 4: rom_code = 3'd2;
      7'd 5: rom_code = 3'd3;
      7'd 6: rom_code = 3'd6;
      7'd 7: rom_code = 3'd2;
      7'd10: rom_code = 3'd2;
      7'd11: rom_code = 3'd5;
      7'd12: rom_code = 3'd6;
      7'd13: rom_code = 3'd2;
      7'd14: rom_code = 3'd7;
      7'd15: rom_code = 3'd1;
      7'd16: rom_code = 3'd2;
      7'd17: rom_code = 3'd2;
      7'd18: rom_code = 3'd5;
      7'd19: rom_code = 3'd1;
      7'd20: rom_code = 3'd7;
      7'd21: rom_code = 3'd6;
      7'd22: rom_code = 3'd1;
      7'd24: rom_code = 3'd6;
      7'd25: rom_code = 3'd5;
      7'd26: rom_code = 3'd7;
      7'd27: rom_code = 3'd7;
      7'd28: rom_code = 3'd5;
      7'd29: rom_code = 3'd6;
      7'd30: rom_code = 3'd6;
      7'd31: rom_code = 3'd6;
      7'd32: rom_code = 3'd1;
      7'd33: rom_code = 3'd2;
      7'd35: rom_code = 3'd2;
      7'd36: rom_code = 3'd7;
      7'd37: rom_code = 3'd5;
      7'd38: rom_code = 3'd6;
      7'd39: rom_code = 3'd5;
      7'd40: rom_code = 3'd3;
      7'd41: rom_code = 3'd1;
      7'd42: rom_code = 3'd5;
      7'd43: rom_code = 3'd7;
      7'd44: rom_code = 3'd5;
      7'd45: rom_code = 3'd7;
      7'd46: rom_code = 3'd3;
      7'd47: rom_code = 3'd5;
      7'd48: rom_code = 3'd1;
      7'd49: rom_code = 3'd5;
      7'd50: rom_code = 3'd6;
      7'd51: rom_code = 3'd1;
      7'd52: rom_code = 3'd6;
      7'd53: rom_code = 3'd3;
      7'd54: rom_code = 3'd2;
      7'd55: rom_code = 3'd7;
      7'd56: rom_code = 3'd6;
      7'd57: rom_code = 3'd3;
      7'd58: rom_code = 3'd3;
      7'd59: rom_code = 3'd2;
      7'd60: rom_code = 3'd5;
      7'd61: rom_code = 3'd6;
      7'd62: rom_code = 3'd2;
      7'd63: rom_code = 3'd1;
      7'd64: rom_code = 3'd2;
      7'd65: rom_code = 3'd1;
      7'd66: rom_code = 3'd1;
      7'd67: rom_code = 3'd6;
      7'd68: rom_code = 3'd6;
      7'd69: rom_code = 3'd5;
      7'd70: rom_code = 3'd5;
      7'd71: rom_code = 3'd5;
      7'd72: rom_code = 3'd5;
      7'd73: rom_code = 3'd6;
      7'd74: rom_code = 3'd5;
      7'd75: rom_code = 3'd5;
      7'd77: rom_code = 3'd2;
      7'd79: rom_code = 3'd2;
      default: rom_code = 3'd0;
    endcase
  end
  neat_pot3_nrn u_nrn (
    .mac_clk(mac_clk), .reset(reset), .rom_en(rom_en), .mac_en(mac_en),
    .rom_code(rom_code), .d_sign(d_sign), .d_mag(d_mag), .acc(acc)
  );
endmodule

(* keep_hierarchy *)
module neat_l1_nrn_45 (
  input  wire               mac_clk,
  input  wire               reset,
  input  wire               rom_en,
  input  wire               mac_en,
  input  wire [6:0]         rom_addr,
  input  wire               d_sign,
  input  wire [7:0]         d_mag,
  output wire signed [15:0] acc
);
  reg [2:0] rom_code;
  always @* begin
    case (rom_addr)
      7'd 0: rom_code = 3'd5;
      7'd 1: rom_code = 3'd1;
      7'd 2: rom_code = 3'd2;
      7'd 4: rom_code = 3'd2;
      7'd 5: rom_code = 3'd5;
      7'd 7: rom_code = 3'd2;
      7'd 8: rom_code = 3'd1;
      7'd 9: rom_code = 3'd5;
      7'd10: rom_code = 3'd5;
      7'd11: rom_code = 3'd7;
      7'd12: rom_code = 3'd1;
      7'd14: rom_code = 3'd1;
      7'd15: rom_code = 3'd1;
      7'd16: rom_code = 3'd6;
      7'd17: rom_code = 3'd2;
      7'd18: rom_code = 3'd1;
      7'd19: rom_code = 3'd2;
      7'd20: rom_code = 3'd7;
      7'd21: rom_code = 3'd2;
      7'd22: rom_code = 3'd3;
      7'd23: rom_code = 3'd5;
      7'd24: rom_code = 3'd1;
      7'd25: rom_code = 3'd6;
      7'd26: rom_code = 3'd6;
      7'd27: rom_code = 3'd7;
      7'd29: rom_code = 3'd7;
      7'd30: rom_code = 3'd7;
      7'd31: rom_code = 3'd6;
      7'd32: rom_code = 3'd1;
      7'd33: rom_code = 3'd1;
      7'd34: rom_code = 3'd1;
      7'd36: rom_code = 3'd2;
      7'd37: rom_code = 3'd5;
      7'd38: rom_code = 3'd2;
      7'd39: rom_code = 3'd6;
      7'd40: rom_code = 3'd2;
      7'd41: rom_code = 3'd2;
      7'd42: rom_code = 3'd2;
      7'd43: rom_code = 3'd7;
      7'd46: rom_code = 3'd2;
      7'd47: rom_code = 3'd7;
      7'd48: rom_code = 3'd1;
      7'd49: rom_code = 3'd6;
      7'd50: rom_code = 3'd6;
      7'd51: rom_code = 3'd6;
      7'd52: rom_code = 3'd5;
      7'd53: rom_code = 3'd2;
      7'd54: rom_code = 3'd7;
      7'd55: rom_code = 3'd5;
      7'd56: rom_code = 3'd1;
      7'd58: rom_code = 3'd2;
      7'd60: rom_code = 3'd5;
      7'd61: rom_code = 3'd2;
      7'd63: rom_code = 3'd5;
      7'd64: rom_code = 3'd1;
      7'd65: rom_code = 3'd5;
      7'd68: rom_code = 3'd2;
      7'd69: rom_code = 3'd1;
      7'd70: rom_code = 3'd1;
      7'd71: rom_code = 3'd2;
      7'd72: rom_code = 3'd1;
      7'd73: rom_code = 3'd2;
      7'd74: rom_code = 3'd1;
      7'd75: rom_code = 3'd1;
      7'd76: rom_code = 3'd2;
      7'd79: rom_code = 3'd2;
      default: rom_code = 3'd0;
    endcase
  end
  neat_pot3_nrn u_nrn (
    .mac_clk(mac_clk), .reset(reset), .rom_en(rom_en), .mac_en(mac_en),
    .rom_code(rom_code), .d_sign(d_sign), .d_mag(d_mag), .acc(acc)
  );
endmodule

(* keep_hierarchy *)
module neat_l1_nrn_46 (
  input  wire               mac_clk,
  input  wire               reset,
  input  wire               rom_en,
  input  wire               mac_en,
  input  wire [6:0]         rom_addr,
  input  wire               d_sign,
  input  wire [7:0]         d_mag,
  output wire signed [15:0] acc
);
  reg [2:0] rom_code;
  always @* begin
    case (rom_addr)
      7'd 0: rom_code = 3'd7;
      7'd 2: rom_code = 3'd6;
      7'd 3: rom_code = 3'd1;
      7'd 4: rom_code = 3'd3;
      7'd 6: rom_code = 3'd2;
      7'd 7: rom_code = 3'd6;
      7'd 9: rom_code = 3'd5;
      7'd10: rom_code = 3'd2;
      7'd13: rom_code = 3'd5;
      7'd14: rom_code = 3'd5;
      7'd15: rom_code = 3'd7;
      7'd16: rom_code = 3'd5;
      7'd17: rom_code = 3'd6;
      7'd18: rom_code = 3'd7;
      7'd19: rom_code = 3'd1;
      7'd20: rom_code = 3'd6;
      7'd22: rom_code = 3'd7;
      7'd23: rom_code = 3'd2;
      7'd25: rom_code = 3'd7;
      7'd26: rom_code = 3'd1;
      7'd27: rom_code = 3'd5;
      7'd28: rom_code = 3'd6;
      7'd30: rom_code = 3'd2;
      7'd32: rom_code = 3'd2;
      7'd33: rom_code = 3'd3;
      7'd34: rom_code = 3'd2;
      7'd35: rom_code = 3'd7;
      7'd37: rom_code = 3'd7;
      7'd38: rom_code = 3'd5;
      7'd39: rom_code = 3'd1;
      7'd40: rom_code = 3'd1;
      7'd41: rom_code = 3'd3;
      7'd42: rom_code = 3'd2;
      7'd43: rom_code = 3'd3;
      7'd44: rom_code = 3'd2;
      7'd45: rom_code = 3'd7;
      7'd46: rom_code = 3'd2;
      7'd48: rom_code = 3'd5;
      7'd50: rom_code = 3'd6;
      7'd51: rom_code = 3'd6;
      7'd52: rom_code = 3'd2;
      7'd53: rom_code = 3'd5;
      7'd54: rom_code = 3'd7;
      7'd56: rom_code = 3'd3;
      7'd58: rom_code = 3'd3;
      7'd59: rom_code = 3'd1;
      7'd60: rom_code = 3'd2;
      7'd61: rom_code = 3'd5;
      7'd62: rom_code = 3'd3;
      7'd63: rom_code = 3'd6;
      7'd64: rom_code = 3'd1;
      7'd65: rom_code = 3'd7;
      7'd66: rom_code = 3'd1;
      7'd67: rom_code = 3'd5;
      7'd69: rom_code = 3'd6;
      7'd72: rom_code = 3'd1;
      7'd73: rom_code = 3'd5;
      7'd74: rom_code = 3'd5;
      7'd75: rom_code = 3'd1;
      7'd76: rom_code = 3'd2;
      7'd77: rom_code = 3'd6;
      7'd78: rom_code = 3'd3;
      7'd79: rom_code = 3'd5;
      default: rom_code = 3'd0;
    endcase
  end
  neat_pot3_nrn u_nrn (
    .mac_clk(mac_clk), .reset(reset), .rom_en(rom_en), .mac_en(mac_en),
    .rom_code(rom_code), .d_sign(d_sign), .d_mag(d_mag), .acc(acc)
  );
endmodule

(* keep_hierarchy *)
module neat_l1_nrn_47 (
  input  wire               mac_clk,
  input  wire               reset,
  input  wire               rom_en,
  input  wire               mac_en,
  input  wire [6:0]         rom_addr,
  input  wire               d_sign,
  input  wire [7:0]         d_mag,
  output wire signed [15:0] acc
);
  reg [2:0] rom_code;
  always @* begin
    case (rom_addr)
      7'd 0: rom_code = 3'd7;
      7'd 1: rom_code = 3'd2;
      7'd 3: rom_code = 3'd3;
      7'd 4: rom_code = 3'd1;
      7'd 5: rom_code = 3'd6;
      7'd 6: rom_code = 3'd6;
      7'd 7: rom_code = 3'd3;
      7'd 8: rom_code = 3'd5;
      7'd 9: rom_code = 3'd2;
      7'd10: rom_code = 3'd1;
      7'd11: rom_code = 3'd7;
      7'd13: rom_code = 3'd1;
      7'd14: rom_code = 3'd7;
      7'd15: rom_code = 3'd3;
      7'd16: rom_code = 3'd2;
      7'd17: rom_code = 3'd1;
      7'd18: rom_code = 3'd7;
      7'd19: rom_code = 3'd5;
      7'd20: rom_code = 3'd6;
      7'd21: rom_code = 3'd6;
      7'd22: rom_code = 3'd3;
      7'd23: rom_code = 3'd6;
      7'd24: rom_code = 3'd7;
      7'd25: rom_code = 3'd7;
      7'd26: rom_code = 3'd6;
      7'd27: rom_code = 3'd2;
      7'd28: rom_code = 3'd1;
      7'd29: rom_code = 3'd5;
      7'd30: rom_code = 3'd5;
      7'd31: rom_code = 3'd7;
      7'd32: rom_code = 3'd7;
      7'd33: rom_code = 3'd5;
      7'd38: rom_code = 3'd6;
      7'd39: rom_code = 3'd7;
      7'd40: rom_code = 3'd1;
      7'd41: rom_code = 3'd2;
      7'd42: rom_code = 3'd1;
      7'd43: rom_code = 3'd7;
      7'd44: rom_code = 3'd1;
      7'd45: rom_code = 3'd6;
      7'd46: rom_code = 3'd5;
      7'd48: rom_code = 3'd3;
      7'd49: rom_code = 3'd7;
      7'd50: rom_code = 3'd7;
      7'd51: rom_code = 3'd2;
      7'd53: rom_code = 3'd1;
      7'd54: rom_code = 3'd1;
      7'd55: rom_code = 3'd7;
      7'd56: rom_code = 3'd7;
      7'd57: rom_code = 3'd6;
      7'd58: rom_code = 3'd1;
      7'd60: rom_code = 3'd6;
      7'd61: rom_code = 3'd5;
      7'd62: rom_code = 3'd5;
      7'd63: rom_code = 3'd6;
      7'd64: rom_code = 3'd1;
      7'd65: rom_code = 3'd5;
      7'd66: rom_code = 3'd5;
      7'd69: rom_code = 3'd6;
      7'd70: rom_code = 3'd1;
      7'd71: rom_code = 3'd5;
      7'd72: rom_code = 3'd2;
      7'd73: rom_code = 3'd1;
      7'd74: rom_code = 3'd2;
      7'd75: rom_code = 3'd6;
      7'd77: rom_code = 3'd6;
      7'd78: rom_code = 3'd5;
      7'd79: rom_code = 3'd2;
      default: rom_code = 3'd0;
    endcase
  end
  neat_pot3_nrn u_nrn (
    .mac_clk(mac_clk), .reset(reset), .rom_en(rom_en), .mac_en(mac_en),
    .rom_code(rom_code), .d_sign(d_sign), .d_mag(d_mag), .acc(acc)
  );
endmodule

(* keep_hierarchy *)
module neat_l1_nrn_48 (
  input  wire               mac_clk,
  input  wire               reset,
  input  wire               rom_en,
  input  wire               mac_en,
  input  wire [6:0]         rom_addr,
  input  wire               d_sign,
  input  wire [7:0]         d_mag,
  output wire signed [15:0] acc
);
  reg [2:0] rom_code;
  always @* begin
    case (rom_addr)
      7'd 0: rom_code = 3'd1;
      7'd 2: rom_code = 3'd2;
      7'd 3: rom_code = 3'd3;
      7'd 4: rom_code = 3'd7;
      7'd 5: rom_code = 3'd3;
      7'd 7: rom_code = 3'd2;
      7'd 8: rom_code = 3'd1;
      7'd10: rom_code = 3'd1;
      7'd11: rom_code = 3'd6;
      7'd12: rom_code = 3'd5;
      7'd13: rom_code = 3'd3;
      7'd14: rom_code = 3'd6;
      7'd15: rom_code = 3'd1;
      7'd16: rom_code = 3'd6;
      7'd17: rom_code = 3'd1;
      7'd18: rom_code = 3'd7;
      7'd20: rom_code = 3'd5;
      7'd22: rom_code = 3'd1;
      7'd23: rom_code = 3'd1;
      7'd24: rom_code = 3'd5;
      7'd27: rom_code = 3'd6;
      7'd28: rom_code = 3'd7;
      7'd30: rom_code = 3'd5;
      7'd32: rom_code = 3'd5;
      7'd33: rom_code = 3'd3;
      7'd34: rom_code = 3'd6;
      7'd35: rom_code = 3'd3;
      7'd36: rom_code = 3'd7;
      7'd37: rom_code = 3'd6;
      7'd38: rom_code = 3'd5;
      7'd39: rom_code = 3'd1;
      7'd40: rom_code = 3'd3;
      7'd41: rom_code = 3'd2;
      7'd42: rom_code = 3'd6;
      7'd43: rom_code = 3'd6;
      7'd44: rom_code = 3'd1;
      7'd45: rom_code = 3'd7;
      7'd46: rom_code = 3'd1;
      7'd47: rom_code = 3'd1;
      7'd48: rom_code = 3'd2;
      7'd49: rom_code = 3'd5;
      7'd50: rom_code = 3'd6;
      7'd51: rom_code = 3'd1;
      7'd53: rom_code = 3'd3;
      7'd54: rom_code = 3'd3;
      7'd55: rom_code = 3'd5;
      7'd56: rom_code = 3'd3;
      7'd57: rom_code = 3'd2;
      7'd58: rom_code = 3'd3;
      7'd59: rom_code = 3'd1;
      7'd60: rom_code = 3'd2;
      7'd61: rom_code = 3'd2;
      7'd62: rom_code = 3'd2;
      7'd63: rom_code = 3'd7;
      7'd64: rom_code = 3'd2;
      7'd65: rom_code = 3'd5;
      7'd67: rom_code = 3'd5;
      7'd68: rom_code = 3'd2;
      7'd69: rom_code = 3'd6;
      7'd71: rom_code = 3'd5;
      7'd73: rom_code = 3'd1;
      7'd74: rom_code = 3'd5;
      7'd75: rom_code = 3'd6;
      7'd76: rom_code = 3'd3;
      7'd77: rom_code = 3'd2;
      7'd78: rom_code = 3'd2;
      default: rom_code = 3'd0;
    endcase
  end
  neat_pot3_nrn u_nrn (
    .mac_clk(mac_clk), .reset(reset), .rom_en(rom_en), .mac_en(mac_en),
    .rom_code(rom_code), .d_sign(d_sign), .d_mag(d_mag), .acc(acc)
  );
endmodule

(* keep_hierarchy *)
module neat_l1_nrn_49 (
  input  wire               mac_clk,
  input  wire               reset,
  input  wire               rom_en,
  input  wire               mac_en,
  input  wire [6:0]         rom_addr,
  input  wire               d_sign,
  input  wire [7:0]         d_mag,
  output wire signed [15:0] acc
);
  reg [2:0] rom_code;
  always @* begin
    case (rom_addr)
      7'd 0: rom_code = 3'd5;
      7'd 3: rom_code = 3'd3;
      7'd 4: rom_code = 3'd6;
      7'd 5: rom_code = 3'd2;
      7'd 6: rom_code = 3'd6;
      7'd 7: rom_code = 3'd5;
      7'd 8: rom_code = 3'd7;
      7'd13: rom_code = 3'd1;
      7'd14: rom_code = 3'd6;
      7'd16: rom_code = 3'd2;
      7'd17: rom_code = 3'd3;
      7'd20: rom_code = 3'd6;
      7'd21: rom_code = 3'd6;
      7'd23: rom_code = 3'd6;
      7'd24: rom_code = 3'd1;
      7'd25: rom_code = 3'd6;
      7'd26: rom_code = 3'd6;
      7'd27: rom_code = 3'd7;
      7'd28: rom_code = 3'd7;
      7'd29: rom_code = 3'd7;
      7'd31: rom_code = 3'd3;
      7'd32: rom_code = 3'd3;
      7'd33: rom_code = 3'd1;
      7'd34: rom_code = 3'd5;
      7'd35: rom_code = 3'd5;
      7'd36: rom_code = 3'd6;
      7'd38: rom_code = 3'd7;
      7'd39: rom_code = 3'd6;
      7'd40: rom_code = 3'd2;
      7'd41: rom_code = 3'd3;
      7'd42: rom_code = 3'd1;
      7'd45: rom_code = 3'd2;
      7'd46: rom_code = 3'd3;
      7'd47: rom_code = 3'd6;
      7'd48: rom_code = 3'd1;
      7'd49: rom_code = 3'd5;
      7'd50: rom_code = 3'd6;
      7'd51: rom_code = 3'd6;
      7'd52: rom_code = 3'd6;
      7'd53: rom_code = 3'd6;
      7'd54: rom_code = 3'd1;
      7'd55: rom_code = 3'd2;
      7'd56: rom_code = 3'd5;
      7'd57: rom_code = 3'd6;
      7'd58: rom_code = 3'd6;
      7'd59: rom_code = 3'd2;
      7'd61: rom_code = 3'd5;
      7'd62: rom_code = 3'd6;
      7'd63: rom_code = 3'd5;
      7'd64: rom_code = 3'd2;
      7'd66: rom_code = 3'd1;
      7'd67: rom_code = 3'd1;
      7'd68: rom_code = 3'd2;
      7'd69: rom_code = 3'd2;
      7'd72: rom_code = 3'd5;
      7'd73: rom_code = 3'd6;
      7'd74: rom_code = 3'd1;
      7'd76: rom_code = 3'd1;
      7'd77: rom_code = 3'd2;
      default: rom_code = 3'd0;
    endcase
  end
  neat_pot3_nrn u_nrn (
    .mac_clk(mac_clk), .reset(reset), .rom_en(rom_en), .mac_en(mac_en),
    .rom_code(rom_code), .d_sign(d_sign), .d_mag(d_mag), .acc(acc)
  );
endmodule

(* keep_hierarchy *)
module neat_l1_nrn_50 (
  input  wire               mac_clk,
  input  wire               reset,
  input  wire               rom_en,
  input  wire               mac_en,
  input  wire [6:0]         rom_addr,
  input  wire               d_sign,
  input  wire [7:0]         d_mag,
  output wire signed [15:0] acc
);
  reg [2:0] rom_code;
  always @* begin
    case (rom_addr)
      7'd 2: rom_code = 3'd1;
      7'd 3: rom_code = 3'd5;
      7'd 4: rom_code = 3'd7;
      7'd 5: rom_code = 3'd2;
      7'd 6: rom_code = 3'd6;
      7'd 7: rom_code = 3'd1;
      7'd13: rom_code = 3'd2;
      7'd15: rom_code = 3'd5;
      7'd16: rom_code = 3'd1;
      7'd17: rom_code = 3'd2;
      7'd18: rom_code = 3'd1;
      7'd19: rom_code = 3'd6;
      7'd20: rom_code = 3'd6;
      7'd21: rom_code = 3'd1;
      7'd22: rom_code = 3'd5;
      7'd24: rom_code = 3'd1;
      7'd25: rom_code = 3'd2;
      7'd26: rom_code = 3'd5;
      7'd27: rom_code = 3'd1;
      7'd28: rom_code = 3'd2;
      7'd29: rom_code = 3'd7;
      7'd30: rom_code = 3'd6;
      7'd31: rom_code = 3'd6;
      7'd32: rom_code = 3'd3;
      7'd34: rom_code = 3'd6;
      7'd35: rom_code = 3'd1;
      7'd36: rom_code = 3'd2;
      7'd37: rom_code = 3'd3;
      7'd38: rom_code = 3'd3;
      7'd39: rom_code = 3'd5;
      7'd41: rom_code = 3'd5;
      7'd43: rom_code = 3'd6;
      7'd44: rom_code = 3'd2;
      7'd46: rom_code = 3'd2;
      7'd47: rom_code = 3'd6;
      7'd48: rom_code = 3'd1;
      7'd49: rom_code = 3'd5;
      7'd50: rom_code = 3'd6;
      7'd51: rom_code = 3'd5;
      7'd53: rom_code = 3'd6;
      7'd54: rom_code = 3'd5;
      7'd55: rom_code = 3'd6;
      7'd56: rom_code = 3'd1;
      7'd57: rom_code = 3'd2;
      7'd58: rom_code = 3'd6;
      7'd59: rom_code = 3'd2;
      7'd60: rom_code = 3'd3;
      7'd61: rom_code = 3'd6;
      7'd62: rom_code = 3'd5;
      7'd64: rom_code = 3'd5;
      7'd65: rom_code = 3'd5;
      7'd66: rom_code = 3'd5;
      7'd67: rom_code = 3'd7;
      7'd68: rom_code = 3'd2;
      7'd71: rom_code = 3'd6;
      7'd72: rom_code = 3'd7;
      7'd74: rom_code = 3'd1;
      7'd76: rom_code = 3'd5;
      7'd77: rom_code = 3'd2;
      default: rom_code = 3'd0;
    endcase
  end
  neat_pot3_nrn u_nrn (
    .mac_clk(mac_clk), .reset(reset), .rom_en(rom_en), .mac_en(mac_en),
    .rom_code(rom_code), .d_sign(d_sign), .d_mag(d_mag), .acc(acc)
  );
endmodule

(* keep_hierarchy *)
module neat_l1_nrn_51 (
  input  wire               mac_clk,
  input  wire               reset,
  input  wire               rom_en,
  input  wire               mac_en,
  input  wire [6:0]         rom_addr,
  input  wire               d_sign,
  input  wire [7:0]         d_mag,
  output wire signed [15:0] acc
);
  reg [2:0] rom_code;
  always @* begin
    case (rom_addr)
      7'd 0: rom_code = 3'd6;
      7'd 1: rom_code = 3'd5;
      7'd 2: rom_code = 3'd2;
      7'd 3: rom_code = 3'd1;
      7'd 5: rom_code = 3'd3;
      7'd 6: rom_code = 3'd6;
      7'd 7: rom_code = 3'd5;
      7'd 8: rom_code = 3'd7;
      7'd10: rom_code = 3'd3;
      7'd12: rom_code = 3'd5;
      7'd13: rom_code = 3'd2;
      7'd14: rom_code = 3'd7;
      7'd15: rom_code = 3'd3;
      7'd16: rom_code = 3'd3;
      7'd17: rom_code = 3'd1;
      7'd18: rom_code = 3'd1;
      7'd19: rom_code = 3'd7;
      7'd20: rom_code = 3'd5;
      7'd22: rom_code = 3'd3;
      7'd23: rom_code = 3'd1;
      7'd24: rom_code = 3'd5;
      7'd25: rom_code = 3'd1;
      7'd26: rom_code = 3'd6;
      7'd28: rom_code = 3'd7;
      7'd30: rom_code = 3'd3;
      7'd32: rom_code = 3'd6;
      7'd33: rom_code = 3'd6;
      7'd35: rom_code = 3'd2;
      7'd36: rom_code = 3'd1;
      7'd38: rom_code = 3'd2;
      7'd39: rom_code = 3'd5;
      7'd40: rom_code = 3'd2;
      7'd41: rom_code = 3'd1;
      7'd43: rom_code = 3'd6;
      7'd44: rom_code = 3'd6;
      7'd45: rom_code = 3'd7;
      7'd46: rom_code = 3'd6;
      7'd47: rom_code = 3'd7;
      7'd48: rom_code = 3'd2;
      7'd49: rom_code = 3'd6;
      7'd50: rom_code = 3'd7;
      7'd51: rom_code = 3'd5;
      7'd52: rom_code = 3'd7;
      7'd53: rom_code = 3'd1;
      7'd54: rom_code = 3'd2;
      7'd55: rom_code = 3'd7;
      7'd56: rom_code = 3'd7;
      7'd57: rom_code = 3'd7;
      7'd58: rom_code = 3'd7;
      7'd59: rom_code = 3'd1;
      7'd61: rom_code = 3'd5;
      7'd62: rom_code = 3'd5;
      7'd63: rom_code = 3'd5;
      7'd64: rom_code = 3'd2;
      7'd65: rom_code = 3'd1;
      7'd66: rom_code = 3'd2;
      7'd67: rom_code = 3'd6;
      7'd68: rom_code = 3'd1;
      7'd69: rom_code = 3'd5;
      7'd72: rom_code = 3'd6;
      7'd73: rom_code = 3'd2;
      7'd74: rom_code = 3'd2;
      7'd75: rom_code = 3'd5;
      7'd76: rom_code = 3'd1;
      7'd78: rom_code = 3'd6;
      default: rom_code = 3'd0;
    endcase
  end
  neat_pot3_nrn u_nrn (
    .mac_clk(mac_clk), .reset(reset), .rom_en(rom_en), .mac_en(mac_en),
    .rom_code(rom_code), .d_sign(d_sign), .d_mag(d_mag), .acc(acc)
  );
endmodule

(* keep_hierarchy *)
module neat_l1_nrn_52 (
  input  wire               mac_clk,
  input  wire               reset,
  input  wire               rom_en,
  input  wire               mac_en,
  input  wire [6:0]         rom_addr,
  input  wire               d_sign,
  input  wire [7:0]         d_mag,
  output wire signed [15:0] acc
);
  reg [2:0] rom_code;
  always @* begin
    case (rom_addr)
      7'd 0: rom_code = 3'd3;
      7'd 1: rom_code = 3'd2;
      7'd 2: rom_code = 3'd3;
      7'd 3: rom_code = 3'd7;
      7'd 4: rom_code = 3'd3;
      7'd 5: rom_code = 3'd6;
      7'd 6: rom_code = 3'd3;
      7'd 8: rom_code = 3'd5;
      7'd 9: rom_code = 3'd2;
      7'd10: rom_code = 3'd7;
      7'd11: rom_code = 3'd3;
      7'd12: rom_code = 3'd2;
      7'd13: rom_code = 3'd6;
      7'd14: rom_code = 3'd5;
      7'd15: rom_code = 3'd5;
      7'd17: rom_code = 3'd6;
      7'd18: rom_code = 3'd3;
      7'd19: rom_code = 3'd2;
      7'd20: rom_code = 3'd3;
      7'd21: rom_code = 3'd3;
      7'd22: rom_code = 3'd2;
      7'd23: rom_code = 3'd1;
      7'd24: rom_code = 3'd2;
      7'd25: rom_code = 3'd2;
      7'd26: rom_code = 3'd3;
      7'd27: rom_code = 3'd2;
      7'd28: rom_code = 3'd6;
      7'd29: rom_code = 3'd3;
      7'd30: rom_code = 3'd7;
      7'd31: rom_code = 3'd1;
      7'd33: rom_code = 3'd7;
      7'd35: rom_code = 3'd7;
      7'd37: rom_code = 3'd2;
      7'd38: rom_code = 3'd2;
      7'd39: rom_code = 3'd2;
      7'd40: rom_code = 3'd7;
      7'd42: rom_code = 3'd2;
      7'd43: rom_code = 3'd1;
      7'd44: rom_code = 3'd1;
      7'd45: rom_code = 3'd6;
      7'd46: rom_code = 3'd6;
      7'd47: rom_code = 3'd6;
      7'd48: rom_code = 3'd6;
      7'd49: rom_code = 3'd5;
      7'd50: rom_code = 3'd1;
      7'd51: rom_code = 3'd2;
      7'd52: rom_code = 3'd1;
      7'd54: rom_code = 3'd5;
      7'd55: rom_code = 3'd7;
      7'd57: rom_code = 3'd7;
      7'd58: rom_code = 3'd5;
      7'd59: rom_code = 3'd6;
      7'd61: rom_code = 3'd1;
      7'd62: rom_code = 3'd5;
      7'd63: rom_code = 3'd2;
      7'd64: rom_code = 3'd3;
      7'd66: rom_code = 3'd1;
      7'd67: rom_code = 3'd5;
      7'd68: rom_code = 3'd5;
      7'd70: rom_code = 3'd3;
      7'd71: rom_code = 3'd3;
      7'd73: rom_code = 3'd3;
      7'd74: rom_code = 3'd5;
      7'd75: rom_code = 3'd6;
      7'd76: rom_code = 3'd5;
      7'd77: rom_code = 3'd6;
      7'd78: rom_code = 3'd6;
      7'd79: rom_code = 3'd5;
      default: rom_code = 3'd0;
    endcase
  end
  neat_pot3_nrn u_nrn (
    .mac_clk(mac_clk), .reset(reset), .rom_en(rom_en), .mac_en(mac_en),
    .rom_code(rom_code), .d_sign(d_sign), .d_mag(d_mag), .acc(acc)
  );
endmodule

(* keep_hierarchy *)
module neat_l1_nrn_53 (
  input  wire               mac_clk,
  input  wire               reset,
  input  wire               rom_en,
  input  wire               mac_en,
  input  wire [6:0]         rom_addr,
  input  wire               d_sign,
  input  wire [7:0]         d_mag,
  output wire signed [15:0] acc
);
  reg [2:0] rom_code;
  always @* begin
    case (rom_addr)
      7'd 0: rom_code = 3'd2;
      7'd 2: rom_code = 3'd1;
      7'd 3: rom_code = 3'd3;
      7'd 4: rom_code = 3'd7;
      7'd 8: rom_code = 3'd2;
      7'd11: rom_code = 3'd7;
      7'd12: rom_code = 3'd5;
      7'd13: rom_code = 3'd5;
      7'd14: rom_code = 3'd3;
      7'd15: rom_code = 3'd6;
      7'd16: rom_code = 3'd1;
      7'd17: rom_code = 3'd6;
      7'd19: rom_code = 3'd3;
      7'd20: rom_code = 3'd5;
      7'd21: rom_code = 3'd2;
      7'd22: rom_code = 3'd1;
      7'd23: rom_code = 3'd3;
      7'd25: rom_code = 3'd3;
      7'd26: rom_code = 3'd3;
      7'd27: rom_code = 3'd1;
      7'd29: rom_code = 3'd7;
      7'd30: rom_code = 3'd5;
      7'd31: rom_code = 3'd6;
      7'd32: rom_code = 3'd1;
      7'd33: rom_code = 3'd7;
      7'd34: rom_code = 3'd3;
      7'd35: rom_code = 3'd6;
      7'd36: rom_code = 3'd1;
      7'd37: rom_code = 3'd2;
      7'd38: rom_code = 3'd1;
      7'd40: rom_code = 3'd1;
      7'd41: rom_code = 3'd6;
      7'd42: rom_code = 3'd2;
      7'd43: rom_code = 3'd7;
      7'd44: rom_code = 3'd2;
      7'd45: rom_code = 3'd7;
      7'd48: rom_code = 3'd1;
      7'd49: rom_code = 3'd7;
      7'd50: rom_code = 3'd3;
      7'd51: rom_code = 3'd3;
      7'd52: rom_code = 3'd5;
      7'd53: rom_code = 3'd3;
      7'd56: rom_code = 3'd3;
      7'd57: rom_code = 3'd2;
      7'd58: rom_code = 3'd3;
      7'd59: rom_code = 3'd1;
      7'd60: rom_code = 3'd1;
      7'd62: rom_code = 3'd3;
      7'd63: rom_code = 3'd3;
      7'd64: rom_code = 3'd5;
      7'd65: rom_code = 3'd5;
      7'd66: rom_code = 3'd1;
      7'd67: rom_code = 3'd6;
      7'd68: rom_code = 3'd5;
      7'd69: rom_code = 3'd7;
      7'd70: rom_code = 3'd1;
      7'd71: rom_code = 3'd1;
      7'd72: rom_code = 3'd5;
      7'd74: rom_code = 3'd6;
      7'd76: rom_code = 3'd2;
      7'd77: rom_code = 3'd2;
      7'd78: rom_code = 3'd2;
      default: rom_code = 3'd0;
    endcase
  end
  neat_pot3_nrn u_nrn (
    .mac_clk(mac_clk), .reset(reset), .rom_en(rom_en), .mac_en(mac_en),
    .rom_code(rom_code), .d_sign(d_sign), .d_mag(d_mag), .acc(acc)
  );
endmodule

(* keep_hierarchy *)
module neat_l1_nrn_54 (
  input  wire               mac_clk,
  input  wire               reset,
  input  wire               rom_en,
  input  wire               mac_en,
  input  wire [6:0]         rom_addr,
  input  wire               d_sign,
  input  wire [7:0]         d_mag,
  output wire signed [15:0] acc
);
  reg [2:0] rom_code;
  always @* begin
    case (rom_addr)
      7'd 0: rom_code = 3'd6;
      7'd 1: rom_code = 3'd1;
      7'd 3: rom_code = 3'd2;
      7'd 4: rom_code = 3'd5;
      7'd 5: rom_code = 3'd5;
      7'd 6: rom_code = 3'd6;
      7'd 7: rom_code = 3'd6;
      7'd 8: rom_code = 3'd6;
      7'd 9: rom_code = 3'd6;
      7'd10: rom_code = 3'd2;
      7'd11: rom_code = 3'd2;
      7'd12: rom_code = 3'd5;
      7'd13: rom_code = 3'd5;
      7'd14: rom_code = 3'd7;
      7'd15: rom_code = 3'd2;
      7'd16: rom_code = 3'd6;
      7'd17: rom_code = 3'd5;
      7'd18: rom_code = 3'd5;
      7'd19: rom_code = 3'd5;
      7'd20: rom_code = 3'd1;
      7'd21: rom_code = 3'd1;
      7'd22: rom_code = 3'd1;
      7'd23: rom_code = 3'd6;
      7'd25: rom_code = 3'd6;
      7'd26: rom_code = 3'd2;
      7'd27: rom_code = 3'd6;
      7'd28: rom_code = 3'd6;
      7'd29: rom_code = 3'd6;
      7'd30: rom_code = 3'd2;
      7'd31: rom_code = 3'd3;
      7'd32: rom_code = 3'd1;
      7'd33: rom_code = 3'd1;
      7'd35: rom_code = 3'd2;
      7'd36: rom_code = 3'd5;
      7'd37: rom_code = 3'd6;
      7'd38: rom_code = 3'd2;
      7'd39: rom_code = 3'd6;
      7'd40: rom_code = 3'd3;
      7'd41: rom_code = 3'd2;
      7'd43: rom_code = 3'd2;
      7'd44: rom_code = 3'd3;
      7'd46: rom_code = 3'd3;
      7'd47: rom_code = 3'd5;
      7'd48: rom_code = 3'd2;
      7'd49: rom_code = 3'd1;
      7'd51: rom_code = 3'd1;
      7'd52: rom_code = 3'd1;
      7'd53: rom_code = 3'd6;
      7'd55: rom_code = 3'd3;
      7'd56: rom_code = 3'd2;
      7'd57: rom_code = 3'd5;
      7'd58: rom_code = 3'd1;
      7'd59: rom_code = 3'd3;
      7'd60: rom_code = 3'd2;
      7'd61: rom_code = 3'd5;
      7'd62: rom_code = 3'd1;
      7'd64: rom_code = 3'd1;
      7'd66: rom_code = 3'd1;
      7'd67: rom_code = 3'd1;
      7'd68: rom_code = 3'd2;
      7'd69: rom_code = 3'd2;
      7'd70: rom_code = 3'd6;
      7'd71: rom_code = 3'd5;
      7'd73: rom_code = 3'd5;
      7'd75: rom_code = 3'd5;
      7'd77: rom_code = 3'd2;
      7'd78: rom_code = 3'd1;
      7'd79: rom_code = 3'd1;
      default: rom_code = 3'd0;
    endcase
  end
  neat_pot3_nrn u_nrn (
    .mac_clk(mac_clk), .reset(reset), .rom_en(rom_en), .mac_en(mac_en),
    .rom_code(rom_code), .d_sign(d_sign), .d_mag(d_mag), .acc(acc)
  );
endmodule

(* keep_hierarchy *)
module neat_l1_nrn_55 (
  input  wire               mac_clk,
  input  wire               reset,
  input  wire               rom_en,
  input  wire               mac_en,
  input  wire [6:0]         rom_addr,
  input  wire               d_sign,
  input  wire [7:0]         d_mag,
  output wire signed [15:0] acc
);
  reg [2:0] rom_code;
  always @* begin
    case (rom_addr)
      7'd 0: rom_code = 3'd7;
      7'd 1: rom_code = 3'd2;
      7'd 3: rom_code = 3'd1;
      7'd 4: rom_code = 3'd6;
      7'd 5: rom_code = 3'd2;
      7'd 6: rom_code = 3'd6;
      7'd 7: rom_code = 3'd6;
      7'd 8: rom_code = 3'd7;
      7'd 9: rom_code = 3'd1;
      7'd10: rom_code = 3'd5;
      7'd13: rom_code = 3'd6;
      7'd14: rom_code = 3'd5;
      7'd15: rom_code = 3'd1;
      7'd16: rom_code = 3'd5;
      7'd17: rom_code = 3'd2;
      7'd19: rom_code = 3'd6;
      7'd20: rom_code = 3'd6;
      7'd21: rom_code = 3'd5;
      7'd23: rom_code = 3'd3;
      7'd24: rom_code = 3'd5;
      7'd25: rom_code = 3'd1;
      7'd26: rom_code = 3'd1;
      7'd27: rom_code = 3'd5;
      7'd28: rom_code = 3'd7;
      7'd29: rom_code = 3'd6;
      7'd30: rom_code = 3'd2;
      7'd31: rom_code = 3'd3;
      7'd32: rom_code = 3'd2;
      7'd33: rom_code = 3'd5;
      7'd36: rom_code = 3'd1;
      7'd37: rom_code = 3'd7;
      7'd38: rom_code = 3'd2;
      7'd39: rom_code = 3'd5;
      7'd42: rom_code = 3'd7;
      7'd43: rom_code = 3'd1;
      7'd44: rom_code = 3'd3;
      7'd45: rom_code = 3'd5;
      7'd46: rom_code = 3'd6;
      7'd47: rom_code = 3'd5;
      7'd48: rom_code = 3'd2;
      7'd49: rom_code = 3'd6;
      7'd50: rom_code = 3'd5;
      7'd51: rom_code = 3'd6;
      7'd52: rom_code = 3'd5;
      7'd53: rom_code = 3'd1;
      7'd55: rom_code = 3'd1;
      7'd56: rom_code = 3'd1;
      7'd57: rom_code = 3'd6;
      7'd58: rom_code = 3'd7;
      7'd59: rom_code = 3'd1;
      7'd60: rom_code = 3'd5;
      7'd61: rom_code = 3'd6;
      7'd62: rom_code = 3'd6;
      7'd64: rom_code = 3'd6;
      7'd65: rom_code = 3'd5;
      7'd67: rom_code = 3'd3;
      7'd68: rom_code = 3'd1;
      7'd69: rom_code = 3'd2;
      7'd70: rom_code = 3'd6;
      7'd73: rom_code = 3'd3;
      7'd74: rom_code = 3'd5;
      7'd75: rom_code = 3'd5;
      7'd76: rom_code = 3'd7;
      7'd78: rom_code = 3'd6;
      7'd79: rom_code = 3'd1;
      default: rom_code = 3'd0;
    endcase
  end
  neat_pot3_nrn u_nrn (
    .mac_clk(mac_clk), .reset(reset), .rom_en(rom_en), .mac_en(mac_en),
    .rom_code(rom_code), .d_sign(d_sign), .d_mag(d_mag), .acc(acc)
  );
endmodule

(* keep_hierarchy *)
module neat_l1_nrn_56 (
  input  wire               mac_clk,
  input  wire               reset,
  input  wire               rom_en,
  input  wire               mac_en,
  input  wire [6:0]         rom_addr,
  input  wire               d_sign,
  input  wire [7:0]         d_mag,
  output wire signed [15:0] acc
);
  reg [2:0] rom_code;
  always @* begin
    case (rom_addr)
      7'd 0: rom_code = 3'd3;
      7'd 1: rom_code = 3'd2;
      7'd 2: rom_code = 3'd5;
      7'd 3: rom_code = 3'd5;
      7'd 4: rom_code = 3'd5;
      7'd 5: rom_code = 3'd6;
      7'd 6: rom_code = 3'd5;
      7'd 7: rom_code = 3'd2;
      7'd 8: rom_code = 3'd2;
      7'd 9: rom_code = 3'd6;
      7'd10: rom_code = 3'd3;
      7'd11: rom_code = 3'd7;
      7'd12: rom_code = 3'd7;
      7'd13: rom_code = 3'd5;
      7'd14: rom_code = 3'd7;
      7'd15: rom_code = 3'd2;
      7'd16: rom_code = 3'd6;
      7'd17: rom_code = 3'd5;
      7'd18: rom_code = 3'd1;
      7'd19: rom_code = 3'd2;
      7'd20: rom_code = 3'd3;
      7'd21: rom_code = 3'd1;
      7'd22: rom_code = 3'd2;
      7'd23: rom_code = 3'd7;
      7'd24: rom_code = 3'd6;
      7'd25: rom_code = 3'd7;
      7'd26: rom_code = 3'd7;
      7'd27: rom_code = 3'd5;
      7'd28: rom_code = 3'd3;
      7'd29: rom_code = 3'd7;
      7'd30: rom_code = 3'd1;
      7'd31: rom_code = 3'd1;
      7'd32: rom_code = 3'd6;
      7'd34: rom_code = 3'd3;
      7'd35: rom_code = 3'd3;
      7'd36: rom_code = 3'd7;
      7'd37: rom_code = 3'd7;
      7'd38: rom_code = 3'd2;
      7'd39: rom_code = 3'd6;
      7'd40: rom_code = 3'd2;
      7'd42: rom_code = 3'd2;
      7'd45: rom_code = 3'd6;
      7'd46: rom_code = 3'd6;
      7'd48: rom_code = 3'd2;
      7'd49: rom_code = 3'd6;
      7'd51: rom_code = 3'd2;
      7'd53: rom_code = 3'd2;
      7'd57: rom_code = 3'd2;
      7'd58: rom_code = 3'd3;
      7'd59: rom_code = 3'd5;
      7'd61: rom_code = 3'd6;
      7'd62: rom_code = 3'd1;
      7'd63: rom_code = 3'd5;
      7'd65: rom_code = 3'd1;
      7'd66: rom_code = 3'd3;
      7'd68: rom_code = 3'd5;
      7'd72: rom_code = 3'd2;
      7'd73: rom_code = 3'd6;
      7'd74: rom_code = 3'd1;
      7'd75: rom_code = 3'd7;
      7'd76: rom_code = 3'd3;
      7'd79: rom_code = 3'd2;
      default: rom_code = 3'd0;
    endcase
  end
  neat_pot3_nrn u_nrn (
    .mac_clk(mac_clk), .reset(reset), .rom_en(rom_en), .mac_en(mac_en),
    .rom_code(rom_code), .d_sign(d_sign), .d_mag(d_mag), .acc(acc)
  );
endmodule

(* keep_hierarchy *)
module neat_l1_nrn_57 (
  input  wire               mac_clk,
  input  wire               reset,
  input  wire               rom_en,
  input  wire               mac_en,
  input  wire [6:0]         rom_addr,
  input  wire               d_sign,
  input  wire [7:0]         d_mag,
  output wire signed [15:0] acc
);
  reg [2:0] rom_code;
  always @* begin
    case (rom_addr)
      7'd 0: rom_code = 3'd1;
      7'd 1: rom_code = 3'd6;
      7'd 2: rom_code = 3'd6;
      7'd 3: rom_code = 3'd3;
      7'd 5: rom_code = 3'd1;
      7'd 6: rom_code = 3'd6;
      7'd 7: rom_code = 3'd1;
      7'd 8: rom_code = 3'd1;
      7'd 9: rom_code = 3'd5;
      7'd10: rom_code = 3'd3;
      7'd11: rom_code = 3'd6;
      7'd12: rom_code = 3'd2;
      7'd13: rom_code = 3'd1;
      7'd14: rom_code = 3'd7;
      7'd15: rom_code = 3'd2;
      7'd16: rom_code = 3'd5;
      7'd18: rom_code = 3'd7;
      7'd19: rom_code = 3'd5;
      7'd20: rom_code = 3'd1;
      7'd21: rom_code = 3'd6;
      7'd22: rom_code = 3'd2;
      7'd23: rom_code = 3'd6;
      7'd25: rom_code = 3'd7;
      7'd26: rom_code = 3'd1;
      7'd28: rom_code = 3'd6;
      7'd29: rom_code = 3'd7;
      7'd30: rom_code = 3'd1;
      7'd32: rom_code = 3'd2;
      7'd33: rom_code = 3'd2;
      7'd34: rom_code = 3'd6;
      7'd35: rom_code = 3'd3;
      7'd36: rom_code = 3'd5;
      7'd37: rom_code = 3'd5;
      7'd38: rom_code = 3'd2;
      7'd39: rom_code = 3'd6;
      7'd40: rom_code = 3'd3;
      7'd41: rom_code = 3'd3;
      7'd42: rom_code = 3'd1;
      7'd43: rom_code = 3'd7;
      7'd44: rom_code = 3'd5;
      7'd45: rom_code = 3'd7;
      7'd46: rom_code = 3'd3;
      7'd47: rom_code = 3'd6;
      7'd48: rom_code = 3'd3;
      7'd49: rom_code = 3'd7;
      7'd50: rom_code = 3'd5;
      7'd51: rom_code = 3'd2;
      7'd52: rom_code = 3'd6;
      7'd53: rom_code = 3'd5;
      7'd56: rom_code = 3'd7;
      7'd57: rom_code = 3'd1;
      7'd61: rom_code = 3'd6;
      7'd62: rom_code = 3'd5;
      7'd63: rom_code = 3'd1;
      7'd65: rom_code = 3'd2;
      7'd66: rom_code = 3'd1;
      7'd69: rom_code = 3'd6;
      7'd70: rom_code = 3'd1;
      7'd72: rom_code = 3'd1;
      7'd73: rom_code = 3'd5;
      7'd74: rom_code = 3'd2;
      7'd75: rom_code = 3'd5;
      7'd76: rom_code = 3'd5;
      7'd77: rom_code = 3'd2;
      7'd79: rom_code = 3'd1;
      default: rom_code = 3'd0;
    endcase
  end
  neat_pot3_nrn u_nrn (
    .mac_clk(mac_clk), .reset(reset), .rom_en(rom_en), .mac_en(mac_en),
    .rom_code(rom_code), .d_sign(d_sign), .d_mag(d_mag), .acc(acc)
  );
endmodule

(* keep_hierarchy *)
module neat_l1_nrn_58 (
  input  wire               mac_clk,
  input  wire               reset,
  input  wire               rom_en,
  input  wire               mac_en,
  input  wire [6:0]         rom_addr,
  input  wire               d_sign,
  input  wire [7:0]         d_mag,
  output wire signed [15:0] acc
);
  reg [2:0] rom_code;
  always @* begin
    case (rom_addr)
      7'd 0: rom_code = 3'd5;
      7'd 1: rom_code = 3'd2;
      7'd 2: rom_code = 3'd2;
      7'd 3: rom_code = 3'd2;
      7'd 4: rom_code = 3'd1;
      7'd 5: rom_code = 3'd2;
      7'd 6: rom_code = 3'd7;
      7'd 8: rom_code = 3'd7;
      7'd10: rom_code = 3'd1;
      7'd11: rom_code = 3'd2;
      7'd13: rom_code = 3'd2;
      7'd14: rom_code = 3'd6;
      7'd15: rom_code = 3'd1;
      7'd17: rom_code = 3'd1;
      7'd19: rom_code = 3'd5;
      7'd20: rom_code = 3'd6;
      7'd21: rom_code = 3'd2;
      7'd22: rom_code = 3'd1;
      7'd23: rom_code = 3'd1;
      7'd24: rom_code = 3'd2;
      7'd25: rom_code = 3'd3;
      7'd27: rom_code = 3'd7;
      7'd28: rom_code = 3'd6;
      7'd29: rom_code = 3'd7;
      7'd31: rom_code = 3'd2;
      7'd32: rom_code = 3'd2;
      7'd33: rom_code = 3'd6;
      7'd34: rom_code = 3'd5;
      7'd35: rom_code = 3'd1;
      7'd36: rom_code = 3'd2;
      7'd37: rom_code = 3'd1;
      7'd38: rom_code = 3'd1;
      7'd40: rom_code = 3'd6;
      7'd41: rom_code = 3'd3;
      7'd42: rom_code = 3'd1;
      7'd43: rom_code = 3'd1;
      7'd45: rom_code = 3'd1;
      7'd46: rom_code = 3'd3;
      7'd47: rom_code = 3'd7;
      7'd48: rom_code = 3'd5;
      7'd49: rom_code = 3'd7;
      7'd50: rom_code = 3'd6;
      7'd51: rom_code = 3'd7;
      7'd52: rom_code = 3'd6;
      7'd53: rom_code = 3'd7;
      7'd54: rom_code = 3'd1;
      7'd55: rom_code = 3'd5;
      7'd56: rom_code = 3'd5;
      7'd57: rom_code = 3'd7;
      7'd59: rom_code = 3'd2;
      7'd62: rom_code = 3'd6;
      7'd63: rom_code = 3'd1;
      7'd65: rom_code = 3'd5;
      7'd66: rom_code = 3'd2;
      7'd67: rom_code = 3'd2;
      7'd68: rom_code = 3'd2;
      7'd69: rom_code = 3'd1;
      7'd70: rom_code = 3'd1;
      7'd71: rom_code = 3'd5;
      7'd73: rom_code = 3'd1;
      7'd74: rom_code = 3'd2;
      7'd75: rom_code = 3'd2;
      7'd76: rom_code = 3'd6;
      7'd77: rom_code = 3'd1;
      7'd78: rom_code = 3'd6;
      7'd79: rom_code = 3'd1;
      default: rom_code = 3'd0;
    endcase
  end
  neat_pot3_nrn u_nrn (
    .mac_clk(mac_clk), .reset(reset), .rom_en(rom_en), .mac_en(mac_en),
    .rom_code(rom_code), .d_sign(d_sign), .d_mag(d_mag), .acc(acc)
  );
endmodule

(* keep_hierarchy *)
module neat_l1_nrn_59 (
  input  wire               mac_clk,
  input  wire               reset,
  input  wire               rom_en,
  input  wire               mac_en,
  input  wire [6:0]         rom_addr,
  input  wire               d_sign,
  input  wire [7:0]         d_mag,
  output wire signed [15:0] acc
);
  reg [2:0] rom_code;
  always @* begin
    case (rom_addr)
      7'd 0: rom_code = 3'd1;
      7'd 1: rom_code = 3'd6;
      7'd 4: rom_code = 3'd7;
      7'd 5: rom_code = 3'd6;
      7'd 6: rom_code = 3'd7;
      7'd 7: rom_code = 3'd5;
      7'd 8: rom_code = 3'd3;
      7'd 9: rom_code = 3'd1;
      7'd10: rom_code = 3'd5;
      7'd12: rom_code = 3'd7;
      7'd13: rom_code = 3'd1;
      7'd14: rom_code = 3'd1;
      7'd15: rom_code = 3'd6;
      7'd16: rom_code = 3'd7;
      7'd17: rom_code = 3'd2;
      7'd18: rom_code = 3'd2;
      7'd21: rom_code = 3'd2;
      7'd22: rom_code = 3'd6;
      7'd23: rom_code = 3'd1;
      7'd24: rom_code = 3'd7;
      7'd25: rom_code = 3'd6;
      7'd27: rom_code = 3'd5;
      7'd28: rom_code = 3'd5;
      7'd29: rom_code = 3'd2;
      7'd31: rom_code = 3'd6;
      7'd32: rom_code = 3'd7;
      7'd33: rom_code = 3'd1;
      7'd34: rom_code = 3'd1;
      7'd36: rom_code = 3'd7;
      7'd37: rom_code = 3'd2;
      7'd39: rom_code = 3'd1;
      7'd41: rom_code = 3'd3;
      7'd42: rom_code = 3'd1;
      7'd43: rom_code = 3'd3;
      7'd44: rom_code = 3'd3;
      7'd45: rom_code = 3'd7;
      7'd46: rom_code = 3'd1;
      7'd47: rom_code = 3'd5;
      7'd48: rom_code = 3'd7;
      7'd49: rom_code = 3'd7;
      7'd50: rom_code = 3'd2;
      7'd51: rom_code = 3'd5;
      7'd52: rom_code = 3'd1;
      7'd53: rom_code = 3'd2;
      7'd54: rom_code = 3'd2;
      7'd56: rom_code = 3'd2;
      7'd57: rom_code = 3'd7;
      7'd58: rom_code = 3'd3;
      7'd59: rom_code = 3'd1;
      7'd61: rom_code = 3'd3;
      7'd62: rom_code = 3'd2;
      7'd63: rom_code = 3'd1;
      7'd64: rom_code = 3'd1;
      7'd65: rom_code = 3'd7;
      7'd68: rom_code = 3'd5;
      7'd69: rom_code = 3'd7;
      7'd72: rom_code = 3'd6;
      7'd74: rom_code = 3'd6;
      7'd75: rom_code = 3'd1;
      7'd76: rom_code = 3'd3;
      7'd77: rom_code = 3'd7;
      7'd78: rom_code = 3'd2;
      7'd79: rom_code = 3'd5;
      default: rom_code = 3'd0;
    endcase
  end
  neat_pot3_nrn u_nrn (
    .mac_clk(mac_clk), .reset(reset), .rom_en(rom_en), .mac_en(mac_en),
    .rom_code(rom_code), .d_sign(d_sign), .d_mag(d_mag), .acc(acc)
  );
endmodule

(* keep_hierarchy *)
module neat_l1_nrn_60 (
  input  wire               mac_clk,
  input  wire               reset,
  input  wire               rom_en,
  input  wire               mac_en,
  input  wire [6:0]         rom_addr,
  input  wire               d_sign,
  input  wire [7:0]         d_mag,
  output wire signed [15:0] acc
);
  reg [2:0] rom_code;
  always @* begin
    case (rom_addr)
      7'd 0: rom_code = 3'd7;
      7'd 2: rom_code = 3'd6;
      7'd 3: rom_code = 3'd6;
      7'd 4: rom_code = 3'd6;
      7'd 5: rom_code = 3'd7;
      7'd 6: rom_code = 3'd7;
      7'd 7: rom_code = 3'd7;
      7'd 8: rom_code = 3'd6;
      7'd 9: rom_code = 3'd6;
      7'd10: rom_code = 3'd7;
      7'd11: rom_code = 3'd5;
      7'd12: rom_code = 3'd6;
      7'd13: rom_code = 3'd2;
      7'd14: rom_code = 3'd2;
      7'd15: rom_code = 3'd7;
      7'd16: rom_code = 3'd6;
      7'd17: rom_code = 3'd1;
      7'd18: rom_code = 3'd7;
      7'd20: rom_code = 3'd5;
      7'd21: rom_code = 3'd5;
      7'd23: rom_code = 3'd5;
      7'd26: rom_code = 3'd3;
      7'd27: rom_code = 3'd7;
      7'd28: rom_code = 3'd5;
      7'd29: rom_code = 3'd1;
      7'd30: rom_code = 3'd1;
      7'd32: rom_code = 3'd5;
      7'd33: rom_code = 3'd3;
      7'd34: rom_code = 3'd3;
      7'd35: rom_code = 3'd6;
      7'd36: rom_code = 3'd1;
      7'd37: rom_code = 3'd6;
      7'd38: rom_code = 3'd2;
      7'd39: rom_code = 3'd6;
      7'd40: rom_code = 3'd5;
      7'd41: rom_code = 3'd1;
      7'd42: rom_code = 3'd1;
      7'd43: rom_code = 3'd3;
      7'd44: rom_code = 3'd3;
      7'd45: rom_code = 3'd3;
      7'd46: rom_code = 3'd3;
      7'd47: rom_code = 3'd3;
      7'd50: rom_code = 3'd2;
      7'd52: rom_code = 3'd1;
      7'd53: rom_code = 3'd6;
      7'd54: rom_code = 3'd6;
      7'd56: rom_code = 3'd3;
      7'd57: rom_code = 3'd2;
      7'd58: rom_code = 3'd3;
      7'd59: rom_code = 3'd3;
      7'd60: rom_code = 3'd2;
      7'd61: rom_code = 3'd2;
      7'd62: rom_code = 3'd1;
      7'd63: rom_code = 3'd1;
      7'd64: rom_code = 3'd5;
      7'd66: rom_code = 3'd7;
      7'd67: rom_code = 3'd6;
      7'd68: rom_code = 3'd5;
      7'd69: rom_code = 3'd6;
      7'd70: rom_code = 3'd5;
      7'd72: rom_code = 3'd1;
      7'd73: rom_code = 3'd1;
      7'd74: rom_code = 3'd2;
      7'd78: rom_code = 3'd6;
      7'd79: rom_code = 3'd2;
      default: rom_code = 3'd0;
    endcase
  end
  neat_pot3_nrn u_nrn (
    .mac_clk(mac_clk), .reset(reset), .rom_en(rom_en), .mac_en(mac_en),
    .rom_code(rom_code), .d_sign(d_sign), .d_mag(d_mag), .acc(acc)
  );
endmodule

(* keep_hierarchy *)
module neat_l1_nrn_61 (
  input  wire               mac_clk,
  input  wire               reset,
  input  wire               rom_en,
  input  wire               mac_en,
  input  wire [6:0]         rom_addr,
  input  wire               d_sign,
  input  wire [7:0]         d_mag,
  output wire signed [15:0] acc
);
  reg [2:0] rom_code;
  always @* begin
    case (rom_addr)
      7'd 0: rom_code = 3'd1;
      7'd 1: rom_code = 3'd1;
      7'd 2: rom_code = 3'd7;
      7'd 3: rom_code = 3'd5;
      7'd 4: rom_code = 3'd5;
      7'd 5: rom_code = 3'd7;
      7'd 6: rom_code = 3'd3;
      7'd 7: rom_code = 3'd5;
      7'd 8: rom_code = 3'd3;
      7'd10: rom_code = 3'd7;
      7'd11: rom_code = 3'd6;
      7'd12: rom_code = 3'd7;
      7'd13: rom_code = 3'd5;
      7'd14: rom_code = 3'd3;
      7'd15: rom_code = 3'd7;
      7'd17: rom_code = 3'd5;
      7'd19: rom_code = 3'd2;
      7'd20: rom_code = 3'd1;
      7'd21: rom_code = 3'd3;
      7'd22: rom_code = 3'd7;
      7'd23: rom_code = 3'd1;
      7'd24: rom_code = 3'd7;
      7'd25: rom_code = 3'd5;
      7'd26: rom_code = 3'd3;
      7'd27: rom_code = 3'd6;
      7'd28: rom_code = 3'd2;
      7'd29: rom_code = 3'd2;
      7'd30: rom_code = 3'd6;
      7'd31: rom_code = 3'd7;
      7'd32: rom_code = 3'd7;
      7'd33: rom_code = 3'd2;
      7'd34: rom_code = 3'd2;
      7'd35: rom_code = 3'd1;
      7'd36: rom_code = 3'd6;
      7'd37: rom_code = 3'd1;
      7'd38: rom_code = 3'd6;
      7'd39: rom_code = 3'd1;
      7'd40: rom_code = 3'd6;
      7'd41: rom_code = 3'd6;
      7'd42: rom_code = 3'd5;
      7'd43: rom_code = 3'd6;
      7'd44: rom_code = 3'd1;
      7'd45: rom_code = 3'd3;
      7'd46: rom_code = 3'd7;
      7'd47: rom_code = 3'd7;
      7'd48: rom_code = 3'd6;
      7'd49: rom_code = 3'd7;
      7'd50: rom_code = 3'd3;
      7'd51: rom_code = 3'd3;
      7'd52: rom_code = 3'd6;
      7'd53: rom_code = 3'd5;
      7'd54: rom_code = 3'd5;
      7'd55: rom_code = 3'd2;
      7'd56: rom_code = 3'd3;
      7'd57: rom_code = 3'd1;
      7'd58: rom_code = 3'd3;
      7'd59: rom_code = 3'd7;
      7'd60: rom_code = 3'd5;
      7'd61: rom_code = 3'd2;
      7'd62: rom_code = 3'd2;
      7'd63: rom_code = 3'd5;
      7'd64: rom_code = 3'd1;
      7'd67: rom_code = 3'd7;
      7'd68: rom_code = 3'd6;
      7'd69: rom_code = 3'd7;
      7'd70: rom_code = 3'd1;
      7'd71: rom_code = 3'd1;
      7'd72: rom_code = 3'd1;
      7'd73: rom_code = 3'd6;
      7'd75: rom_code = 3'd2;
      7'd76: rom_code = 3'd1;
      7'd77: rom_code = 3'd6;
      7'd78: rom_code = 3'd3;
      7'd79: rom_code = 3'd5;
      default: rom_code = 3'd0;
    endcase
  end
  neat_pot3_nrn u_nrn (
    .mac_clk(mac_clk), .reset(reset), .rom_en(rom_en), .mac_en(mac_en),
    .rom_code(rom_code), .d_sign(d_sign), .d_mag(d_mag), .acc(acc)
  );
endmodule

(* keep_hierarchy *)
module neat_l1_nrn_62 (
  input  wire               mac_clk,
  input  wire               reset,
  input  wire               rom_en,
  input  wire               mac_en,
  input  wire [6:0]         rom_addr,
  input  wire               d_sign,
  input  wire [7:0]         d_mag,
  output wire signed [15:0] acc
);
  reg [2:0] rom_code;
  always @* begin
    case (rom_addr)
      7'd 0: rom_code = 3'd5;
      7'd 1: rom_code = 3'd1;
      7'd 2: rom_code = 3'd1;
      7'd 3: rom_code = 3'd6;
      7'd 4: rom_code = 3'd7;
      7'd 5: rom_code = 3'd6;
      7'd 6: rom_code = 3'd6;
      7'd 7: rom_code = 3'd6;
      7'd 8: rom_code = 3'd1;
      7'd 9: rom_code = 3'd7;
      7'd10: rom_code = 3'd5;
      7'd11: rom_code = 3'd7;
      7'd12: rom_code = 3'd6;
      7'd14: rom_code = 3'd7;
      7'd15: rom_code = 3'd7;
      7'd16: rom_code = 3'd7;
      7'd17: rom_code = 3'd5;
      7'd18: rom_code = 3'd7;
      7'd19: rom_code = 3'd3;
      7'd21: rom_code = 3'd2;
      7'd22: rom_code = 3'd6;
      7'd24: rom_code = 3'd7;
      7'd25: rom_code = 3'd3;
      7'd26: rom_code = 3'd1;
      7'd27: rom_code = 3'd2;
      7'd28: rom_code = 3'd5;
      7'd29: rom_code = 3'd2;
      7'd30: rom_code = 3'd2;
      7'd31: rom_code = 3'd7;
      7'd32: rom_code = 3'd1;
      7'd33: rom_code = 3'd1;
      7'd34: rom_code = 3'd7;
      7'd35: rom_code = 3'd7;
      7'd36: rom_code = 3'd6;
      7'd37: rom_code = 3'd5;
      7'd38: rom_code = 3'd7;
      7'd39: rom_code = 3'd1;
      7'd40: rom_code = 3'd2;
      7'd41: rom_code = 3'd1;
      7'd42: rom_code = 3'd5;
      7'd43: rom_code = 3'd6;
      7'd44: rom_code = 3'd7;
      7'd45: rom_code = 3'd2;
      7'd46: rom_code = 3'd6;
      7'd47: rom_code = 3'd2;
      7'd48: rom_code = 3'd7;
      7'd49: rom_code = 3'd2;
      7'd50: rom_code = 3'd2;
      7'd51: rom_code = 3'd6;
      7'd52: rom_code = 3'd2;
      7'd53: rom_code = 3'd1;
      7'd54: rom_code = 3'd3;
      7'd55: rom_code = 3'd3;
      7'd56: rom_code = 3'd6;
      7'd57: rom_code = 3'd6;
      7'd58: rom_code = 3'd3;
      7'd59: rom_code = 3'd6;
      7'd60: rom_code = 3'd1;
      7'd61: rom_code = 3'd3;
      7'd62: rom_code = 3'd1;
      7'd63: rom_code = 3'd7;
      7'd64: rom_code = 3'd7;
      7'd65: rom_code = 3'd5;
      7'd67: rom_code = 3'd2;
      7'd69: rom_code = 3'd5;
      7'd70: rom_code = 3'd2;
      7'd71: rom_code = 3'd6;
      7'd72: rom_code = 3'd1;
      7'd74: rom_code = 3'd7;
      7'd75: rom_code = 3'd2;
      7'd77: rom_code = 3'd7;
      7'd78: rom_code = 3'd5;
      7'd79: rom_code = 3'd1;
      default: rom_code = 3'd0;
    endcase
  end
  neat_pot3_nrn u_nrn (
    .mac_clk(mac_clk), .reset(reset), .rom_en(rom_en), .mac_en(mac_en),
    .rom_code(rom_code), .d_sign(d_sign), .d_mag(d_mag), .acc(acc)
  );
endmodule

(* keep_hierarchy *)
module neat_l1_nrn_63 (
  input  wire               mac_clk,
  input  wire               reset,
  input  wire               rom_en,
  input  wire               mac_en,
  input  wire [6:0]         rom_addr,
  input  wire               d_sign,
  input  wire [7:0]         d_mag,
  output wire signed [15:0] acc
);
  reg [2:0] rom_code;
  always @* begin
    case (rom_addr)
      7'd 0: rom_code = 3'd5;
      7'd 1: rom_code = 3'd2;
      7'd 2: rom_code = 3'd7;
      7'd 3: rom_code = 3'd6;
      7'd 4: rom_code = 3'd3;
      7'd 7: rom_code = 3'd1;
      7'd 8: rom_code = 3'd5;
      7'd10: rom_code = 3'd2;
      7'd11: rom_code = 3'd1;
      7'd13: rom_code = 3'd5;
      7'd14: rom_code = 3'd5;
      7'd15: rom_code = 3'd6;
      7'd16: rom_code = 3'd6;
      7'd17: rom_code = 3'd1;
      7'd18: rom_code = 3'd1;
      7'd19: rom_code = 3'd7;
      7'd20: rom_code = 3'd2;
      7'd22: rom_code = 3'd2;
      7'd24: rom_code = 3'd2;
      7'd25: rom_code = 3'd6;
      7'd26: rom_code = 3'd5;
      7'd27: rom_code = 3'd2;
      7'd28: rom_code = 3'd2;
      7'd30: rom_code = 3'd3;
      7'd31: rom_code = 3'd3;
      7'd32: rom_code = 3'd2;
      7'd33: rom_code = 3'd3;
      7'd35: rom_code = 3'd1;
      7'd36: rom_code = 3'd2;
      7'd37: rom_code = 3'd3;
      7'd38: rom_code = 3'd3;
      7'd39: rom_code = 3'd6;
      7'd40: rom_code = 3'd2;
      7'd41: rom_code = 3'd1;
      7'd42: rom_code = 3'd3;
      7'd43: rom_code = 3'd6;
      7'd44: rom_code = 3'd7;
      7'd45: rom_code = 3'd1;
      7'd47: rom_code = 3'd6;
      7'd48: rom_code = 3'd2;
      7'd49: rom_code = 3'd6;
      7'd50: rom_code = 3'd7;
      7'd51: rom_code = 3'd6;
      7'd52: rom_code = 3'd7;
      7'd53: rom_code = 3'd6;
      7'd54: rom_code = 3'd5;
      7'd55: rom_code = 3'd1;
      7'd56: rom_code = 3'd7;
      7'd57: rom_code = 3'd3;
      7'd58: rom_code = 3'd1;
      7'd60: rom_code = 3'd2;
      7'd61: rom_code = 3'd6;
      7'd62: rom_code = 3'd5;
      7'd63: rom_code = 3'd6;
      7'd65: rom_code = 3'd5;
      7'd66: rom_code = 3'd5;
      7'd67: rom_code = 3'd7;
      7'd68: rom_code = 3'd6;
      7'd69: rom_code = 3'd6;
      7'd70: rom_code = 3'd6;
      7'd71: rom_code = 3'd5;
      7'd72: rom_code = 3'd1;
      7'd74: rom_code = 3'd1;
      7'd75: rom_code = 3'd1;
      7'd76: rom_code = 3'd5;
      7'd77: rom_code = 3'd5;
      7'd78: rom_code = 3'd6;
      7'd79: rom_code = 3'd2;
      default: rom_code = 3'd0;
    endcase
  end
  neat_pot3_nrn u_nrn (
    .mac_clk(mac_clk), .reset(reset), .rom_en(rom_en), .mac_en(mac_en),
    .rom_code(rom_code), .d_sign(d_sign), .d_mag(d_mag), .acc(acc)
  );
endmodule

(* keep_hierarchy *)
module neat_l1_nrn_64 (
  input  wire               mac_clk,
  input  wire               reset,
  input  wire               rom_en,
  input  wire               mac_en,
  input  wire [6:0]         rom_addr,
  input  wire               d_sign,
  input  wire [7:0]         d_mag,
  output wire signed [15:0] acc
);
  reg [2:0] rom_code;
  always @* begin
    case (rom_addr)
      7'd 0: rom_code = 3'd1;
      7'd 3: rom_code = 3'd1;
      7'd 4: rom_code = 3'd3;
      7'd 5: rom_code = 3'd5;
      7'd 6: rom_code = 3'd1;
      7'd 7: rom_code = 3'd1;
      7'd 8: rom_code = 3'd5;
      7'd 9: rom_code = 3'd3;
      7'd11: rom_code = 3'd5;
      7'd12: rom_code = 3'd5;
      7'd13: rom_code = 3'd6;
      7'd14: rom_code = 3'd2;
      7'd15: rom_code = 3'd5;
      7'd16: rom_code = 3'd2;
      7'd18: rom_code = 3'd5;
      7'd20: rom_code = 3'd6;
      7'd21: rom_code = 3'd5;
      7'd22: rom_code = 3'd1;
      7'd24: rom_code = 3'd2;
      7'd26: rom_code = 3'd7;
      7'd27: rom_code = 3'd1;
      7'd28: rom_code = 3'd2;
      7'd29: rom_code = 3'd2;
      7'd30: rom_code = 3'd3;
      7'd31: rom_code = 3'd2;
      7'd34: rom_code = 3'd1;
      7'd35: rom_code = 3'd5;
      7'd36: rom_code = 3'd1;
      7'd37: rom_code = 3'd2;
      7'd38: rom_code = 3'd7;
      7'd39: rom_code = 3'd2;
      7'd40: rom_code = 3'd1;
      7'd41: rom_code = 3'd5;
      7'd42: rom_code = 3'd1;
      7'd43: rom_code = 3'd6;
      7'd44: rom_code = 3'd7;
      7'd46: rom_code = 3'd2;
      7'd47: rom_code = 3'd2;
      7'd49: rom_code = 3'd2;
      7'd50: rom_code = 3'd5;
      7'd51: rom_code = 3'd5;
      7'd52: rom_code = 3'd1;
      7'd53: rom_code = 3'd3;
      7'd55: rom_code = 3'd7;
      7'd58: rom_code = 3'd7;
      7'd60: rom_code = 3'd3;
      7'd61: rom_code = 3'd2;
      7'd62: rom_code = 3'd3;
      7'd64: rom_code = 3'd2;
      7'd65: rom_code = 3'd5;
      7'd66: rom_code = 3'd3;
      7'd67: rom_code = 3'd5;
      7'd68: rom_code = 3'd5;
      7'd69: rom_code = 3'd6;
      7'd70: rom_code = 3'd6;
      7'd71: rom_code = 3'd5;
      7'd72: rom_code = 3'd5;
      7'd73: rom_code = 3'd5;
      7'd74: rom_code = 3'd5;
      7'd77: rom_code = 3'd1;
      7'd78: rom_code = 3'd3;
      7'd79: rom_code = 3'd6;
      default: rom_code = 3'd0;
    endcase
  end
  neat_pot3_nrn u_nrn (
    .mac_clk(mac_clk), .reset(reset), .rom_en(rom_en), .mac_en(mac_en),
    .rom_code(rom_code), .d_sign(d_sign), .d_mag(d_mag), .acc(acc)
  );
endmodule

(* keep_hierarchy *)
module neat_l1_nrn_65 (
  input  wire               mac_clk,
  input  wire               reset,
  input  wire               rom_en,
  input  wire               mac_en,
  input  wire [6:0]         rom_addr,
  input  wire               d_sign,
  input  wire [7:0]         d_mag,
  output wire signed [15:0] acc
);
  reg [2:0] rom_code;
  always @* begin
    case (rom_addr)
      7'd 1: rom_code = 3'd3;
      7'd 2: rom_code = 3'd5;
      7'd 3: rom_code = 3'd3;
      7'd 4: rom_code = 3'd6;
      7'd 6: rom_code = 3'd6;
      7'd 7: rom_code = 3'd2;
      7'd 8: rom_code = 3'd1;
      7'd 9: rom_code = 3'd7;
      7'd10: rom_code = 3'd5;
      7'd11: rom_code = 3'd1;
      7'd13: rom_code = 3'd2;
      7'd14: rom_code = 3'd5;
      7'd15: rom_code = 3'd3;
      7'd16: rom_code = 3'd5;
      7'd17: rom_code = 3'd6;
      7'd18: rom_code = 3'd5;
      7'd19: rom_code = 3'd6;
      7'd20: rom_code = 3'd7;
      7'd21: rom_code = 3'd2;
      7'd22: rom_code = 3'd5;
      7'd23: rom_code = 3'd2;
      7'd24: rom_code = 3'd5;
      7'd25: rom_code = 3'd1;
      7'd26: rom_code = 3'd6;
      7'd27: rom_code = 3'd7;
      7'd28: rom_code = 3'd1;
      7'd29: rom_code = 3'd7;
      7'd30: rom_code = 3'd7;
      7'd31: rom_code = 3'd2;
      7'd32: rom_code = 3'd2;
      7'd35: rom_code = 3'd5;
      7'd36: rom_code = 3'd6;
      7'd37: rom_code = 3'd7;
      7'd38: rom_code = 3'd7;
      7'd39: rom_code = 3'd5;
      7'd40: rom_code = 3'd1;
      7'd41: rom_code = 3'd7;
      7'd42: rom_code = 3'd1;
      7'd43: rom_code = 3'd5;
      7'd44: rom_code = 3'd3;
      7'd45: rom_code = 3'd5;
      7'd46: rom_code = 3'd2;
      7'd47: rom_code = 3'd1;
      7'd48: rom_code = 3'd5;
      7'd49: rom_code = 3'd5;
      7'd50: rom_code = 3'd2;
      7'd51: rom_code = 3'd2;
      7'd52: rom_code = 3'd5;
      7'd53: rom_code = 3'd3;
      7'd54: rom_code = 3'd3;
      7'd55: rom_code = 3'd2;
      7'd56: rom_code = 3'd2;
      7'd57: rom_code = 3'd6;
      7'd58: rom_code = 3'd2;
      7'd59: rom_code = 3'd3;
      7'd60: rom_code = 3'd6;
      7'd61: rom_code = 3'd6;
      7'd64: rom_code = 3'd1;
      7'd65: rom_code = 3'd3;
      7'd66: rom_code = 3'd1;
      7'd67: rom_code = 3'd2;
      7'd69: rom_code = 3'd5;
      7'd70: rom_code = 3'd7;
      7'd73: rom_code = 3'd1;
      7'd74: rom_code = 3'd5;
      7'd75: rom_code = 3'd6;
      7'd77: rom_code = 3'd1;
      7'd79: rom_code = 3'd1;
      default: rom_code = 3'd0;
    endcase
  end
  neat_pot3_nrn u_nrn (
    .mac_clk(mac_clk), .reset(reset), .rom_en(rom_en), .mac_en(mac_en),
    .rom_code(rom_code), .d_sign(d_sign), .d_mag(d_mag), .acc(acc)
  );
endmodule

(* keep_hierarchy *)
module neat_l1_nrn_66 (
  input  wire               mac_clk,
  input  wire               reset,
  input  wire               rom_en,
  input  wire               mac_en,
  input  wire [6:0]         rom_addr,
  input  wire               d_sign,
  input  wire [7:0]         d_mag,
  output wire signed [15:0] acc
);
  reg [2:0] rom_code;
  always @* begin
    case (rom_addr)
      7'd 0: rom_code = 3'd7;
      7'd 1: rom_code = 3'd1;
      7'd 2: rom_code = 3'd5;
      7'd 4: rom_code = 3'd2;
      7'd 5: rom_code = 3'd7;
      7'd 6: rom_code = 3'd1;
      7'd 7: rom_code = 3'd1;
      7'd 8: rom_code = 3'd1;
      7'd11: rom_code = 3'd1;
      7'd12: rom_code = 3'd3;
      7'd13: rom_code = 3'd5;
      7'd14: rom_code = 3'd6;
      7'd15: rom_code = 3'd7;
      7'd16: rom_code = 3'd5;
      7'd17: rom_code = 3'd6;
      7'd18: rom_code = 3'd5;
      7'd19: rom_code = 3'd1;
      7'd20: rom_code = 3'd5;
      7'd21: rom_code = 3'd6;
      7'd22: rom_code = 3'd2;
      7'd23: rom_code = 3'd6;
      7'd24: rom_code = 3'd6;
      7'd25: rom_code = 3'd6;
      7'd26: rom_code = 3'd2;
      7'd27: rom_code = 3'd2;
      7'd28: rom_code = 3'd2;
      7'd29: rom_code = 3'd5;
      7'd32: rom_code = 3'd1;
      7'd33: rom_code = 3'd2;
      7'd34: rom_code = 3'd7;
      7'd35: rom_code = 3'd5;
      7'd36: rom_code = 3'd3;
      7'd37: rom_code = 3'd3;
      7'd38: rom_code = 3'd3;
      7'd39: rom_code = 3'd6;
      7'd40: rom_code = 3'd2;
      7'd41: rom_code = 3'd3;
      7'd42: rom_code = 3'd1;
      7'd43: rom_code = 3'd6;
      7'd44: rom_code = 3'd6;
      7'd45: rom_code = 3'd2;
      7'd46: rom_code = 3'd3;
      7'd47: rom_code = 3'd1;
      7'd49: rom_code = 3'd1;
      7'd50: rom_code = 3'd7;
      7'd51: rom_code = 3'd2;
      7'd52: rom_code = 3'd7;
      7'd53: rom_code = 3'd1;
      7'd54: rom_code = 3'd7;
      7'd55: rom_code = 3'd5;
      7'd56: rom_code = 3'd6;
      7'd57: rom_code = 3'd2;
      7'd58: rom_code = 3'd2;
      7'd59: rom_code = 3'd2;
      7'd60: rom_code = 3'd6;
      7'd63: rom_code = 3'd5;
      7'd64: rom_code = 3'd1;
      7'd65: rom_code = 3'd6;
      7'd66: rom_code = 3'd1;
      7'd67: rom_code = 3'd6;
      7'd69: rom_code = 3'd5;
      7'd70: rom_code = 3'd1;
      7'd71: rom_code = 3'd1;
      7'd72: rom_code = 3'd5;
      7'd74: rom_code = 3'd1;
      7'd75: rom_code = 3'd1;
      7'd76: rom_code = 3'd5;
      7'd77: rom_code = 3'd7;
      7'd79: rom_code = 3'd1;
      default: rom_code = 3'd0;
    endcase
  end
  neat_pot3_nrn u_nrn (
    .mac_clk(mac_clk), .reset(reset), .rom_en(rom_en), .mac_en(mac_en),
    .rom_code(rom_code), .d_sign(d_sign), .d_mag(d_mag), .acc(acc)
  );
endmodule

(* keep_hierarchy *)
module neat_l1_nrn_67 (
  input  wire               mac_clk,
  input  wire               reset,
  input  wire               rom_en,
  input  wire               mac_en,
  input  wire [6:0]         rom_addr,
  input  wire               d_sign,
  input  wire [7:0]         d_mag,
  output wire signed [15:0] acc
);
  reg [2:0] rom_code;
  always @* begin
    case (rom_addr)
      7'd 0: rom_code = 3'd2;
      7'd 2: rom_code = 3'd1;
      7'd 3: rom_code = 3'd6;
      7'd 4: rom_code = 3'd7;
      7'd 5: rom_code = 3'd6;
      7'd 7: rom_code = 3'd2;
      7'd 8: rom_code = 3'd1;
      7'd 9: rom_code = 3'd6;
      7'd10: rom_code = 3'd6;
      7'd11: rom_code = 3'd6;
      7'd13: rom_code = 3'd3;
      7'd14: rom_code = 3'd2;
      7'd15: rom_code = 3'd7;
      7'd16: rom_code = 3'd7;
      7'd17: rom_code = 3'd7;
      7'd18: rom_code = 3'd7;
      7'd19: rom_code = 3'd3;
      7'd20: rom_code = 3'd1;
      7'd22: rom_code = 3'd6;
      7'd23: rom_code = 3'd1;
      7'd24: rom_code = 3'd7;
      7'd25: rom_code = 3'd2;
      7'd26: rom_code = 3'd1;
      7'd27: rom_code = 3'd1;
      7'd29: rom_code = 3'd3;
      7'd30: rom_code = 3'd7;
      7'd31: rom_code = 3'd7;
      7'd32: rom_code = 3'd2;
      7'd33: rom_code = 3'd3;
      7'd34: rom_code = 3'd6;
      7'd35: rom_code = 3'd6;
      7'd36: rom_code = 3'd7;
      7'd37: rom_code = 3'd7;
      7'd38: rom_code = 3'd7;
      7'd39: rom_code = 3'd1;
      7'd40: rom_code = 3'd6;
      7'd42: rom_code = 3'd1;
      7'd43: rom_code = 3'd2;
      7'd45: rom_code = 3'd6;
      7'd46: rom_code = 3'd5;
      7'd47: rom_code = 3'd3;
      7'd48: rom_code = 3'd1;
      7'd49: rom_code = 3'd3;
      7'd50: rom_code = 3'd3;
      7'd51: rom_code = 3'd2;
      7'd52: rom_code = 3'd2;
      7'd55: rom_code = 3'd3;
      7'd56: rom_code = 3'd3;
      7'd57: rom_code = 3'd1;
      7'd58: rom_code = 3'd3;
      7'd59: rom_code = 3'd5;
      7'd61: rom_code = 3'd1;
      7'd63: rom_code = 3'd5;
      7'd65: rom_code = 3'd6;
      7'd66: rom_code = 3'd6;
      7'd67: rom_code = 3'd3;
      7'd68: rom_code = 3'd1;
      7'd69: rom_code = 3'd1;
      7'd70: rom_code = 3'd3;
      7'd71: rom_code = 3'd2;
      7'd72: rom_code = 3'd2;
      7'd73: rom_code = 3'd2;
      7'd74: rom_code = 3'd7;
      7'd76: rom_code = 3'd3;
      7'd77: rom_code = 3'd7;
      7'd78: rom_code = 3'd2;
      default: rom_code = 3'd0;
    endcase
  end
  neat_pot3_nrn u_nrn (
    .mac_clk(mac_clk), .reset(reset), .rom_en(rom_en), .mac_en(mac_en),
    .rom_code(rom_code), .d_sign(d_sign), .d_mag(d_mag), .acc(acc)
  );
endmodule

(* keep_hierarchy *)
module neat_l1_nrn_68 (
  input  wire               mac_clk,
  input  wire               reset,
  input  wire               rom_en,
  input  wire               mac_en,
  input  wire [6:0]         rom_addr,
  input  wire               d_sign,
  input  wire [7:0]         d_mag,
  output wire signed [15:0] acc
);
  reg [2:0] rom_code;
  always @* begin
    case (rom_addr)
      7'd 0: rom_code = 3'd7;
      7'd 2: rom_code = 3'd5;
      7'd 3: rom_code = 3'd7;
      7'd 4: rom_code = 3'd6;
      7'd 5: rom_code = 3'd1;
      7'd 6: rom_code = 3'd7;
      7'd 8: rom_code = 3'd6;
      7'd10: rom_code = 3'd2;
      7'd12: rom_code = 3'd5;
      7'd14: rom_code = 3'd7;
      7'd15: rom_code = 3'd3;
      7'd16: rom_code = 3'd6;
      7'd17: rom_code = 3'd3;
      7'd18: rom_code = 3'd1;
      7'd19: rom_code = 3'd7;
      7'd20: rom_code = 3'd6;
      7'd21: rom_code = 3'd6;
      7'd22: rom_code = 3'd7;
      7'd23: rom_code = 3'd6;
      7'd24: rom_code = 3'd2;
      7'd26: rom_code = 3'd6;
      7'd27: rom_code = 3'd5;
      7'd28: rom_code = 3'd5;
      7'd29: rom_code = 3'd5;
      7'd30: rom_code = 3'd3;
      7'd31: rom_code = 3'd2;
      7'd32: rom_code = 3'd2;
      7'd33: rom_code = 3'd2;
      7'd34: rom_code = 3'd1;
      7'd38: rom_code = 3'd6;
      7'd39: rom_code = 3'd5;
      7'd40: rom_code = 3'd3;
      7'd41: rom_code = 3'd2;
      7'd42: rom_code = 3'd6;
      7'd43: rom_code = 3'd2;
      7'd44: rom_code = 3'd1;
      7'd45: rom_code = 3'd5;
      7'd46: rom_code = 3'd1;
      7'd47: rom_code = 3'd1;
      7'd48: rom_code = 3'd2;
      7'd50: rom_code = 3'd5;
      7'd51: rom_code = 3'd7;
      7'd54: rom_code = 3'd1;
      7'd55: rom_code = 3'd7;
      7'd56: rom_code = 3'd5;
      7'd57: rom_code = 3'd6;
      7'd58: rom_code = 3'd7;
      7'd59: rom_code = 3'd3;
      7'd60: rom_code = 3'd2;
      7'd62: rom_code = 3'd2;
      7'd63: rom_code = 3'd5;
      7'd67: rom_code = 3'd6;
      7'd68: rom_code = 3'd5;
      7'd69: rom_code = 3'd6;
      7'd70: rom_code = 3'd1;
      7'd71: rom_code = 3'd2;
      7'd73: rom_code = 3'd5;
      7'd74: rom_code = 3'd5;
      7'd75: rom_code = 3'd2;
      7'd76: rom_code = 3'd3;
      7'd78: rom_code = 3'd1;
      default: rom_code = 3'd0;
    endcase
  end
  neat_pot3_nrn u_nrn (
    .mac_clk(mac_clk), .reset(reset), .rom_en(rom_en), .mac_en(mac_en),
    .rom_code(rom_code), .d_sign(d_sign), .d_mag(d_mag), .acc(acc)
  );
endmodule

(* keep_hierarchy *)
module neat_l1_nrn_69 (
  input  wire               mac_clk,
  input  wire               reset,
  input  wire               rom_en,
  input  wire               mac_en,
  input  wire [6:0]         rom_addr,
  input  wire               d_sign,
  input  wire [7:0]         d_mag,
  output wire signed [15:0] acc
);
  reg [2:0] rom_code;
  always @* begin
    case (rom_addr)
      7'd 0: rom_code = 3'd5;
      7'd 1: rom_code = 3'd5;
      7'd 2: rom_code = 3'd7;
      7'd 3: rom_code = 3'd6;
      7'd 4: rom_code = 3'd6;
      7'd 5: rom_code = 3'd1;
      7'd 6: rom_code = 3'd5;
      7'd 7: rom_code = 3'd7;
      7'd 8: rom_code = 3'd1;
      7'd10: rom_code = 3'd5;
      7'd11: rom_code = 3'd7;
      7'd13: rom_code = 3'd3;
      7'd14: rom_code = 3'd3;
      7'd15: rom_code = 3'd6;
      7'd16: rom_code = 3'd1;
      7'd17: rom_code = 3'd7;
      7'd18: rom_code = 3'd7;
      7'd19: rom_code = 3'd3;
      7'd20: rom_code = 3'd6;
      7'd21: rom_code = 3'd2;
      7'd22: rom_code = 3'd7;
      7'd23: rom_code = 3'd5;
      7'd24: rom_code = 3'd6;
      7'd25: rom_code = 3'd2;
      7'd26: rom_code = 3'd1;
      7'd27: rom_code = 3'd6;
      7'd29: rom_code = 3'd6;
      7'd31: rom_code = 3'd6;
      7'd32: rom_code = 3'd6;
      7'd33: rom_code = 3'd3;
      7'd34: rom_code = 3'd3;
      7'd35: rom_code = 3'd1;
      7'd37: rom_code = 3'd2;
      7'd39: rom_code = 3'd1;
      7'd40: rom_code = 3'd7;
      7'd41: rom_code = 3'd6;
      7'd42: rom_code = 3'd7;
      7'd43: rom_code = 3'd1;
      7'd44: rom_code = 3'd3;
      7'd45: rom_code = 3'd2;
      7'd47: rom_code = 3'd2;
      7'd48: rom_code = 3'd2;
      7'd49: rom_code = 3'd1;
      7'd50: rom_code = 3'd3;
      7'd51: rom_code = 3'd3;
      7'd52: rom_code = 3'd1;
      7'd53: rom_code = 3'd6;
      7'd54: rom_code = 3'd6;
      7'd55: rom_code = 3'd5;
      7'd56: rom_code = 3'd3;
      7'd57: rom_code = 3'd3;
      7'd58: rom_code = 3'd1;
      7'd59: rom_code = 3'd5;
      7'd61: rom_code = 3'd2;
      7'd62: rom_code = 3'd7;
      7'd64: rom_code = 3'd2;
      7'd65: rom_code = 3'd2;
      7'd66: rom_code = 3'd1;
      7'd67: rom_code = 3'd1;
      7'd68: rom_code = 3'd2;
      7'd70: rom_code = 3'd2;
      7'd71: rom_code = 3'd5;
      7'd72: rom_code = 3'd5;
      7'd73: rom_code = 3'd3;
      7'd74: rom_code = 3'd5;
      7'd75: rom_code = 3'd2;
      7'd76: rom_code = 3'd2;
      7'd77: rom_code = 3'd3;
      7'd79: rom_code = 3'd2;
      default: rom_code = 3'd0;
    endcase
  end
  neat_pot3_nrn u_nrn (
    .mac_clk(mac_clk), .reset(reset), .rom_en(rom_en), .mac_en(mac_en),
    .rom_code(rom_code), .d_sign(d_sign), .d_mag(d_mag), .acc(acc)
  );
endmodule

(* keep_hierarchy *)
module neat_l1_nrn_70 (
  input  wire               mac_clk,
  input  wire               reset,
  input  wire               rom_en,
  input  wire               mac_en,
  input  wire [6:0]         rom_addr,
  input  wire               d_sign,
  input  wire [7:0]         d_mag,
  output wire signed [15:0] acc
);
  reg [2:0] rom_code;
  always @* begin
    case (rom_addr)
      7'd 0: rom_code = 3'd2;
      7'd 1: rom_code = 3'd7;
      7'd 2: rom_code = 3'd3;
      7'd 3: rom_code = 3'd2;
      7'd 4: rom_code = 3'd3;
      7'd 5: rom_code = 3'd5;
      7'd 6: rom_code = 3'd7;
      7'd 7: rom_code = 3'd1;
      7'd 8: rom_code = 3'd2;
      7'd 9: rom_code = 3'd6;
      7'd10: rom_code = 3'd1;
      7'd11: rom_code = 3'd5;
      7'd13: rom_code = 3'd6;
      7'd14: rom_code = 3'd1;
      7'd15: rom_code = 3'd2;
      7'd16: rom_code = 3'd3;
      7'd18: rom_code = 3'd5;
      7'd19: rom_code = 3'd7;
      7'd20: rom_code = 3'd1;
      7'd21: rom_code = 3'd6;
      7'd22: rom_code = 3'd3;
      7'd23: rom_code = 3'd6;
      7'd24: rom_code = 3'd6;
      7'd25: rom_code = 3'd5;
      7'd26: rom_code = 3'd5;
      7'd27: rom_code = 3'd5;
      7'd28: rom_code = 3'd1;
      7'd29: rom_code = 3'd6;
      7'd31: rom_code = 3'd5;
      7'd32: rom_code = 3'd5;
      7'd33: rom_code = 3'd6;
      7'd35: rom_code = 3'd2;
      7'd36: rom_code = 3'd5;
      7'd38: rom_code = 3'd1;
      7'd39: rom_code = 3'd6;
      7'd40: rom_code = 3'd1;
      7'd41: rom_code = 3'd3;
      7'd42: rom_code = 3'd6;
      7'd43: rom_code = 3'd5;
      7'd44: rom_code = 3'd7;
      7'd45: rom_code = 3'd5;
      7'd46: rom_code = 3'd1;
      7'd47: rom_code = 3'd6;
      7'd48: rom_code = 3'd6;
      7'd49: rom_code = 3'd5;
      7'd50: rom_code = 3'd7;
      7'd51: rom_code = 3'd6;
      7'd52: rom_code = 3'd7;
      7'd53: rom_code = 3'd5;
      7'd54: rom_code = 3'd7;
      7'd55: rom_code = 3'd7;
      7'd56: rom_code = 3'd7;
      7'd57: rom_code = 3'd6;
      7'd58: rom_code = 3'd1;
      7'd59: rom_code = 3'd5;
      7'd60: rom_code = 3'd1;
      7'd61: rom_code = 3'd5;
      7'd62: rom_code = 3'd7;
      7'd63: rom_code = 3'd1;
      7'd64: rom_code = 3'd1;
      7'd67: rom_code = 3'd6;
      7'd70: rom_code = 3'd6;
      7'd71: rom_code = 3'd2;
      7'd74: rom_code = 3'd5;
      7'd75: rom_code = 3'd6;
      7'd77: rom_code = 3'd7;
      7'd79: rom_code = 3'd1;
      default: rom_code = 3'd0;
    endcase
  end
  neat_pot3_nrn u_nrn (
    .mac_clk(mac_clk), .reset(reset), .rom_en(rom_en), .mac_en(mac_en),
    .rom_code(rom_code), .d_sign(d_sign), .d_mag(d_mag), .acc(acc)
  );
endmodule

(* keep_hierarchy *)
module neat_l1_nrn_71 (
  input  wire               mac_clk,
  input  wire               reset,
  input  wire               rom_en,
  input  wire               mac_en,
  input  wire [6:0]         rom_addr,
  input  wire               d_sign,
  input  wire [7:0]         d_mag,
  output wire signed [15:0] acc
);
  reg [2:0] rom_code;
  always @* begin
    case (rom_addr)
      7'd 0: rom_code = 3'd7;
      7'd 1: rom_code = 3'd5;
      7'd 2: rom_code = 3'd2;
      7'd 3: rom_code = 3'd2;
      7'd 4: rom_code = 3'd5;
      7'd 5: rom_code = 3'd3;
      7'd 6: rom_code = 3'd6;
      7'd 7: rom_code = 3'd5;
      7'd 8: rom_code = 3'd5;
      7'd 9: rom_code = 3'd5;
      7'd10: rom_code = 3'd2;
      7'd11: rom_code = 3'd5;
      7'd12: rom_code = 3'd7;
      7'd13: rom_code = 3'd3;
      7'd14: rom_code = 3'd7;
      7'd15: rom_code = 3'd3;
      7'd17: rom_code = 3'd3;
      7'd18: rom_code = 3'd3;
      7'd19: rom_code = 3'd1;
      7'd20: rom_code = 3'd5;
      7'd21: rom_code = 3'd5;
      7'd23: rom_code = 3'd3;
      7'd24: rom_code = 3'd7;
      7'd25: rom_code = 3'd5;
      7'd26: rom_code = 3'd7;
      7'd27: rom_code = 3'd5;
      7'd28: rom_code = 3'd6;
      7'd29: rom_code = 3'd2;
      7'd30: rom_code = 3'd3;
      7'd31: rom_code = 3'd2;
      7'd32: rom_code = 3'd7;
      7'd33: rom_code = 3'd3;
      7'd35: rom_code = 3'd2;
      7'd36: rom_code = 3'd7;
      7'd37: rom_code = 3'd3;
      7'd40: rom_code = 3'd3;
      7'd41: rom_code = 3'd3;
      7'd42: rom_code = 3'd6;
      7'd43: rom_code = 3'd3;
      7'd45: rom_code = 3'd7;
      7'd46: rom_code = 3'd1;
      7'd47: rom_code = 3'd7;
      7'd48: rom_code = 3'd6;
      7'd50: rom_code = 3'd7;
      7'd51: rom_code = 3'd7;
      7'd52: rom_code = 3'd6;
      7'd53: rom_code = 3'd3;
      7'd54: rom_code = 3'd2;
      7'd55: rom_code = 3'd7;
      7'd56: rom_code = 3'd6;
      7'd57: rom_code = 3'd7;
      7'd58: rom_code = 3'd6;
      7'd59: rom_code = 3'd3;
      7'd60: rom_code = 3'd3;
      7'd61: rom_code = 3'd2;
      7'd62: rom_code = 3'd5;
      7'd64: rom_code = 3'd2;
      7'd65: rom_code = 3'd6;
      7'd66: rom_code = 3'd2;
      7'd67: rom_code = 3'd5;
      7'd68: rom_code = 3'd1;
      7'd69: rom_code = 3'd7;
      7'd70: rom_code = 3'd5;
      7'd72: rom_code = 3'd6;
      7'd74: rom_code = 3'd5;
      7'd76: rom_code = 3'd3;
      7'd77: rom_code = 3'd1;
      7'd78: rom_code = 3'd3;
      7'd79: rom_code = 3'd1;
      default: rom_code = 3'd0;
    endcase
  end
  neat_pot3_nrn u_nrn (
    .mac_clk(mac_clk), .reset(reset), .rom_en(rom_en), .mac_en(mac_en),
    .rom_code(rom_code), .d_sign(d_sign), .d_mag(d_mag), .acc(acc)
  );
endmodule

(* keep_hierarchy *)
module neat_l1_nrn_72 (
  input  wire               mac_clk,
  input  wire               reset,
  input  wire               rom_en,
  input  wire               mac_en,
  input  wire [6:0]         rom_addr,
  input  wire               d_sign,
  input  wire [7:0]         d_mag,
  output wire signed [15:0] acc
);
  reg [2:0] rom_code;
  always @* begin
    case (rom_addr)
      7'd 1: rom_code = 3'd6;
      7'd 3: rom_code = 3'd3;
      7'd 4: rom_code = 3'd3;
      7'd 5: rom_code = 3'd1;
      7'd 6: rom_code = 3'd1;
      7'd 8: rom_code = 3'd6;
      7'd 9: rom_code = 3'd2;
      7'd10: rom_code = 3'd5;
      7'd11: rom_code = 3'd7;
      7'd12: rom_code = 3'd2;
      7'd13: rom_code = 3'd7;
      7'd14: rom_code = 3'd6;
      7'd15: rom_code = 3'd2;
      7'd16: rom_code = 3'd1;
      7'd17: rom_code = 3'd7;
      7'd18: rom_code = 3'd5;
      7'd19: rom_code = 3'd2;
      7'd20: rom_code = 3'd7;
      7'd22: rom_code = 3'd5;
      7'd23: rom_code = 3'd2;
      7'd24: rom_code = 3'd3;
      7'd25: rom_code = 3'd2;
      7'd26: rom_code = 3'd3;
      7'd28: rom_code = 3'd1;
      7'd29: rom_code = 3'd3;
      7'd31: rom_code = 3'd6;
      7'd33: rom_code = 3'd6;
      7'd35: rom_code = 3'd2;
      7'd37: rom_code = 3'd5;
      7'd38: rom_code = 3'd7;
      7'd39: rom_code = 3'd2;
      7'd40: rom_code = 3'd2;
      7'd41: rom_code = 3'd7;
      7'd42: rom_code = 3'd1;
      7'd43: rom_code = 3'd7;
      7'd44: rom_code = 3'd6;
      7'd45: rom_code = 3'd7;
      7'd46: rom_code = 3'd7;
      7'd47: rom_code = 3'd3;
      7'd48: rom_code = 3'd3;
      7'd49: rom_code = 3'd3;
      7'd50: rom_code = 3'd2;
      7'd51: rom_code = 3'd1;
      7'd52: rom_code = 3'd2;
      7'd54: rom_code = 3'd1;
      7'd55: rom_code = 3'd3;
      7'd56: rom_code = 3'd2;
      7'd57: rom_code = 3'd3;
      7'd58: rom_code = 3'd6;
      7'd59: rom_code = 3'd5;
      7'd60: rom_code = 3'd3;
      7'd61: rom_code = 3'd5;
      7'd62: rom_code = 3'd2;
      7'd63: rom_code = 3'd1;
      7'd64: rom_code = 3'd5;
      7'd65: rom_code = 3'd6;
      7'd66: rom_code = 3'd5;
      7'd67: rom_code = 3'd1;
      7'd68: rom_code = 3'd2;
      7'd69: rom_code = 3'd2;
      7'd70: rom_code = 3'd7;
      7'd72: rom_code = 3'd1;
      7'd73: rom_code = 3'd6;
      7'd74: rom_code = 3'd6;
      7'd75: rom_code = 3'd2;
      7'd76: rom_code = 3'd1;
      7'd77: rom_code = 3'd2;
      7'd78: rom_code = 3'd1;
      7'd79: rom_code = 3'd5;
      default: rom_code = 3'd0;
    endcase
  end
  neat_pot3_nrn u_nrn (
    .mac_clk(mac_clk), .reset(reset), .rom_en(rom_en), .mac_en(mac_en),
    .rom_code(rom_code), .d_sign(d_sign), .d_mag(d_mag), .acc(acc)
  );
endmodule

(* keep_hierarchy *)
module neat_l1_nrn_73 (
  input  wire               mac_clk,
  input  wire               reset,
  input  wire               rom_en,
  input  wire               mac_en,
  input  wire [6:0]         rom_addr,
  input  wire               d_sign,
  input  wire [7:0]         d_mag,
  output wire signed [15:0] acc
);
  reg [2:0] rom_code;
  always @* begin
    case (rom_addr)
      7'd 0: rom_code = 3'd6;
      7'd 1: rom_code = 3'd6;
      7'd 2: rom_code = 3'd7;
      7'd 4: rom_code = 3'd5;
      7'd 5: rom_code = 3'd1;
      7'd 6: rom_code = 3'd6;
      7'd 7: rom_code = 3'd7;
      7'd 8: rom_code = 3'd6;
      7'd 9: rom_code = 3'd7;
      7'd10: rom_code = 3'd3;
      7'd11: rom_code = 3'd1;
      7'd12: rom_code = 3'd5;
      7'd13: rom_code = 3'd2;
      7'd14: rom_code = 3'd7;
      7'd15: rom_code = 3'd5;
      7'd17: rom_code = 3'd3;
      7'd20: rom_code = 3'd2;
      7'd21: rom_code = 3'd7;
      7'd23: rom_code = 3'd5;
      7'd26: rom_code = 3'd2;
      7'd27: rom_code = 3'd7;
      7'd28: rom_code = 3'd6;
      7'd29: rom_code = 3'd6;
      7'd30: rom_code = 3'd3;
      7'd31: rom_code = 3'd3;
      7'd32: rom_code = 3'd2;
      7'd33: rom_code = 3'd2;
      7'd34: rom_code = 3'd7;
      7'd35: rom_code = 3'd2;
      7'd37: rom_code = 3'd1;
      7'd38: rom_code = 3'd2;
      7'd39: rom_code = 3'd1;
      7'd40: rom_code = 3'd2;
      7'd41: rom_code = 3'd3;
      7'd44: rom_code = 3'd3;
      7'd45: rom_code = 3'd1;
      7'd46: rom_code = 3'd3;
      7'd47: rom_code = 3'd7;
      7'd48: rom_code = 3'd3;
      7'd50: rom_code = 3'd5;
      7'd52: rom_code = 3'd1;
      7'd53: rom_code = 3'd7;
      7'd55: rom_code = 3'd2;
      7'd56: rom_code = 3'd5;
      7'd58: rom_code = 3'd1;
      7'd59: rom_code = 3'd2;
      7'd60: rom_code = 3'd3;
      7'd61: rom_code = 3'd5;
      7'd63: rom_code = 3'd5;
      7'd64: rom_code = 3'd6;
      7'd66: rom_code = 3'd2;
      7'd67: rom_code = 3'd6;
      7'd68: rom_code = 3'd2;
      7'd70: rom_code = 3'd6;
      7'd71: rom_code = 3'd5;
      7'd73: rom_code = 3'd5;
      7'd74: rom_code = 3'd2;
      7'd75: rom_code = 3'd2;
      7'd76: rom_code = 3'd7;
      7'd77: rom_code = 3'd2;
      7'd78: rom_code = 3'd5;
      7'd79: rom_code = 3'd1;
      default: rom_code = 3'd0;
    endcase
  end
  neat_pot3_nrn u_nrn (
    .mac_clk(mac_clk), .reset(reset), .rom_en(rom_en), .mac_en(mac_en),
    .rom_code(rom_code), .d_sign(d_sign), .d_mag(d_mag), .acc(acc)
  );
endmodule

(* keep_hierarchy *)
module neat_l1_nrn_74 (
  input  wire               mac_clk,
  input  wire               reset,
  input  wire               rom_en,
  input  wire               mac_en,
  input  wire [6:0]         rom_addr,
  input  wire               d_sign,
  input  wire [7:0]         d_mag,
  output wire signed [15:0] acc
);
  reg [2:0] rom_code;
  always @* begin
    case (rom_addr)
      7'd 0: rom_code = 3'd2;
      7'd 2: rom_code = 3'd5;
      7'd 3: rom_code = 3'd1;
      7'd 6: rom_code = 3'd2;
      7'd 7: rom_code = 3'd1;
      7'd 8: rom_code = 3'd6;
      7'd10: rom_code = 3'd2;
      7'd11: rom_code = 3'd1;
      7'd12: rom_code = 3'd5;
      7'd13: rom_code = 3'd6;
      7'd15: rom_code = 3'd2;
      7'd17: rom_code = 3'd1;
      7'd19: rom_code = 3'd6;
      7'd20: rom_code = 3'd1;
      7'd21: rom_code = 3'd2;
      7'd23: rom_code = 3'd6;
      7'd24: rom_code = 3'd5;
      7'd25: rom_code = 3'd7;
      7'd26: rom_code = 3'd1;
      7'd27: rom_code = 3'd6;
      7'd28: rom_code = 3'd7;
      7'd29: rom_code = 3'd7;
      7'd30: rom_code = 3'd2;
      7'd31: rom_code = 3'd6;
      7'd33: rom_code = 3'd6;
      7'd34: rom_code = 3'd5;
      7'd35: rom_code = 3'd2;
      7'd37: rom_code = 3'd1;
      7'd38: rom_code = 3'd2;
      7'd39: rom_code = 3'd5;
      7'd40: rom_code = 3'd2;
      7'd41: rom_code = 3'd1;
      7'd42: rom_code = 3'd6;
      7'd43: rom_code = 3'd6;
      7'd44: rom_code = 3'd2;
      7'd45: rom_code = 3'd6;
      7'd46: rom_code = 3'd7;
      7'd48: rom_code = 3'd2;
      7'd49: rom_code = 3'd5;
      7'd51: rom_code = 3'd1;
      7'd52: rom_code = 3'd1;
      7'd53: rom_code = 3'd1;
      7'd54: rom_code = 3'd5;
      7'd55: rom_code = 3'd2;
      7'd56: rom_code = 3'd7;
      7'd57: rom_code = 3'd6;
      7'd58: rom_code = 3'd7;
      7'd59: rom_code = 3'd3;
      7'd60: rom_code = 3'd6;
      7'd61: rom_code = 3'd6;
      7'd62: rom_code = 3'd6;
      7'd63: rom_code = 3'd5;
      7'd64: rom_code = 3'd7;
      7'd65: rom_code = 3'd2;
      7'd66: rom_code = 3'd6;
      7'd67: rom_code = 3'd1;
      7'd68: rom_code = 3'd2;
      7'd70: rom_code = 3'd5;
      7'd71: rom_code = 3'd5;
      7'd72: rom_code = 3'd2;
      7'd74: rom_code = 3'd5;
      7'd75: rom_code = 3'd5;
      7'd78: rom_code = 3'd7;
      7'd79: rom_code = 3'd2;
      default: rom_code = 3'd0;
    endcase
  end
  neat_pot3_nrn u_nrn (
    .mac_clk(mac_clk), .reset(reset), .rom_en(rom_en), .mac_en(mac_en),
    .rom_code(rom_code), .d_sign(d_sign), .d_mag(d_mag), .acc(acc)
  );
endmodule

(* keep_hierarchy *)
module neat_l1_nrn_75 (
  input  wire               mac_clk,
  input  wire               reset,
  input  wire               rom_en,
  input  wire               mac_en,
  input  wire [6:0]         rom_addr,
  input  wire               d_sign,
  input  wire [7:0]         d_mag,
  output wire signed [15:0] acc
);
  reg [2:0] rom_code;
  always @* begin
    case (rom_addr)
      7'd 0: rom_code = 3'd5;
      7'd 2: rom_code = 3'd7;
      7'd 3: rom_code = 3'd2;
      7'd 4: rom_code = 3'd6;
      7'd 5: rom_code = 3'd5;
      7'd 6: rom_code = 3'd7;
      7'd 7: rom_code = 3'd3;
      7'd 8: rom_code = 3'd1;
      7'd10: rom_code = 3'd2;
      7'd11: rom_code = 3'd6;
      7'd12: rom_code = 3'd2;
      7'd13: rom_code = 3'd1;
      7'd14: rom_code = 3'd6;
      7'd15: rom_code = 3'd1;
      7'd17: rom_code = 3'd2;
      7'd19: rom_code = 3'd1;
      7'd20: rom_code = 3'd5;
      7'd21: rom_code = 3'd5;
      7'd22: rom_code = 3'd3;
      7'd23: rom_code = 3'd6;
      7'd24: rom_code = 3'd5;
      7'd25: rom_code = 3'd7;
      7'd26: rom_code = 3'd1;
      7'd27: rom_code = 3'd5;
      7'd28: rom_code = 3'd5;
      7'd29: rom_code = 3'd7;
      7'd30: rom_code = 3'd5;
      7'd31: rom_code = 3'd6;
      7'd32: rom_code = 3'd2;
      7'd33: rom_code = 3'd2;
      7'd34: rom_code = 3'd5;
      7'd36: rom_code = 3'd2;
      7'd37: rom_code = 3'd2;
      7'd38: rom_code = 3'd3;
      7'd39: rom_code = 3'd6;
      7'd40: rom_code = 3'd3;
      7'd41: rom_code = 3'd3;
      7'd42: rom_code = 3'd2;
      7'd43: rom_code = 3'd7;
      7'd44: rom_code = 3'd6;
      7'd45: rom_code = 3'd1;
      7'd46: rom_code = 3'd3;
      7'd47: rom_code = 3'd6;
      7'd48: rom_code = 3'd6;
      7'd49: rom_code = 3'd7;
      7'd50: rom_code = 3'd7;
      7'd51: rom_code = 3'd6;
      7'd52: rom_code = 3'd5;
      7'd53: rom_code = 3'd5;
      7'd54: rom_code = 3'd7;
      7'd56: rom_code = 3'd7;
      7'd57: rom_code = 3'd5;
      7'd59: rom_code = 3'd2;
      7'd60: rom_code = 3'd5;
      7'd61: rom_code = 3'd6;
      7'd62: rom_code = 3'd6;
      7'd63: rom_code = 3'd5;
      7'd65: rom_code = 3'd1;
      7'd66: rom_code = 3'd5;
      7'd67: rom_code = 3'd1;
      7'd68: rom_code = 3'd3;
      7'd69: rom_code = 3'd1;
      7'd70: rom_code = 3'd1;
      7'd72: rom_code = 3'd2;
      7'd73: rom_code = 3'd1;
      7'd74: rom_code = 3'd2;
      7'd75: rom_code = 3'd2;
      7'd76: rom_code = 3'd5;
      7'd77: rom_code = 3'd2;
      7'd78: rom_code = 3'd6;
      7'd79: rom_code = 3'd2;
      default: rom_code = 3'd0;
    endcase
  end
  neat_pot3_nrn u_nrn (
    .mac_clk(mac_clk), .reset(reset), .rom_en(rom_en), .mac_en(mac_en),
    .rom_code(rom_code), .d_sign(d_sign), .d_mag(d_mag), .acc(acc)
  );
endmodule

(* keep_hierarchy *)
module neat_l1_nrn_76 (
  input  wire               mac_clk,
  input  wire               reset,
  input  wire               rom_en,
  input  wire               mac_en,
  input  wire [6:0]         rom_addr,
  input  wire               d_sign,
  input  wire [7:0]         d_mag,
  output wire signed [15:0] acc
);
  reg [2:0] rom_code;
  always @* begin
    case (rom_addr)
      7'd 0: rom_code = 3'd5;
      7'd 1: rom_code = 3'd7;
      7'd 2: rom_code = 3'd2;
      7'd 3: rom_code = 3'd7;
      7'd 4: rom_code = 3'd7;
      7'd 5: rom_code = 3'd7;
      7'd 6: rom_code = 3'd7;
      7'd 7: rom_code = 3'd5;
      7'd 8: rom_code = 3'd3;
      7'd 9: rom_code = 3'd1;
      7'd11: rom_code = 3'd1;
      7'd12: rom_code = 3'd6;
      7'd13: rom_code = 3'd1;
      7'd14: rom_code = 3'd3;
      7'd15: rom_code = 3'd5;
      7'd16: rom_code = 3'd7;
      7'd18: rom_code = 3'd5;
      7'd19: rom_code = 3'd5;
      7'd20: rom_code = 3'd6;
      7'd22: rom_code = 3'd6;
      7'd23: rom_code = 3'd6;
      7'd24: rom_code = 3'd7;
      7'd25: rom_code = 3'd6;
      7'd26: rom_code = 3'd7;
      7'd27: rom_code = 3'd1;
      7'd28: rom_code = 3'd3;
      7'd29: rom_code = 3'd3;
      7'd30: rom_code = 3'd6;
      7'd31: rom_code = 3'd5;
      7'd32: rom_code = 3'd7;
      7'd33: rom_code = 3'd6;
      7'd36: rom_code = 3'd7;
      7'd37: rom_code = 3'd3;
      7'd38: rom_code = 3'd6;
      7'd40: rom_code = 3'd5;
      7'd41: rom_code = 3'd6;
      7'd42: rom_code = 3'd5;
      7'd44: rom_code = 3'd1;
      7'd45: rom_code = 3'd3;
      7'd46: rom_code = 3'd6;
      7'd48: rom_code = 3'd6;
      7'd50: rom_code = 3'd5;
      7'd54: rom_code = 3'd7;
      7'd55: rom_code = 3'd1;
      7'd57: rom_code = 3'd1;
      7'd59: rom_code = 3'd6;
      7'd60: rom_code = 3'd5;
      7'd61: rom_code = 3'd6;
      7'd62: rom_code = 3'd5;
      7'd63: rom_code = 3'd3;
      7'd64: rom_code = 3'd6;
      7'd65: rom_code = 3'd6;
      7'd67: rom_code = 3'd2;
      7'd68: rom_code = 3'd1;
      7'd69: rom_code = 3'd6;
      7'd70: rom_code = 3'd1;
      7'd72: rom_code = 3'd2;
      7'd74: rom_code = 3'd5;
      7'd75: rom_code = 3'd2;
      7'd76: rom_code = 3'd7;
      7'd77: rom_code = 3'd6;
      7'd78: rom_code = 3'd6;
      default: rom_code = 3'd0;
    endcase
  end
  neat_pot3_nrn u_nrn (
    .mac_clk(mac_clk), .reset(reset), .rom_en(rom_en), .mac_en(mac_en),
    .rom_code(rom_code), .d_sign(d_sign), .d_mag(d_mag), .acc(acc)
  );
endmodule

(* keep_hierarchy *)
module neat_l1_nrn_77 (
  input  wire               mac_clk,
  input  wire               reset,
  input  wire               rom_en,
  input  wire               mac_en,
  input  wire [6:0]         rom_addr,
  input  wire               d_sign,
  input  wire [7:0]         d_mag,
  output wire signed [15:0] acc
);
  reg [2:0] rom_code;
  always @* begin
    case (rom_addr)
      7'd 0: rom_code = 3'd7;
      7'd 1: rom_code = 3'd2;
      7'd 2: rom_code = 3'd5;
      7'd 3: rom_code = 3'd5;
      7'd 4: rom_code = 3'd6;
      7'd 5: rom_code = 3'd1;
      7'd 6: rom_code = 3'd5;
      7'd 7: rom_code = 3'd6;
      7'd 9: rom_code = 3'd5;
      7'd10: rom_code = 3'd6;
      7'd11: rom_code = 3'd6;
      7'd14: rom_code = 3'd1;
      7'd15: rom_code = 3'd5;
      7'd16: rom_code = 3'd6;
      7'd17: rom_code = 3'd5;
      7'd18: rom_code = 3'd5;
      7'd20: rom_code = 3'd1;
      7'd21: rom_code = 3'd1;
      7'd22: rom_code = 3'd2;
      7'd23: rom_code = 3'd7;
      7'd24: rom_code = 3'd7;
      7'd25: rom_code = 3'd3;
      7'd26: rom_code = 3'd3;
      7'd27: rom_code = 3'd1;
      7'd28: rom_code = 3'd2;
      7'd30: rom_code = 3'd6;
      7'd32: rom_code = 3'd7;
      7'd33: rom_code = 3'd2;
      7'd34: rom_code = 3'd5;
      7'd35: rom_code = 3'd6;
      7'd36: rom_code = 3'd6;
      7'd37: rom_code = 3'd3;
      7'd38: rom_code = 3'd2;
      7'd39: rom_code = 3'd6;
      7'd40: rom_code = 3'd6;
      7'd41: rom_code = 3'd1;
      7'd42: rom_code = 3'd3;
      7'd44: rom_code = 3'd6;
      7'd45: rom_code = 3'd3;
      7'd46: rom_code = 3'd1;
      7'd47: rom_code = 3'd3;
      7'd48: rom_code = 3'd2;
      7'd49: rom_code = 3'd1;
      7'd51: rom_code = 3'd3;
      7'd52: rom_code = 3'd7;
      7'd53: rom_code = 3'd2;
      7'd54: rom_code = 3'd7;
      7'd56: rom_code = 3'd1;
      7'd57: rom_code = 3'd3;
      7'd58: rom_code = 3'd3;
      7'd59: rom_code = 3'd5;
      7'd60: rom_code = 3'd1;
      7'd61: rom_code = 3'd6;
      7'd63: rom_code = 3'd2;
      7'd64: rom_code = 3'd2;
      7'd67: rom_code = 3'd5;
      7'd68: rom_code = 3'd6;
      7'd69: rom_code = 3'd5;
      7'd70: rom_code = 3'd5;
      7'd72: rom_code = 3'd5;
      7'd73: rom_code = 3'd2;
      7'd75: rom_code = 3'd1;
      7'd76: rom_code = 3'd1;
      7'd77: rom_code = 3'd2;
      7'd78: rom_code = 3'd6;
      7'd79: rom_code = 3'd1;
      default: rom_code = 3'd0;
    endcase
  end
  neat_pot3_nrn u_nrn (
    .mac_clk(mac_clk), .reset(reset), .rom_en(rom_en), .mac_en(mac_en),
    .rom_code(rom_code), .d_sign(d_sign), .d_mag(d_mag), .acc(acc)
  );
endmodule

(* keep_hierarchy *)
module neat_l1_nrn_78 (
  input  wire               mac_clk,
  input  wire               reset,
  input  wire               rom_en,
  input  wire               mac_en,
  input  wire [6:0]         rom_addr,
  input  wire               d_sign,
  input  wire [7:0]         d_mag,
  output wire signed [15:0] acc
);
  reg [2:0] rom_code;
  always @* begin
    case (rom_addr)
      7'd 0: rom_code = 3'd1;
      7'd 1: rom_code = 3'd6;
      7'd 2: rom_code = 3'd3;
      7'd 3: rom_code = 3'd7;
      7'd 4: rom_code = 3'd7;
      7'd 5: rom_code = 3'd2;
      7'd 6: rom_code = 3'd5;
      7'd 7: rom_code = 3'd5;
      7'd 8: rom_code = 3'd5;
      7'd 9: rom_code = 3'd2;
      7'd10: rom_code = 3'd3;
      7'd11: rom_code = 3'd2;
      7'd12: rom_code = 3'd1;
      7'd13: rom_code = 3'd2;
      7'd14: rom_code = 3'd3;
      7'd16: rom_code = 3'd2;
      7'd17: rom_code = 3'd6;
      7'd19: rom_code = 3'd5;
      7'd20: rom_code = 3'd6;
      7'd21: rom_code = 3'd3;
      7'd22: rom_code = 3'd5;
      7'd23: rom_code = 3'd2;
      7'd25: rom_code = 3'd3;
      7'd26: rom_code = 3'd2;
      7'd27: rom_code = 3'd2;
      7'd28: rom_code = 3'd1;
      7'd29: rom_code = 3'd6;
      7'd31: rom_code = 3'd6;
      7'd32: rom_code = 3'd2;
      7'd33: rom_code = 3'd7;
      7'd34: rom_code = 3'd3;
      7'd35: rom_code = 3'd6;
      7'd36: rom_code = 3'd2;
      7'd37: rom_code = 3'd1;
      7'd38: rom_code = 3'd3;
      7'd39: rom_code = 3'd5;
      7'd40: rom_code = 3'd7;
      7'd41: rom_code = 3'd1;
      7'd42: rom_code = 3'd7;
      7'd44: rom_code = 3'd3;
      7'd46: rom_code = 3'd2;
      7'd47: rom_code = 3'd7;
      7'd48: rom_code = 3'd5;
      7'd49: rom_code = 3'd1;
      7'd50: rom_code = 3'd6;
      7'd51: rom_code = 3'd7;
      7'd53: rom_code = 3'd7;
      7'd54: rom_code = 3'd7;
      7'd55: rom_code = 3'd7;
      7'd58: rom_code = 3'd7;
      7'd59: rom_code = 3'd2;
      7'd60: rom_code = 3'd2;
      7'd61: rom_code = 3'd2;
      7'd62: rom_code = 3'd6;
      7'd63: rom_code = 3'd5;
      7'd64: rom_code = 3'd5;
      7'd65: rom_code = 3'd6;
      7'd67: rom_code = 3'd1;
      7'd68: rom_code = 3'd1;
      7'd69: rom_code = 3'd2;
      7'd70: rom_code = 3'd1;
      7'd71: rom_code = 3'd2;
      7'd72: rom_code = 3'd5;
      7'd73: rom_code = 3'd2;
      7'd74: rom_code = 3'd3;
      7'd75: rom_code = 3'd2;
      7'd76: rom_code = 3'd5;
      7'd77: rom_code = 3'd3;
      7'd79: rom_code = 3'd5;
      default: rom_code = 3'd0;
    endcase
  end
  neat_pot3_nrn u_nrn (
    .mac_clk(mac_clk), .reset(reset), .rom_en(rom_en), .mac_en(mac_en),
    .rom_code(rom_code), .d_sign(d_sign), .d_mag(d_mag), .acc(acc)
  );
endmodule

(* keep_hierarchy *)
module neat_l1_nrn_79 (
  input  wire               mac_clk,
  input  wire               reset,
  input  wire               rom_en,
  input  wire               mac_en,
  input  wire [6:0]         rom_addr,
  input  wire               d_sign,
  input  wire [7:0]         d_mag,
  output wire signed [15:0] acc
);
  reg [2:0] rom_code;
  always @* begin
    case (rom_addr)
      7'd 0: rom_code = 3'd7;
      7'd 1: rom_code = 3'd5;
      7'd 2: rom_code = 3'd6;
      7'd 3: rom_code = 3'd6;
      7'd 4: rom_code = 3'd5;
      7'd 7: rom_code = 3'd6;
      7'd 8: rom_code = 3'd1;
      7'd 9: rom_code = 3'd5;
      7'd10: rom_code = 3'd1;
      7'd11: rom_code = 3'd7;
      7'd12: rom_code = 3'd7;
      7'd13: rom_code = 3'd3;
      7'd16: rom_code = 3'd2;
      7'd17: rom_code = 3'd2;
      7'd18: rom_code = 3'd2;
      7'd19: rom_code = 3'd6;
      7'd20: rom_code = 3'd6;
      7'd21: rom_code = 3'd6;
      7'd22: rom_code = 3'd7;
      7'd23: rom_code = 3'd7;
      7'd24: rom_code = 3'd7;
      7'd25: rom_code = 3'd5;
      7'd26: rom_code = 3'd5;
      7'd28: rom_code = 3'd5;
      7'd29: rom_code = 3'd2;
      7'd30: rom_code = 3'd1;
      7'd31: rom_code = 3'd7;
      7'd32: rom_code = 3'd7;
      7'd34: rom_code = 3'd5;
      7'd35: rom_code = 3'd1;
      7'd36: rom_code = 3'd6;
      7'd37: rom_code = 3'd2;
      7'd38: rom_code = 3'd6;
      7'd39: rom_code = 3'd5;
      7'd40: rom_code = 3'd1;
      7'd41: rom_code = 3'd6;
      7'd42: rom_code = 3'd7;
      7'd43: rom_code = 3'd1;
      7'd44: rom_code = 3'd6;
      7'd45: rom_code = 3'd1;
      7'd46: rom_code = 3'd7;
      7'd47: rom_code = 3'd6;
      7'd48: rom_code = 3'd5;
      7'd49: rom_code = 3'd3;
      7'd51: rom_code = 3'd6;
      7'd52: rom_code = 3'd1;
      7'd53: rom_code = 3'd7;
      7'd55: rom_code = 3'd7;
      7'd56: rom_code = 3'd7;
      7'd57: rom_code = 3'd6;
      7'd58: rom_code = 3'd6;
      7'd59: rom_code = 3'd1;
      7'd60: rom_code = 3'd1;
      7'd61: rom_code = 3'd6;
      7'd63: rom_code = 3'd5;
      7'd64: rom_code = 3'd1;
      7'd65: rom_code = 3'd3;
      7'd67: rom_code = 3'd5;
      7'd68: rom_code = 3'd5;
      7'd70: rom_code = 3'd1;
      7'd72: rom_code = 3'd1;
      7'd73: rom_code = 3'd1;
      7'd74: rom_code = 3'd1;
      7'd75: rom_code = 3'd5;
      7'd77: rom_code = 3'd7;
      7'd78: rom_code = 3'd6;
      7'd79: rom_code = 3'd1;
      default: rom_code = 3'd0;
    endcase
  end
  neat_pot3_nrn u_nrn (
    .mac_clk(mac_clk), .reset(reset), .rom_en(rom_en), .mac_en(mac_en),
    .rom_code(rom_code), .d_sign(d_sign), .d_mag(d_mag), .acc(acc)
  );
endmodule

(* keep_hierarchy *)
module neat_l1_nrn_80 (
  input  wire               mac_clk,
  input  wire               reset,
  input  wire               rom_en,
  input  wire               mac_en,
  input  wire [6:0]         rom_addr,
  input  wire               d_sign,
  input  wire [7:0]         d_mag,
  output wire signed [15:0] acc
);
  reg [2:0] rom_code;
  always @* begin
    case (rom_addr)
      7'd 0: rom_code = 3'd7;
      7'd 1: rom_code = 3'd5;
      7'd 2: rom_code = 3'd5;
      7'd 4: rom_code = 3'd2;
      7'd 5: rom_code = 3'd1;
      7'd 7: rom_code = 3'd7;
      7'd 8: rom_code = 3'd5;
      7'd10: rom_code = 3'd1;
      7'd11: rom_code = 3'd7;
      7'd12: rom_code = 3'd1;
      7'd13: rom_code = 3'd2;
      7'd14: rom_code = 3'd7;
      7'd15: rom_code = 3'd1;
      7'd16: rom_code = 3'd6;
      7'd18: rom_code = 3'd5;
      7'd19: rom_code = 3'd1;
      7'd20: rom_code = 3'd6;
      7'd21: rom_code = 3'd6;
      7'd22: rom_code = 3'd5;
      7'd23: rom_code = 3'd6;
      7'd24: rom_code = 3'd2;
      7'd25: rom_code = 3'd7;
      7'd26: rom_code = 3'd5;
      7'd29: rom_code = 3'd3;
      7'd30: rom_code = 3'd3;
      7'd31: rom_code = 3'd2;
      7'd32: rom_code = 3'd1;
      7'd33: rom_code = 3'd3;
      7'd34: rom_code = 3'd5;
      7'd35: rom_code = 3'd1;
      7'd36: rom_code = 3'd2;
      7'd37: rom_code = 3'd3;
      7'd38: rom_code = 3'd2;
      7'd39: rom_code = 3'd1;
      7'd40: rom_code = 3'd3;
      7'd41: rom_code = 3'd2;
      7'd43: rom_code = 3'd2;
      7'd44: rom_code = 3'd7;
      7'd45: rom_code = 3'd7;
      7'd46: rom_code = 3'd3;
      7'd47: rom_code = 3'd5;
      7'd49: rom_code = 3'd3;
      7'd50: rom_code = 3'd6;
      7'd51: rom_code = 3'd6;
      7'd53: rom_code = 3'd6;
      7'd54: rom_code = 3'd1;
      7'd55: rom_code = 3'd7;
      7'd56: rom_code = 3'd6;
      7'd57: rom_code = 3'd2;
      7'd58: rom_code = 3'd6;
      7'd59: rom_code = 3'd2;
      7'd60: rom_code = 3'd1;
      7'd61: rom_code = 3'd1;
      7'd62: rom_code = 3'd2;
      7'd64: rom_code = 3'd1;
      7'd65: rom_code = 3'd5;
      7'd66: rom_code = 3'd5;
      7'd67: rom_code = 3'd6;
      7'd70: rom_code = 3'd1;
      7'd73: rom_code = 3'd6;
      7'd74: rom_code = 3'd2;
      7'd76: rom_code = 3'd2;
      7'd77: rom_code = 3'd5;
      7'd78: rom_code = 3'd2;
      7'd79: rom_code = 3'd2;
      default: rom_code = 3'd0;
    endcase
  end
  neat_pot3_nrn u_nrn (
    .mac_clk(mac_clk), .reset(reset), .rom_en(rom_en), .mac_en(mac_en),
    .rom_code(rom_code), .d_sign(d_sign), .d_mag(d_mag), .acc(acc)
  );
endmodule

(* keep_hierarchy *)
module neat_l1_nrn_81 (
  input  wire               mac_clk,
  input  wire               reset,
  input  wire               rom_en,
  input  wire               mac_en,
  input  wire [6:0]         rom_addr,
  input  wire               d_sign,
  input  wire [7:0]         d_mag,
  output wire signed [15:0] acc
);
  reg [2:0] rom_code;
  always @* begin
    case (rom_addr)
      7'd 0: rom_code = 3'd2;
      7'd 1: rom_code = 3'd3;
      7'd 2: rom_code = 3'd6;
      7'd 3: rom_code = 3'd2;
      7'd 5: rom_code = 3'd6;
      7'd 6: rom_code = 3'd3;
      7'd 8: rom_code = 3'd1;
      7'd 9: rom_code = 3'd3;
      7'd10: rom_code = 3'd6;
      7'd11: rom_code = 3'd5;
      7'd12: rom_code = 3'd2;
      7'd13: rom_code = 3'd1;
      7'd14: rom_code = 3'd5;
      7'd15: rom_code = 3'd5;
      7'd16: rom_code = 3'd6;
      7'd17: rom_code = 3'd7;
      7'd19: rom_code = 3'd2;
      7'd21: rom_code = 3'd2;
      7'd22: rom_code = 3'd6;
      7'd23: rom_code = 3'd7;
      7'd24: rom_code = 3'd3;
      7'd25: rom_code = 3'd6;
      7'd28: rom_code = 3'd3;
      7'd30: rom_code = 3'd5;
      7'd31: rom_code = 3'd2;
      7'd32: rom_code = 3'd3;
      7'd33: rom_code = 3'd5;
      7'd34: rom_code = 3'd7;
      7'd35: rom_code = 3'd1;
      7'd36: rom_code = 3'd1;
      7'd37: rom_code = 3'd1;
      7'd38: rom_code = 3'd5;
      7'd39: rom_code = 3'd1;
      7'd40: rom_code = 3'd7;
      7'd41: rom_code = 3'd6;
      7'd43: rom_code = 3'd7;
      7'd45: rom_code = 3'd6;
      7'd46: rom_code = 3'd2;
      7'd47: rom_code = 3'd2;
      7'd48: rom_code = 3'd3;
      7'd49: rom_code = 3'd1;
      7'd50: rom_code = 3'd2;
      7'd51: rom_code = 3'd2;
      7'd52: rom_code = 3'd3;
      7'd53: rom_code = 3'd3;
      7'd55: rom_code = 3'd1;
      7'd56: rom_code = 3'd2;
      7'd57: rom_code = 3'd1;
      7'd58: rom_code = 3'd6;
      7'd59: rom_code = 3'd5;
      7'd60: rom_code = 3'd6;
      7'd61: rom_code = 3'd1;
      7'd62: rom_code = 3'd2;
      7'd63: rom_code = 3'd5;
      7'd65: rom_code = 3'd1;
      7'd66: rom_code = 3'd2;
      7'd67: rom_code = 3'd2;
      7'd68: rom_code = 3'd1;
      7'd69: rom_code = 3'd1;
      7'd71: rom_code = 3'd2;
      7'd72: rom_code = 3'd1;
      7'd73: rom_code = 3'd6;
      7'd74: rom_code = 3'd1;
      7'd75: rom_code = 3'd5;
      7'd76: rom_code = 3'd5;
      7'd77: rom_code = 3'd1;
      7'd78: rom_code = 3'd3;
      7'd79: rom_code = 3'd6;
      default: rom_code = 3'd0;
    endcase
  end
  neat_pot3_nrn u_nrn (
    .mac_clk(mac_clk), .reset(reset), .rom_en(rom_en), .mac_en(mac_en),
    .rom_code(rom_code), .d_sign(d_sign), .d_mag(d_mag), .acc(acc)
  );
endmodule

(* keep_hierarchy *)
module neat_l1_nrn_82 (
  input  wire               mac_clk,
  input  wire               reset,
  input  wire               rom_en,
  input  wire               mac_en,
  input  wire [6:0]         rom_addr,
  input  wire               d_sign,
  input  wire [7:0]         d_mag,
  output wire signed [15:0] acc
);
  reg [2:0] rom_code;
  always @* begin
    case (rom_addr)
      7'd 0: rom_code = 3'd7;
      7'd 1: rom_code = 3'd6;
      7'd 2: rom_code = 3'd3;
      7'd 3: rom_code = 3'd7;
      7'd 5: rom_code = 3'd7;
      7'd 6: rom_code = 3'd6;
      7'd 7: rom_code = 3'd7;
      7'd 8: rom_code = 3'd2;
      7'd 9: rom_code = 3'd7;
      7'd10: rom_code = 3'd2;
      7'd11: rom_code = 3'd3;
      7'd13: rom_code = 3'd3;
      7'd14: rom_code = 3'd3;
      7'd15: rom_code = 3'd3;
      7'd16: rom_code = 3'd1;
      7'd17: rom_code = 3'd7;
      7'd18: rom_code = 3'd3;
      7'd19: rom_code = 3'd1;
      7'd20: rom_code = 3'd1;
      7'd21: rom_code = 3'd2;
      7'd22: rom_code = 3'd5;
      7'd23: rom_code = 3'd7;
      7'd24: rom_code = 3'd7;
      7'd25: rom_code = 3'd7;
      7'd26: rom_code = 3'd6;
      7'd27: rom_code = 3'd7;
      7'd28: rom_code = 3'd1;
      7'd29: rom_code = 3'd3;
      7'd30: rom_code = 3'd1;
      7'd31: rom_code = 3'd1;
      7'd32: rom_code = 3'd7;
      7'd33: rom_code = 3'd5;
      7'd34: rom_code = 3'd3;
      7'd36: rom_code = 3'd6;
      7'd37: rom_code = 3'd7;
      7'd38: rom_code = 3'd3;
      7'd39: rom_code = 3'd3;
      7'd40: rom_code = 3'd6;
      7'd42: rom_code = 3'd7;
      7'd45: rom_code = 3'd2;
      7'd46: rom_code = 3'd2;
      7'd47: rom_code = 3'd3;
      7'd48: rom_code = 3'd1;
      7'd49: rom_code = 3'd3;
      7'd50: rom_code = 3'd5;
      7'd52: rom_code = 3'd6;
      7'd53: rom_code = 3'd2;
      7'd54: rom_code = 3'd6;
      7'd55: rom_code = 3'd6;
      7'd56: rom_code = 3'd7;
      7'd58: rom_code = 3'd7;
      7'd59: rom_code = 3'd3;
      7'd61: rom_code = 3'd1;
      7'd62: rom_code = 3'd7;
      7'd63: rom_code = 3'd7;
      7'd64: rom_code = 3'd1;
      7'd66: rom_code = 3'd3;
      7'd67: rom_code = 3'd5;
      7'd68: rom_code = 3'd2;
      7'd69: rom_code = 3'd3;
      7'd71: rom_code = 3'd6;
      7'd72: rom_code = 3'd7;
      7'd73: rom_code = 3'd5;
      7'd74: rom_code = 3'd5;
      7'd75: rom_code = 3'd5;
      7'd76: rom_code = 3'd6;
      7'd77: rom_code = 3'd5;
      7'd79: rom_code = 3'd2;
      default: rom_code = 3'd0;
    endcase
  end
  neat_pot3_nrn u_nrn (
    .mac_clk(mac_clk), .reset(reset), .rom_en(rom_en), .mac_en(mac_en),
    .rom_code(rom_code), .d_sign(d_sign), .d_mag(d_mag), .acc(acc)
  );
endmodule

(* keep_hierarchy *)
module neat_l1_nrn_83 (
  input  wire               mac_clk,
  input  wire               reset,
  input  wire               rom_en,
  input  wire               mac_en,
  input  wire [6:0]         rom_addr,
  input  wire               d_sign,
  input  wire [7:0]         d_mag,
  output wire signed [15:0] acc
);
  reg [2:0] rom_code;
  always @* begin
    case (rom_addr)
      7'd 0: rom_code = 3'd7;
      7'd 1: rom_code = 3'd1;
      7'd 2: rom_code = 3'd5;
      7'd 4: rom_code = 3'd1;
      7'd 5: rom_code = 3'd6;
      7'd 7: rom_code = 3'd1;
      7'd 8: rom_code = 3'd6;
      7'd 9: rom_code = 3'd1;
      7'd10: rom_code = 3'd1;
      7'd11: rom_code = 3'd3;
      7'd12: rom_code = 3'd7;
      7'd15: rom_code = 3'd1;
      7'd17: rom_code = 3'd5;
      7'd18: rom_code = 3'd6;
      7'd19: rom_code = 3'd6;
      7'd20: rom_code = 3'd5;
      7'd21: rom_code = 3'd5;
      7'd22: rom_code = 3'd5;
      7'd24: rom_code = 3'd1;
      7'd25: rom_code = 3'd1;
      7'd27: rom_code = 3'd6;
      7'd28: rom_code = 3'd5;
      7'd29: rom_code = 3'd6;
      7'd30: rom_code = 3'd3;
      7'd31: rom_code = 3'd2;
      7'd34: rom_code = 3'd3;
      7'd36: rom_code = 3'd1;
      7'd37: rom_code = 3'd7;
      7'd38: rom_code = 3'd6;
      7'd40: rom_code = 3'd1;
      7'd42: rom_code = 3'd6;
      7'd44: rom_code = 3'd6;
      7'd46: rom_code = 3'd6;
      7'd47: rom_code = 3'd1;
      7'd48: rom_code = 3'd3;
      7'd49: rom_code = 3'd6;
      7'd50: rom_code = 3'd5;
      7'd51: rom_code = 3'd6;
      7'd52: rom_code = 3'd6;
      7'd53: rom_code = 3'd2;
      7'd55: rom_code = 3'd1;
      7'd56: rom_code = 3'd2;
      7'd57: rom_code = 3'd6;
      7'd58: rom_code = 3'd6;
      7'd59: rom_code = 3'd2;
      7'd60: rom_code = 3'd5;
      7'd61: rom_code = 3'd5;
      7'd62: rom_code = 3'd2;
      7'd63: rom_code = 3'd5;
      7'd64: rom_code = 3'd5;
      7'd65: rom_code = 3'd5;
      7'd66: rom_code = 3'd5;
      7'd67: rom_code = 3'd5;
      7'd68: rom_code = 3'd6;
      7'd69: rom_code = 3'd5;
      7'd70: rom_code = 3'd6;
      7'd71: rom_code = 3'd5;
      7'd72: rom_code = 3'd5;
      7'd73: rom_code = 3'd1;
      7'd74: rom_code = 3'd5;
      7'd75: rom_code = 3'd6;
      7'd77: rom_code = 3'd1;
      7'd78: rom_code = 3'd1;
      default: rom_code = 3'd0;
    endcase
  end
  neat_pot3_nrn u_nrn (
    .mac_clk(mac_clk), .reset(reset), .rom_en(rom_en), .mac_en(mac_en),
    .rom_code(rom_code), .d_sign(d_sign), .d_mag(d_mag), .acc(acc)
  );
endmodule

(* keep_hierarchy *)
module neat_l1_nrn_84 (
  input  wire               mac_clk,
  input  wire               reset,
  input  wire               rom_en,
  input  wire               mac_en,
  input  wire [6:0]         rom_addr,
  input  wire               d_sign,
  input  wire [7:0]         d_mag,
  output wire signed [15:0] acc
);
  reg [2:0] rom_code;
  always @* begin
    case (rom_addr)
      7'd 0: rom_code = 3'd1;
      7'd 1: rom_code = 3'd3;
      7'd 2: rom_code = 3'd1;
      7'd 3: rom_code = 3'd2;
      7'd 4: rom_code = 3'd3;
      7'd 5: rom_code = 3'd5;
      7'd 7: rom_code = 3'd1;
      7'd 8: rom_code = 3'd2;
      7'd 9: rom_code = 3'd2;
      7'd10: rom_code = 3'd6;
      7'd11: rom_code = 3'd2;
      7'd14: rom_code = 3'd7;
      7'd16: rom_code = 3'd6;
      7'd18: rom_code = 3'd5;
      7'd19: rom_code = 3'd3;
      7'd20: rom_code = 3'd2;
      7'd21: rom_code = 3'd3;
      7'd22: rom_code = 3'd6;
      7'd23: rom_code = 3'd2;
      7'd24: rom_code = 3'd3;
      7'd25: rom_code = 3'd6;
      7'd26: rom_code = 3'd5;
      7'd27: rom_code = 3'd1;
      7'd28: rom_code = 3'd2;
      7'd29: rom_code = 3'd1;
      7'd31: rom_code = 3'd2;
      7'd32: rom_code = 3'd2;
      7'd33: rom_code = 3'd2;
      7'd34: rom_code = 3'd7;
      7'd35: rom_code = 3'd6;
      7'd36: rom_code = 3'd5;
      7'd37: rom_code = 3'd1;
      7'd38: rom_code = 3'd7;
      7'd39: rom_code = 3'd3;
      7'd41: rom_code = 3'd6;
      7'd42: rom_code = 3'd3;
      7'd43: rom_code = 3'd7;
      7'd44: rom_code = 3'd7;
      7'd45: rom_code = 3'd5;
      7'd46: rom_code = 3'd5;
      7'd47: rom_code = 3'd7;
      7'd48: rom_code = 3'd6;
      7'd49: rom_code = 3'd1;
      7'd51: rom_code = 3'd1;
      7'd52: rom_code = 3'd3;
      7'd53: rom_code = 3'd3;
      7'd54: rom_code = 3'd2;
      7'd55: rom_code = 3'd1;
      7'd57: rom_code = 3'd6;
      7'd58: rom_code = 3'd7;
      7'd59: rom_code = 3'd7;
      7'd60: rom_code = 3'd5;
      7'd62: rom_code = 3'd1;
      7'd65: rom_code = 3'd2;
      7'd66: rom_code = 3'd2;
      7'd67: rom_code = 3'd5;
      7'd68: rom_code = 3'd6;
      7'd69: rom_code = 3'd5;
      7'd70: rom_code = 3'd5;
      7'd72: rom_code = 3'd1;
      7'd75: rom_code = 3'd1;
      7'd77: rom_code = 3'd1;
      7'd78: rom_code = 3'd6;
      7'd79: rom_code = 3'd5;
      default: rom_code = 3'd0;
    endcase
  end
  neat_pot3_nrn u_nrn (
    .mac_clk(mac_clk), .reset(reset), .rom_en(rom_en), .mac_en(mac_en),
    .rom_code(rom_code), .d_sign(d_sign), .d_mag(d_mag), .acc(acc)
  );
endmodule

(* keep_hierarchy *)
module neat_l1_nrn_85 (
  input  wire               mac_clk,
  input  wire               reset,
  input  wire               rom_en,
  input  wire               mac_en,
  input  wire [6:0]         rom_addr,
  input  wire               d_sign,
  input  wire [7:0]         d_mag,
  output wire signed [15:0] acc
);
  reg [2:0] rom_code;
  always @* begin
    case (rom_addr)
      7'd 0: rom_code = 3'd2;
      7'd 1: rom_code = 3'd1;
      7'd 2: rom_code = 3'd6;
      7'd 3: rom_code = 3'd7;
      7'd 4: rom_code = 3'd2;
      7'd 5: rom_code = 3'd2;
      7'd 6: rom_code = 3'd3;
      7'd 8: rom_code = 3'd2;
      7'd 9: rom_code = 3'd1;
      7'd12: rom_code = 3'd6;
      7'd13: rom_code = 3'd5;
      7'd14: rom_code = 3'd2;
      7'd15: rom_code = 3'd2;
      7'd18: rom_code = 3'd5;
      7'd19: rom_code = 3'd6;
      7'd20: rom_code = 3'd1;
      7'd21: rom_code = 3'd7;
      7'd23: rom_code = 3'd6;
      7'd24: rom_code = 3'd3;
      7'd25: rom_code = 3'd6;
      7'd26: rom_code = 3'd5;
      7'd28: rom_code = 3'd3;
      7'd29: rom_code = 3'd1;
      7'd30: rom_code = 3'd2;
      7'd31: rom_code = 3'd2;
      7'd32: rom_code = 3'd2;
      7'd33: rom_code = 3'd2;
      7'd34: rom_code = 3'd1;
      7'd35: rom_code = 3'd2;
      7'd36: rom_code = 3'd2;
      7'd37: rom_code = 3'd2;
      7'd38: rom_code = 3'd1;
      7'd39: rom_code = 3'd2;
      7'd41: rom_code = 3'd7;
      7'd42: rom_code = 3'd6;
      7'd43: rom_code = 3'd5;
      7'd44: rom_code = 3'd7;
      7'd46: rom_code = 3'd7;
      7'd48: rom_code = 3'd1;
      7'd49: rom_code = 3'd3;
      7'd50: rom_code = 3'd2;
      7'd51: rom_code = 3'd5;
      7'd52: rom_code = 3'd2;
      7'd55: rom_code = 3'd6;
      7'd57: rom_code = 3'd2;
      7'd58: rom_code = 3'd7;
      7'd59: rom_code = 3'd3;
      7'd62: rom_code = 3'd3;
      7'd63: rom_code = 3'd2;
      7'd64: rom_code = 3'd6;
      7'd66: rom_code = 3'd2;
      7'd67: rom_code = 3'd6;
      7'd68: rom_code = 3'd2;
      7'd69: rom_code = 3'd6;
      7'd70: rom_code = 3'd7;
      7'd71: rom_code = 3'd6;
      7'd73: rom_code = 3'd5;
      7'd74: rom_code = 3'd2;
      7'd75: rom_code = 3'd7;
      7'd76: rom_code = 3'd1;
      7'd77: rom_code = 3'd1;
      7'd78: rom_code = 3'd1;
      7'd79: rom_code = 3'd5;
      default: rom_code = 3'd0;
    endcase
  end
  neat_pot3_nrn u_nrn (
    .mac_clk(mac_clk), .reset(reset), .rom_en(rom_en), .mac_en(mac_en),
    .rom_code(rom_code), .d_sign(d_sign), .d_mag(d_mag), .acc(acc)
  );
endmodule

(* keep_hierarchy *)
module neat_l1_nrn_86 (
  input  wire               mac_clk,
  input  wire               reset,
  input  wire               rom_en,
  input  wire               mac_en,
  input  wire [6:0]         rom_addr,
  input  wire               d_sign,
  input  wire [7:0]         d_mag,
  output wire signed [15:0] acc
);
  reg [2:0] rom_code;
  always @* begin
    case (rom_addr)
      7'd 0: rom_code = 3'd6;
      7'd 1: rom_code = 3'd1;
      7'd 2: rom_code = 3'd3;
      7'd 3: rom_code = 3'd1;
      7'd 4: rom_code = 3'd2;
      7'd 5: rom_code = 3'd2;
      7'd 6: rom_code = 3'd6;
      7'd 7: rom_code = 3'd5;
      7'd 8: rom_code = 3'd7;
      7'd12: rom_code = 3'd6;
      7'd13: rom_code = 3'd6;
      7'd14: rom_code = 3'd5;
      7'd15: rom_code = 3'd1;
      7'd16: rom_code = 3'd3;
      7'd17: rom_code = 3'd2;
      7'd18: rom_code = 3'd3;
      7'd19: rom_code = 3'd5;
      7'd21: rom_code = 3'd1;
      7'd22: rom_code = 3'd2;
      7'd23: rom_code = 3'd1;
      7'd24: rom_code = 3'd3;
      7'd25: rom_code = 3'd2;
      7'd26: rom_code = 3'd2;
      7'd27: rom_code = 3'd7;
      7'd28: rom_code = 3'd7;
      7'd29: rom_code = 3'd5;
      7'd30: rom_code = 3'd2;
      7'd31: rom_code = 3'd3;
      7'd32: rom_code = 3'd1;
      7'd33: rom_code = 3'd1;
      7'd34: rom_code = 3'd6;
      7'd36: rom_code = 3'd3;
      7'd37: rom_code = 3'd2;
      7'd38: rom_code = 3'd3;
      7'd40: rom_code = 3'd2;
      7'd43: rom_code = 3'd5;
      7'd44: rom_code = 3'd3;
      7'd45: rom_code = 3'd2;
      7'd46: rom_code = 3'd3;
      7'd47: rom_code = 3'd6;
      7'd48: rom_code = 3'd2;
      7'd49: rom_code = 3'd6;
      7'd50: rom_code = 3'd7;
      7'd52: rom_code = 3'd5;
      7'd53: rom_code = 3'd6;
      7'd54: rom_code = 3'd3;
      7'd55: rom_code = 3'd3;
      7'd56: rom_code = 3'd2;
      7'd58: rom_code = 3'd5;
      7'd60: rom_code = 3'd2;
      7'd61: rom_code = 3'd5;
      7'd63: rom_code = 3'd5;
      7'd64: rom_code = 3'd5;
      7'd65: rom_code = 3'd6;
      7'd66: rom_code = 3'd3;
      7'd68: rom_code = 3'd2;
      7'd69: rom_code = 3'd1;
      7'd70: rom_code = 3'd5;
      7'd71: rom_code = 3'd6;
      7'd72: rom_code = 3'd7;
      7'd73: rom_code = 3'd2;
      7'd74: rom_code = 3'd1;
      7'd75: rom_code = 3'd1;
      7'd76: rom_code = 3'd5;
      7'd79: rom_code = 3'd1;
      default: rom_code = 3'd0;
    endcase
  end
  neat_pot3_nrn u_nrn (
    .mac_clk(mac_clk), .reset(reset), .rom_en(rom_en), .mac_en(mac_en),
    .rom_code(rom_code), .d_sign(d_sign), .d_mag(d_mag), .acc(acc)
  );
endmodule

(* keep_hierarchy *)
module neat_l1_nrn_87 (
  input  wire               mac_clk,
  input  wire               reset,
  input  wire               rom_en,
  input  wire               mac_en,
  input  wire [6:0]         rom_addr,
  input  wire               d_sign,
  input  wire [7:0]         d_mag,
  output wire signed [15:0] acc
);
  reg [2:0] rom_code;
  always @* begin
    case (rom_addr)
      7'd 0: rom_code = 3'd5;
      7'd 1: rom_code = 3'd7;
      7'd 2: rom_code = 3'd3;
      7'd 3: rom_code = 3'd2;
      7'd 4: rom_code = 3'd7;
      7'd 5: rom_code = 3'd6;
      7'd 6: rom_code = 3'd7;
      7'd 7: rom_code = 3'd5;
      7'd 8: rom_code = 3'd7;
      7'd 9: rom_code = 3'd2;
      7'd10: rom_code = 3'd2;
      7'd11: rom_code = 3'd1;
      7'd12: rom_code = 3'd3;
      7'd13: rom_code = 3'd6;
      7'd14: rom_code = 3'd5;
      7'd15: rom_code = 3'd5;
      7'd16: rom_code = 3'd5;
      7'd17: rom_code = 3'd5;
      7'd19: rom_code = 3'd7;
      7'd20: rom_code = 3'd1;
      7'd21: rom_code = 3'd6;
      7'd22: rom_code = 3'd3;
      7'd23: rom_code = 3'd1;
      7'd24: rom_code = 3'd5;
      7'd25: rom_code = 3'd5;
      7'd27: rom_code = 3'd3;
      7'd28: rom_code = 3'd6;
      7'd30: rom_code = 3'd6;
      7'd31: rom_code = 3'd2;
      7'd33: rom_code = 3'd6;
      7'd35: rom_code = 3'd5;
      7'd36: rom_code = 3'd1;
      7'd37: rom_code = 3'd2;
      7'd38: rom_code = 3'd2;
      7'd39: rom_code = 3'd6;
      7'd41: rom_code = 3'd1;
      7'd43: rom_code = 3'd2;
      7'd44: rom_code = 3'd3;
      7'd45: rom_code = 3'd5;
      7'd46: rom_code = 3'd1;
      7'd47: rom_code = 3'd2;
      7'd50: rom_code = 3'd6;
      7'd51: rom_code = 3'd5;
      7'd52: rom_code = 3'd7;
      7'd53: rom_code = 3'd2;
      7'd54: rom_code = 3'd6;
      7'd55: rom_code = 3'd7;
      7'd56: rom_code = 3'd1;
      7'd57: rom_code = 3'd5;
      7'd58: rom_code = 3'd1;
      7'd59: rom_code = 3'd3;
      7'd60: rom_code = 3'd1;
      7'd61: rom_code = 3'd1;
      7'd62: rom_code = 3'd6;
      7'd63: rom_code = 3'd5;
      7'd64: rom_code = 3'd5;
      7'd65: rom_code = 3'd5;
      7'd66: rom_code = 3'd6;
      7'd67: rom_code = 3'd7;
      7'd69: rom_code = 3'd1;
      7'd70: rom_code = 3'd5;
      7'd74: rom_code = 3'd1;
      7'd75: rom_code = 3'd5;
      7'd76: rom_code = 3'd5;
      7'd77: rom_code = 3'd7;
      7'd79: rom_code = 3'd2;
      default: rom_code = 3'd0;
    endcase
  end
  neat_pot3_nrn u_nrn (
    .mac_clk(mac_clk), .reset(reset), .rom_en(rom_en), .mac_en(mac_en),
    .rom_code(rom_code), .d_sign(d_sign), .d_mag(d_mag), .acc(acc)
  );
endmodule

(* keep_hierarchy *)
module neat_l1_nrn_88 (
  input  wire               mac_clk,
  input  wire               reset,
  input  wire               rom_en,
  input  wire               mac_en,
  input  wire [6:0]         rom_addr,
  input  wire               d_sign,
  input  wire [7:0]         d_mag,
  output wire signed [15:0] acc
);
  reg [2:0] rom_code;
  always @* begin
    case (rom_addr)
      7'd 0: rom_code = 3'd7;
      7'd 1: rom_code = 3'd2;
      7'd 2: rom_code = 3'd3;
      7'd 3: rom_code = 3'd6;
      7'd 4: rom_code = 3'd5;
      7'd 5: rom_code = 3'd7;
      7'd 6: rom_code = 3'd6;
      7'd 7: rom_code = 3'd6;
      7'd 8: rom_code = 3'd2;
      7'd 9: rom_code = 3'd7;
      7'd11: rom_code = 3'd5;
      7'd13: rom_code = 3'd6;
      7'd14: rom_code = 3'd6;
      7'd17: rom_code = 3'd1;
      7'd18: rom_code = 3'd1;
      7'd19: rom_code = 3'd3;
      7'd20: rom_code = 3'd6;
      7'd21: rom_code = 3'd2;
      7'd22: rom_code = 3'd2;
      7'd24: rom_code = 3'd6;
      7'd26: rom_code = 3'd6;
      7'd28: rom_code = 3'd3;
      7'd29: rom_code = 3'd6;
      7'd30: rom_code = 3'd2;
      7'd31: rom_code = 3'd7;
      7'd34: rom_code = 3'd6;
      7'd35: rom_code = 3'd1;
      7'd36: rom_code = 3'd1;
      7'd39: rom_code = 3'd3;
      7'd40: rom_code = 3'd5;
      7'd41: rom_code = 3'd6;
      7'd42: rom_code = 3'd6;
      7'd43: rom_code = 3'd7;
      7'd44: rom_code = 3'd5;
      7'd45: rom_code = 3'd2;
      7'd46: rom_code = 3'd6;
      7'd47: rom_code = 3'd2;
      7'd48: rom_code = 3'd2;
      7'd49: rom_code = 3'd1;
      7'd50: rom_code = 3'd2;
      7'd51: rom_code = 3'd2;
      7'd52: rom_code = 3'd5;
      7'd53: rom_code = 3'd2;
      7'd54: rom_code = 3'd2;
      7'd55: rom_code = 3'd3;
      7'd56: rom_code = 3'd6;
      7'd57: rom_code = 3'd7;
      7'd58: rom_code = 3'd6;
      7'd59: rom_code = 3'd1;
      7'd60: rom_code = 3'd6;
      7'd62: rom_code = 3'd7;
      7'd63: rom_code = 3'd6;
      7'd64: rom_code = 3'd5;
      7'd65: rom_code = 3'd3;
      7'd66: rom_code = 3'd1;
      7'd68: rom_code = 3'd6;
      7'd70: rom_code = 3'd5;
      7'd71: rom_code = 3'd7;
      7'd72: rom_code = 3'd3;
      7'd73: rom_code = 3'd5;
      7'd75: rom_code = 3'd7;
      7'd76: rom_code = 3'd1;
      7'd77: rom_code = 3'd5;
      7'd78: rom_code = 3'd7;
      7'd79: rom_code = 3'd3;
      default: rom_code = 3'd0;
    endcase
  end
  neat_pot3_nrn u_nrn (
    .mac_clk(mac_clk), .reset(reset), .rom_en(rom_en), .mac_en(mac_en),
    .rom_code(rom_code), .d_sign(d_sign), .d_mag(d_mag), .acc(acc)
  );
endmodule

(* keep_hierarchy *)
module neat_l1_nrn_89 (
  input  wire               mac_clk,
  input  wire               reset,
  input  wire               rom_en,
  input  wire               mac_en,
  input  wire [6:0]         rom_addr,
  input  wire               d_sign,
  input  wire [7:0]         d_mag,
  output wire signed [15:0] acc
);
  reg [2:0] rom_code;
  always @* begin
    case (rom_addr)
      7'd 0: rom_code = 3'd2;
      7'd 1: rom_code = 3'd1;
      7'd 2: rom_code = 3'd6;
      7'd 3: rom_code = 3'd1;
      7'd 4: rom_code = 3'd1;
      7'd 6: rom_code = 3'd1;
      7'd 7: rom_code = 3'd1;
      7'd 8: rom_code = 3'd1;
      7'd10: rom_code = 3'd2;
      7'd11: rom_code = 3'd5;
      7'd12: rom_code = 3'd2;
      7'd13: rom_code = 3'd2;
      7'd14: rom_code = 3'd7;
      7'd16: rom_code = 3'd7;
      7'd17: rom_code = 3'd1;
      7'd18: rom_code = 3'd6;
      7'd19: rom_code = 3'd5;
      7'd20: rom_code = 3'd1;
      7'd22: rom_code = 3'd2;
      7'd23: rom_code = 3'd6;
      7'd24: rom_code = 3'd1;
      7'd25: rom_code = 3'd7;
      7'd26: rom_code = 3'd5;
      7'd27: rom_code = 3'd1;
      7'd28: rom_code = 3'd2;
      7'd29: rom_code = 3'd7;
      7'd30: rom_code = 3'd5;
      7'd31: rom_code = 3'd1;
      7'd32: rom_code = 3'd2;
      7'd33: rom_code = 3'd2;
      7'd35: rom_code = 3'd1;
      7'd36: rom_code = 3'd5;
      7'd38: rom_code = 3'd3;
      7'd39: rom_code = 3'd6;
      7'd40: rom_code = 3'd1;
      7'd41: rom_code = 3'd1;
      7'd42: rom_code = 3'd3;
      7'd43: rom_code = 3'd7;
      7'd44: rom_code = 3'd6;
      7'd45: rom_code = 3'd6;
      7'd46: rom_code = 3'd1;
      7'd48: rom_code = 3'd2;
      7'd49: rom_code = 3'd6;
      7'd50: rom_code = 3'd7;
      7'd52: rom_code = 3'd7;
      7'd54: rom_code = 3'd6;
      7'd55: rom_code = 3'd5;
      7'd56: rom_code = 3'd6;
      7'd57: rom_code = 3'd2;
      7'd59: rom_code = 3'd2;
      7'd60: rom_code = 3'd6;
      7'd61: rom_code = 3'd5;
      7'd62: rom_code = 3'd5;
      7'd63: rom_code = 3'd1;
      7'd64: rom_code = 3'd6;
      7'd65: rom_code = 3'd2;
      7'd66: rom_code = 3'd5;
      7'd68: rom_code = 3'd5;
      7'd69: rom_code = 3'd5;
      7'd70: rom_code = 3'd2;
      7'd71: rom_code = 3'd6;
      7'd72: rom_code = 3'd2;
      7'd73: rom_code = 3'd2;
      7'd74: rom_code = 3'd2;
      7'd75: rom_code = 3'd6;
      7'd76: rom_code = 3'd7;
      7'd77: rom_code = 3'd1;
      default: rom_code = 3'd0;
    endcase
  end
  neat_pot3_nrn u_nrn (
    .mac_clk(mac_clk), .reset(reset), .rom_en(rom_en), .mac_en(mac_en),
    .rom_code(rom_code), .d_sign(d_sign), .d_mag(d_mag), .acc(acc)
  );
endmodule

(* keep_hierarchy *)
module neat_l1_nrn_90 (
  input  wire               mac_clk,
  input  wire               reset,
  input  wire               rom_en,
  input  wire               mac_en,
  input  wire [6:0]         rom_addr,
  input  wire               d_sign,
  input  wire [7:0]         d_mag,
  output wire signed [15:0] acc
);
  reg [2:0] rom_code;
  always @* begin
    case (rom_addr)
      7'd 0: rom_code = 3'd1;
      7'd 1: rom_code = 3'd1;
      7'd 2: rom_code = 3'd2;
      7'd 3: rom_code = 3'd5;
      7'd 4: rom_code = 3'd5;
      7'd 6: rom_code = 3'd6;
      7'd 8: rom_code = 3'd6;
      7'd10: rom_code = 3'd3;
      7'd11: rom_code = 3'd2;
      7'd12: rom_code = 3'd7;
      7'd13: rom_code = 3'd7;
      7'd14: rom_code = 3'd6;
      7'd15: rom_code = 3'd2;
      7'd16: rom_code = 3'd2;
      7'd17: rom_code = 3'd1;
      7'd18: rom_code = 3'd1;
      7'd19: rom_code = 3'd5;
      7'd20: rom_code = 3'd1;
      7'd21: rom_code = 3'd3;
      7'd22: rom_code = 3'd2;
      7'd23: rom_code = 3'd1;
      7'd24: rom_code = 3'd3;
      7'd26: rom_code = 3'd5;
      7'd27: rom_code = 3'd6;
      7'd28: rom_code = 3'd6;
      7'd29: rom_code = 3'd6;
      7'd30: rom_code = 3'd2;
      7'd31: rom_code = 3'd2;
      7'd33: rom_code = 3'd5;
      7'd35: rom_code = 3'd2;
      7'd36: rom_code = 3'd1;
      7'd37: rom_code = 3'd6;
      7'd38: rom_code = 3'd2;
      7'd39: rom_code = 3'd6;
      7'd40: rom_code = 3'd2;
      7'd41: rom_code = 3'd2;
      7'd42: rom_code = 3'd6;
      7'd44: rom_code = 3'd1;
      7'd45: rom_code = 3'd1;
      7'd48: rom_code = 3'd2;
      7'd49: rom_code = 3'd7;
      7'd50: rom_code = 3'd5;
      7'd51: rom_code = 3'd7;
      7'd52: rom_code = 3'd6;
      7'd53: rom_code = 3'd2;
      7'd55: rom_code = 3'd2;
      7'd57: rom_code = 3'd6;
      7'd58: rom_code = 3'd7;
      7'd60: rom_code = 3'd6;
      7'd61: rom_code = 3'd6;
      7'd62: rom_code = 3'd5;
      7'd63: rom_code = 3'd6;
      7'd64: rom_code = 3'd5;
      7'd65: rom_code = 3'd5;
      7'd67: rom_code = 3'd2;
      7'd68: rom_code = 3'd3;
      7'd69: rom_code = 3'd2;
      7'd70: rom_code = 3'd5;
      7'd71: rom_code = 3'd5;
      7'd72: rom_code = 3'd6;
      7'd73: rom_code = 3'd1;
      7'd74: rom_code = 3'd1;
      7'd75: rom_code = 3'd6;
      7'd78: rom_code = 3'd5;
      7'd79: rom_code = 3'd5;
      default: rom_code = 3'd0;
    endcase
  end
  neat_pot3_nrn u_nrn (
    .mac_clk(mac_clk), .reset(reset), .rom_en(rom_en), .mac_en(mac_en),
    .rom_code(rom_code), .d_sign(d_sign), .d_mag(d_mag), .acc(acc)
  );
endmodule

(* keep_hierarchy *)
module neat_l1_nrn_91 (
  input  wire               mac_clk,
  input  wire               reset,
  input  wire               rom_en,
  input  wire               mac_en,
  input  wire [6:0]         rom_addr,
  input  wire               d_sign,
  input  wire [7:0]         d_mag,
  output wire signed [15:0] acc
);
  reg [2:0] rom_code;
  always @* begin
    case (rom_addr)
      7'd 0: rom_code = 3'd1;
      7'd 2: rom_code = 3'd2;
      7'd 3: rom_code = 3'd1;
      7'd 4: rom_code = 3'd1;
      7'd 5: rom_code = 3'd2;
      7'd 6: rom_code = 3'd5;
      7'd 7: rom_code = 3'd1;
      7'd 9: rom_code = 3'd2;
      7'd10: rom_code = 3'd2;
      7'd11: rom_code = 3'd5;
      7'd12: rom_code = 3'd1;
      7'd13: rom_code = 3'd1;
      7'd15: rom_code = 3'd6;
      7'd17: rom_code = 3'd1;
      7'd18: rom_code = 3'd6;
      7'd19: rom_code = 3'd5;
      7'd20: rom_code = 3'd5;
      7'd22: rom_code = 3'd3;
      7'd23: rom_code = 3'd5;
      7'd24: rom_code = 3'd1;
      7'd25: rom_code = 3'd5;
      7'd26: rom_code = 3'd5;
      7'd27: rom_code = 3'd2;
      7'd28: rom_code = 3'd6;
      7'd30: rom_code = 3'd5;
      7'd31: rom_code = 3'd6;
      7'd33: rom_code = 3'd6;
      7'd35: rom_code = 3'd7;
      7'd36: rom_code = 3'd2;
      7'd37: rom_code = 3'd2;
      7'd38: rom_code = 3'd2;
      7'd39: rom_code = 3'd6;
      7'd40: rom_code = 3'd6;
      7'd41: rom_code = 3'd2;
      7'd43: rom_code = 3'd7;
      7'd44: rom_code = 3'd5;
      7'd46: rom_code = 3'd2;
      7'd47: rom_code = 3'd7;
      7'd48: rom_code = 3'd6;
      7'd49: rom_code = 3'd7;
      7'd50: rom_code = 3'd7;
      7'd51: rom_code = 3'd7;
      7'd52: rom_code = 3'd7;
      7'd53: rom_code = 3'd2;
      7'd54: rom_code = 3'd6;
      7'd55: rom_code = 3'd7;
      7'd56: rom_code = 3'd7;
      7'd57: rom_code = 3'd7;
      7'd58: rom_code = 3'd5;
      7'd59: rom_code = 3'd2;
      7'd60: rom_code = 3'd5;
      7'd62: rom_code = 3'd6;
      7'd63: rom_code = 3'd5;
      7'd64: rom_code = 3'd2;
      7'd65: rom_code = 3'd6;
      7'd68: rom_code = 3'd1;
      7'd69: rom_code = 3'd3;
      7'd70: rom_code = 3'd1;
      7'd71: rom_code = 3'd2;
      7'd72: rom_code = 3'd5;
      7'd73: rom_code = 3'd3;
      7'd75: rom_code = 3'd2;
      7'd77: rom_code = 3'd5;
      7'd79: rom_code = 3'd1;
      default: rom_code = 3'd0;
    endcase
  end
  neat_pot3_nrn u_nrn (
    .mac_clk(mac_clk), .reset(reset), .rom_en(rom_en), .mac_en(mac_en),
    .rom_code(rom_code), .d_sign(d_sign), .d_mag(d_mag), .acc(acc)
  );
endmodule

(* keep_hierarchy *)
module neat_l1_nrn_92 (
  input  wire               mac_clk,
  input  wire               reset,
  input  wire               rom_en,
  input  wire               mac_en,
  input  wire [6:0]         rom_addr,
  input  wire               d_sign,
  input  wire [7:0]         d_mag,
  output wire signed [15:0] acc
);
  reg [2:0] rom_code;
  always @* begin
    case (rom_addr)
      7'd 0: rom_code = 3'd6;
      7'd 1: rom_code = 3'd7;
      7'd 2: rom_code = 3'd3;
      7'd 3: rom_code = 3'd3;
      7'd 5: rom_code = 3'd1;
      7'd 6: rom_code = 3'd6;
      7'd 7: rom_code = 3'd2;
      7'd 8: rom_code = 3'd5;
      7'd10: rom_code = 3'd2;
      7'd11: rom_code = 3'd7;
      7'd12: rom_code = 3'd1;
      7'd13: rom_code = 3'd5;
      7'd14: rom_code = 3'd7;
      7'd15: rom_code = 3'd2;
      7'd17: rom_code = 3'd2;
      7'd18: rom_code = 3'd2;
      7'd19: rom_code = 3'd7;
      7'd20: rom_code = 3'd6;
      7'd21: rom_code = 3'd5;
      7'd22: rom_code = 3'd2;
      7'd23: rom_code = 3'd5;
      7'd24: rom_code = 3'd7;
      7'd25: rom_code = 3'd6;
      7'd26: rom_code = 3'd7;
      7'd27: rom_code = 3'd6;
      7'd28: rom_code = 3'd7;
      7'd29: rom_code = 3'd6;
      7'd30: rom_code = 3'd6;
      7'd31: rom_code = 3'd6;
      7'd32: rom_code = 3'd1;
      7'd33: rom_code = 3'd6;
      7'd34: rom_code = 3'd5;
      7'd35: rom_code = 3'd2;
      7'd36: rom_code = 3'd6;
      7'd37: rom_code = 3'd6;
      7'd38: rom_code = 3'd1;
      7'd39: rom_code = 3'd6;
      7'd40: rom_code = 3'd2;
      7'd41: rom_code = 3'd2;
      7'd43: rom_code = 3'd6;
      7'd44: rom_code = 3'd1;
      7'd45: rom_code = 3'd6;
      7'd47: rom_code = 3'd5;
      7'd48: rom_code = 3'd3;
      7'd49: rom_code = 3'd6;
      7'd54: rom_code = 3'd7;
      7'd55: rom_code = 3'd6;
      7'd56: rom_code = 3'd6;
      7'd58: rom_code = 3'd6;
      7'd62: rom_code = 3'd6;
      7'd63: rom_code = 3'd6;
      7'd65: rom_code = 3'd1;
      7'd66: rom_code = 3'd6;
      7'd68: rom_code = 3'd1;
      7'd70: rom_code = 3'd1;
      7'd72: rom_code = 3'd1;
      7'd73: rom_code = 3'd2;
      7'd74: rom_code = 3'd2;
      7'd76: rom_code = 3'd1;
      7'd77: rom_code = 3'd5;
      default: rom_code = 3'd0;
    endcase
  end
  neat_pot3_nrn u_nrn (
    .mac_clk(mac_clk), .reset(reset), .rom_en(rom_en), .mac_en(mac_en),
    .rom_code(rom_code), .d_sign(d_sign), .d_mag(d_mag), .acc(acc)
  );
endmodule

(* keep_hierarchy *)
module neat_l1_nrn_93 (
  input  wire               mac_clk,
  input  wire               reset,
  input  wire               rom_en,
  input  wire               mac_en,
  input  wire [6:0]         rom_addr,
  input  wire               d_sign,
  input  wire [7:0]         d_mag,
  output wire signed [15:0] acc
);
  reg [2:0] rom_code;
  always @* begin
    case (rom_addr)
      7'd 0: rom_code = 3'd7;
      7'd 1: rom_code = 3'd1;
      7'd 2: rom_code = 3'd7;
      7'd 3: rom_code = 3'd7;
      7'd 4: rom_code = 3'd6;
      7'd 5: rom_code = 3'd2;
      7'd 6: rom_code = 3'd5;
      7'd 7: rom_code = 3'd6;
      7'd 8: rom_code = 3'd6;
      7'd 9: rom_code = 3'd5;
      7'd10: rom_code = 3'd2;
      7'd11: rom_code = 3'd7;
      7'd12: rom_code = 3'd1;
      7'd13: rom_code = 3'd3;
      7'd15: rom_code = 3'd3;
      7'd16: rom_code = 3'd1;
      7'd17: rom_code = 3'd2;
      7'd18: rom_code = 3'd2;
      7'd19: rom_code = 3'd5;
      7'd20: rom_code = 3'd7;
      7'd21: rom_code = 3'd6;
      7'd22: rom_code = 3'd7;
      7'd23: rom_code = 3'd1;
      7'd24: rom_code = 3'd7;
      7'd26: rom_code = 3'd6;
      7'd27: rom_code = 3'd6;
      7'd28: rom_code = 3'd5;
      7'd30: rom_code = 3'd5;
      7'd31: rom_code = 3'd7;
      7'd32: rom_code = 3'd7;
      7'd33: rom_code = 3'd2;
      7'd34: rom_code = 3'd5;
      7'd36: rom_code = 3'd7;
      7'd37: rom_code = 3'd2;
      7'd38: rom_code = 3'd1;
      7'd40: rom_code = 3'd5;
      7'd41: rom_code = 3'd6;
      7'd42: rom_code = 3'd6;
      7'd43: rom_code = 3'd3;
      7'd44: rom_code = 3'd6;
      7'd45: rom_code = 3'd5;
      7'd46: rom_code = 3'd5;
      7'd48: rom_code = 3'd1;
      7'd49: rom_code = 3'd3;
      7'd50: rom_code = 3'd5;
      7'd51: rom_code = 3'd6;
      7'd52: rom_code = 3'd5;
      7'd54: rom_code = 3'd2;
      7'd55: rom_code = 3'd6;
      7'd56: rom_code = 3'd7;
      7'd57: rom_code = 3'd1;
      7'd58: rom_code = 3'd5;
      7'd59: rom_code = 3'd1;
      7'd61: rom_code = 3'd6;
      7'd62: rom_code = 3'd2;
      7'd64: rom_code = 3'd5;
      7'd65: rom_code = 3'd6;
      7'd67: rom_code = 3'd5;
      7'd68: rom_code = 3'd5;
      7'd69: rom_code = 3'd5;
      7'd70: rom_code = 3'd5;
      7'd72: rom_code = 3'd1;
      7'd73: rom_code = 3'd7;
      7'd74: rom_code = 3'd5;
      7'd76: rom_code = 3'd1;
      7'd77: rom_code = 3'd1;
      7'd78: rom_code = 3'd5;
      default: rom_code = 3'd0;
    endcase
  end
  neat_pot3_nrn u_nrn (
    .mac_clk(mac_clk), .reset(reset), .rom_en(rom_en), .mac_en(mac_en),
    .rom_code(rom_code), .d_sign(d_sign), .d_mag(d_mag), .acc(acc)
  );
endmodule

(* keep_hierarchy *)
module neat_l1_nrn_94 (
  input  wire               mac_clk,
  input  wire               reset,
  input  wire               rom_en,
  input  wire               mac_en,
  input  wire [6:0]         rom_addr,
  input  wire               d_sign,
  input  wire [7:0]         d_mag,
  output wire signed [15:0] acc
);
  reg [2:0] rom_code;
  always @* begin
    case (rom_addr)
      7'd 0: rom_code = 3'd1;
      7'd 1: rom_code = 3'd7;
      7'd 2: rom_code = 3'd7;
      7'd 3: rom_code = 3'd2;
      7'd 4: rom_code = 3'd5;
      7'd 5: rom_code = 3'd5;
      7'd 6: rom_code = 3'd2;
      7'd 7: rom_code = 3'd3;
      7'd 8: rom_code = 3'd3;
      7'd 9: rom_code = 3'd1;
      7'd10: rom_code = 3'd7;
      7'd11: rom_code = 3'd6;
      7'd12: rom_code = 3'd5;
      7'd14: rom_code = 3'd3;
      7'd15: rom_code = 3'd6;
      7'd16: rom_code = 3'd1;
      7'd18: rom_code = 3'd6;
      7'd19: rom_code = 3'd1;
      7'd20: rom_code = 3'd6;
      7'd21: rom_code = 3'd7;
      7'd22: rom_code = 3'd7;
      7'd23: rom_code = 3'd2;
      7'd24: rom_code = 3'd2;
      7'd26: rom_code = 3'd1;
      7'd27: rom_code = 3'd2;
      7'd28: rom_code = 3'd2;
      7'd30: rom_code = 3'd7;
      7'd31: rom_code = 3'd7;
      7'd33: rom_code = 3'd5;
      7'd34: rom_code = 3'd3;
      7'd36: rom_code = 3'd1;
      7'd37: rom_code = 3'd3;
      7'd38: rom_code = 3'd6;
      7'd41: rom_code = 3'd6;
      7'd42: rom_code = 3'd2;
      7'd43: rom_code = 3'd7;
      7'd44: rom_code = 3'd3;
      7'd45: rom_code = 3'd6;
      7'd47: rom_code = 3'd6;
      7'd48: rom_code = 3'd2;
      7'd49: rom_code = 3'd7;
      7'd50: rom_code = 3'd2;
      7'd51: rom_code = 3'd2;
      7'd52: rom_code = 3'd5;
      7'd54: rom_code = 3'd6;
      7'd55: rom_code = 3'd3;
      7'd56: rom_code = 3'd1;
      7'd57: rom_code = 3'd1;
      7'd58: rom_code = 3'd3;
      7'd59: rom_code = 3'd7;
      7'd61: rom_code = 3'd5;
      7'd63: rom_code = 3'd6;
      7'd65: rom_code = 3'd5;
      7'd66: rom_code = 3'd7;
      7'd67: rom_code = 3'd5;
      7'd68: rom_code = 3'd2;
      7'd69: rom_code = 3'd6;
      7'd70: rom_code = 3'd5;
      7'd73: rom_code = 3'd1;
      7'd74: rom_code = 3'd5;
      default: rom_code = 3'd0;
    endcase
  end
  neat_pot3_nrn u_nrn (
    .mac_clk(mac_clk), .reset(reset), .rom_en(rom_en), .mac_en(mac_en),
    .rom_code(rom_code), .d_sign(d_sign), .d_mag(d_mag), .acc(acc)
  );
endmodule

(* keep_hierarchy *)
module neat_l1_nrn_95 (
  input  wire               mac_clk,
  input  wire               reset,
  input  wire               rom_en,
  input  wire               mac_en,
  input  wire [6:0]         rom_addr,
  input  wire               d_sign,
  input  wire [7:0]         d_mag,
  output wire signed [15:0] acc
);
  reg [2:0] rom_code;
  always @* begin
    case (rom_addr)
      7'd 0: rom_code = 3'd5;
      7'd 1: rom_code = 3'd7;
      7'd 2: rom_code = 3'd2;
      7'd 3: rom_code = 3'd6;
      7'd 4: rom_code = 3'd1;
      7'd 7: rom_code = 3'd1;
      7'd 8: rom_code = 3'd1;
      7'd10: rom_code = 3'd1;
      7'd11: rom_code = 3'd3;
      7'd12: rom_code = 3'd2;
      7'd14: rom_code = 3'd2;
      7'd15: rom_code = 3'd2;
      7'd16: rom_code = 3'd3;
      7'd18: rom_code = 3'd3;
      7'd19: rom_code = 3'd6;
      7'd20: rom_code = 3'd5;
      7'd21: rom_code = 3'd6;
      7'd22: rom_code = 3'd5;
      7'd23: rom_code = 3'd6;
      7'd24: rom_code = 3'd7;
      7'd25: rom_code = 3'd1;
      7'd26: rom_code = 3'd7;
      7'd27: rom_code = 3'd7;
      7'd29: rom_code = 3'd6;
      7'd30: rom_code = 3'd5;
      7'd33: rom_code = 3'd1;
      7'd34: rom_code = 3'd3;
      7'd36: rom_code = 3'd7;
      7'd37: rom_code = 3'd6;
      7'd38: rom_code = 3'd6;
      7'd42: rom_code = 3'd5;
      7'd43: rom_code = 3'd2;
      7'd44: rom_code = 3'd2;
      7'd45: rom_code = 3'd1;
      7'd49: rom_code = 3'd7;
      7'd50: rom_code = 3'd1;
      7'd51: rom_code = 3'd7;
      7'd53: rom_code = 3'd2;
      7'd54: rom_code = 3'd5;
      7'd55: rom_code = 3'd7;
      7'd56: rom_code = 3'd7;
      7'd57: rom_code = 3'd6;
      7'd58: rom_code = 3'd7;
      7'd59: rom_code = 3'd1;
      7'd62: rom_code = 3'd2;
      7'd64: rom_code = 3'd2;
      7'd65: rom_code = 3'd2;
      7'd66: rom_code = 3'd1;
      7'd67: rom_code = 3'd5;
      7'd68: rom_code = 3'd2;
      7'd69: rom_code = 3'd1;
      7'd71: rom_code = 3'd5;
      7'd72: rom_code = 3'd1;
      7'd73: rom_code = 3'd1;
      7'd74: rom_code = 3'd7;
      7'd75: rom_code = 3'd6;
      7'd76: rom_code = 3'd2;
      7'd78: rom_code = 3'd2;
      7'd79: rom_code = 3'd5;
      default: rom_code = 3'd0;
    endcase
  end
  neat_pot3_nrn u_nrn (
    .mac_clk(mac_clk), .reset(reset), .rom_en(rom_en), .mac_en(mac_en),
    .rom_code(rom_code), .d_sign(d_sign), .d_mag(d_mag), .acc(acc)
  );
endmodule

(* keep_hierarchy *)
module neat_l2_nrn_0 (
  input  wire               mac_clk,
  input  wire               reset,
  input  wire               rom_en,
  input  wire               mac_en,
  input  wire [6:0]         rom_addr,
  input  wire               d_sign,
  input  wire [7:0]         d_mag,
  output wire signed [15:0] acc
);
  reg [2:0] rom_code;
  always @* begin
    case (rom_addr)
      7'd 0: rom_code = 3'd6;
      7'd 1: rom_code = 3'd3;
      7'd 2: rom_code = 3'd1;
      7'd 4: rom_code = 3'd1;
      7'd 5: rom_code = 3'd6;
      7'd 6: rom_code = 3'd6;
      7'd 7: rom_code = 3'd7;
      7'd 8: rom_code = 3'd5;
      7'd 9: rom_code = 3'd3;
      7'd10: rom_code = 3'd7;
      7'd12: rom_code = 3'd1;
      7'd13: rom_code = 3'd6;
      7'd14: rom_code = 3'd1;
      7'd16: rom_code = 3'd1;
      7'd18: rom_code = 3'd3;
      7'd19: rom_code = 3'd2;
      7'd20: rom_code = 3'd2;
      7'd21: rom_code = 3'd2;
      7'd22: rom_code = 3'd5;
      7'd23: rom_code = 3'd7;
      7'd25: rom_code = 3'd6;
      7'd26: rom_code = 3'd1;
      7'd28: rom_code = 3'd7;
      7'd29: rom_code = 3'd2;
      7'd33: rom_code = 3'd7;
      7'd34: rom_code = 3'd2;
      7'd36: rom_code = 3'd6;
      7'd37: rom_code = 3'd1;
      7'd39: rom_code = 3'd1;
      7'd40: rom_code = 3'd1;
      7'd41: rom_code = 3'd5;
      7'd42: rom_code = 3'd6;
      7'd44: rom_code = 3'd2;
      7'd45: rom_code = 3'd3;
      7'd46: rom_code = 3'd5;
      7'd47: rom_code = 3'd7;
      7'd48: rom_code = 3'd2;
      7'd52: rom_code = 3'd6;
      7'd54: rom_code = 3'd5;
      7'd55: rom_code = 3'd1;
      7'd56: rom_code = 3'd1;
      7'd57: rom_code = 3'd2;
      7'd58: rom_code = 3'd1;
      7'd59: rom_code = 3'd1;
      7'd61: rom_code = 3'd6;
      7'd63: rom_code = 3'd6;
      7'd64: rom_code = 3'd2;
      7'd67: rom_code = 3'd6;
      7'd68: rom_code = 3'd1;
      7'd69: rom_code = 3'd7;
      7'd70: rom_code = 3'd5;
      7'd71: rom_code = 3'd1;
      7'd72: rom_code = 3'd1;
      7'd74: rom_code = 3'd5;
      7'd75: rom_code = 3'd5;
      7'd76: rom_code = 3'd7;
      7'd77: rom_code = 3'd5;
      7'd78: rom_code = 3'd1;
      7'd79: rom_code = 3'd7;
      7'd81: rom_code = 3'd1;
      7'd82: rom_code = 3'd6;
      7'd83: rom_code = 3'd3;
      7'd84: rom_code = 3'd6;
      7'd86: rom_code = 3'd1;
      7'd87: rom_code = 3'd7;
      7'd88: rom_code = 3'd7;
      7'd89: rom_code = 3'd5;
      7'd90: rom_code = 3'd1;
      7'd91: rom_code = 3'd6;
      7'd92: rom_code = 3'd2;
      7'd93: rom_code = 3'd6;
      7'd94: rom_code = 3'd1;
      7'd95: rom_code = 3'd1;
      default: rom_code = 3'd0;
    endcase
  end
  neat_pot3_nrn u_nrn (
    .mac_clk(mac_clk), .reset(reset), .rom_en(rom_en), .mac_en(mac_en),
    .rom_code(rom_code), .d_sign(d_sign), .d_mag(d_mag), .acc(acc)
  );
endmodule

(* keep_hierarchy *)
module neat_l2_nrn_1 (
  input  wire               mac_clk,
  input  wire               reset,
  input  wire               rom_en,
  input  wire               mac_en,
  input  wire [6:0]         rom_addr,
  input  wire               d_sign,
  input  wire [7:0]         d_mag,
  output wire signed [15:0] acc
);
  reg [2:0] rom_code;
  always @* begin
    case (rom_addr)
      7'd 0: rom_code = 3'd6;
      7'd 1: rom_code = 3'd2;
      7'd 2: rom_code = 3'd2;
      7'd 3: rom_code = 3'd5;
      7'd 4: rom_code = 3'd6;
      7'd 5: rom_code = 3'd1;
      7'd 6: rom_code = 3'd2;
      7'd 7: rom_code = 3'd5;
      7'd 8: rom_code = 3'd5;
      7'd 9: rom_code = 3'd2;
      7'd10: rom_code = 3'd5;
      7'd11: rom_code = 3'd1;
      7'd12: rom_code = 3'd1;
      7'd13: rom_code = 3'd6;
      7'd14: rom_code = 3'd1;
      7'd16: rom_code = 3'd2;
      7'd17: rom_code = 3'd6;
      7'd19: rom_code = 3'd2;
      7'd21: rom_code = 3'd2;
      7'd22: rom_code = 3'd1;
      7'd23: rom_code = 3'd7;
      7'd24: rom_code = 3'd6;
      7'd26: rom_code = 3'd2;
      7'd27: rom_code = 3'd1;
      7'd28: rom_code = 3'd5;
      7'd29: rom_code = 3'd1;
      7'd30: rom_code = 3'd7;
      7'd31: rom_code = 3'd6;
      7'd32: rom_code = 3'd1;
      7'd33: rom_code = 3'd6;
      7'd34: rom_code = 3'd1;
      7'd35: rom_code = 3'd1;
      7'd36: rom_code = 3'd6;
      7'd37: rom_code = 3'd3;
      7'd38: rom_code = 3'd2;
      7'd39: rom_code = 3'd1;
      7'd40: rom_code = 3'd5;
      7'd41: rom_code = 3'd2;
      7'd42: rom_code = 3'd1;
      7'd43: rom_code = 3'd3;
      7'd44: rom_code = 3'd2;
      7'd45: rom_code = 3'd3;
      7'd46: rom_code = 3'd1;
      7'd47: rom_code = 3'd1;
      7'd50: rom_code = 3'd6;
      7'd51: rom_code = 3'd7;
      7'd52: rom_code = 3'd6;
      7'd54: rom_code = 3'd1;
      7'd55: rom_code = 3'd6;
      7'd56: rom_code = 3'd3;
      7'd57: rom_code = 3'd5;
      7'd59: rom_code = 3'd1;
      7'd60: rom_code = 3'd2;
      7'd61: rom_code = 3'd6;
      7'd62: rom_code = 3'd7;
      7'd63: rom_code = 3'd7;
      7'd64: rom_code = 3'd1;
      7'd65: rom_code = 3'd2;
      7'd66: rom_code = 3'd7;
      7'd67: rom_code = 3'd2;
      7'd68: rom_code = 3'd1;
      7'd69: rom_code = 3'd3;
      7'd70: rom_code = 3'd2;
      7'd71: rom_code = 3'd1;
      7'd72: rom_code = 3'd6;
      7'd73: rom_code = 3'd7;
      7'd74: rom_code = 3'd6;
      7'd75: rom_code = 3'd7;
      7'd76: rom_code = 3'd5;
      7'd77: rom_code = 3'd7;
      7'd79: rom_code = 3'd5;
      7'd80: rom_code = 3'd5;
      7'd81: rom_code = 3'd6;
      7'd83: rom_code = 3'd5;
      7'd84: rom_code = 3'd7;
      7'd85: rom_code = 3'd1;
      7'd86: rom_code = 3'd6;
      7'd88: rom_code = 3'd1;
      7'd90: rom_code = 3'd6;
      7'd91: rom_code = 3'd6;
      7'd92: rom_code = 3'd1;
      7'd94: rom_code = 3'd1;
      7'd95: rom_code = 3'd2;
      default: rom_code = 3'd0;
    endcase
  end
  neat_pot3_nrn u_nrn (
    .mac_clk(mac_clk), .reset(reset), .rom_en(rom_en), .mac_en(mac_en),
    .rom_code(rom_code), .d_sign(d_sign), .d_mag(d_mag), .acc(acc)
  );
endmodule

(* keep_hierarchy *)
module neat_l2_nrn_2 (
  input  wire               mac_clk,
  input  wire               reset,
  input  wire               rom_en,
  input  wire               mac_en,
  input  wire [6:0]         rom_addr,
  input  wire               d_sign,
  input  wire [7:0]         d_mag,
  output wire signed [15:0] acc
);
  reg [2:0] rom_code;
  always @* begin
    case (rom_addr)
      7'd 0: rom_code = 3'd7;
      7'd 1: rom_code = 3'd2;
      7'd 2: rom_code = 3'd6;
      7'd 4: rom_code = 3'd1;
      7'd 5: rom_code = 3'd6;
      7'd 6: rom_code = 3'd5;
      7'd 7: rom_code = 3'd6;
      7'd 8: rom_code = 3'd6;
      7'd 9: rom_code = 3'd5;
      7'd10: rom_code = 3'd3;
      7'd11: rom_code = 3'd2;
      7'd12: rom_code = 3'd6;
      7'd13: rom_code = 3'd1;
      7'd14: rom_code = 3'd2;
      7'd15: rom_code = 3'd1;
      7'd16: rom_code = 3'd1;
      7'd17: rom_code = 3'd1;
      7'd18: rom_code = 3'd2;
      7'd19: rom_code = 3'd2;
      7'd22: rom_code = 3'd6;
      7'd23: rom_code = 3'd5;
      7'd24: rom_code = 3'd2;
      7'd25: rom_code = 3'd2;
      7'd26: rom_code = 3'd2;
      7'd27: rom_code = 3'd7;
      7'd29: rom_code = 3'd1;
      7'd30: rom_code = 3'd1;
      7'd31: rom_code = 3'd5;
      7'd32: rom_code = 3'd1;
      7'd33: rom_code = 3'd5;
      7'd34: rom_code = 3'd5;
      7'd35: rom_code = 3'd7;
      7'd36: rom_code = 3'd7;
      7'd38: rom_code = 3'd7;
      7'd39: rom_code = 3'd7;
      7'd40: rom_code = 3'd1;
      7'd41: rom_code = 3'd5;
      7'd42: rom_code = 3'd7;
      7'd44: rom_code = 3'd1;
      7'd45: rom_code = 3'd5;
      7'd46: rom_code = 3'd7;
      7'd47: rom_code = 3'd2;
      7'd48: rom_code = 3'd3;
      7'd49: rom_code = 3'd3;
      7'd50: rom_code = 3'd7;
      7'd51: rom_code = 3'd2;
      7'd52: rom_code = 3'd5;
      7'd54: rom_code = 3'd1;
      7'd56: rom_code = 3'd3;
      7'd57: rom_code = 3'd2;
      7'd59: rom_code = 3'd7;
      7'd60: rom_code = 3'd7;
      7'd61: rom_code = 3'd7;
      7'd62: rom_code = 3'd7;
      7'd63: rom_code = 3'd1;
      7'd66: rom_code = 3'd6;
      7'd67: rom_code = 3'd7;
      7'd69: rom_code = 3'd7;
      7'd70: rom_code = 3'd1;
      7'd71: rom_code = 3'd1;
      7'd72: rom_code = 3'd7;
      7'd73: rom_code = 3'd1;
      7'd74: rom_code = 3'd3;
      7'd75: rom_code = 3'd2;
      7'd76: rom_code = 3'd7;
      7'd77: rom_code = 3'd7;
      7'd78: rom_code = 3'd1;
      7'd80: rom_code = 3'd2;
      7'd81: rom_code = 3'd2;
      7'd82: rom_code = 3'd7;
      7'd83: rom_code = 3'd1;
      7'd84: rom_code = 3'd7;
      7'd85: rom_code = 3'd2;
      7'd87: rom_code = 3'd6;
      7'd88: rom_code = 3'd6;
      7'd89: rom_code = 3'd2;
      7'd90: rom_code = 3'd3;
      7'd91: rom_code = 3'd1;
      7'd92: rom_code = 3'd1;
      7'd93: rom_code = 3'd6;
      default: rom_code = 3'd0;
    endcase
  end
  neat_pot3_nrn u_nrn (
    .mac_clk(mac_clk), .reset(reset), .rom_en(rom_en), .mac_en(mac_en),
    .rom_code(rom_code), .d_sign(d_sign), .d_mag(d_mag), .acc(acc)
  );
endmodule

(* keep_hierarchy *)
module neat_l2_nrn_3 (
  input  wire               mac_clk,
  input  wire               reset,
  input  wire               rom_en,
  input  wire               mac_en,
  input  wire [6:0]         rom_addr,
  input  wire               d_sign,
  input  wire [7:0]         d_mag,
  output wire signed [15:0] acc
);
  reg [2:0] rom_code;
  always @* begin
    case (rom_addr)
      7'd 0: rom_code = 3'd7;
      7'd 1: rom_code = 3'd7;
      7'd 4: rom_code = 3'd1;
      7'd 5: rom_code = 3'd3;
      7'd 6: rom_code = 3'd7;
      7'd 9: rom_code = 3'd7;
      7'd10: rom_code = 3'd5;
      7'd11: rom_code = 3'd7;
      7'd12: rom_code = 3'd1;
      7'd13: rom_code = 3'd1;
      7'd14: rom_code = 3'd6;
      7'd15: rom_code = 3'd5;
      7'd16: rom_code = 3'd6;
      7'd17: rom_code = 3'd6;
      7'd19: rom_code = 3'd6;
      7'd20: rom_code = 3'd6;
      7'd22: rom_code = 3'd1;
      7'd23: rom_code = 3'd7;
      7'd25: rom_code = 3'd6;
      7'd26: rom_code = 3'd6;
      7'd27: rom_code = 3'd2;
      7'd28: rom_code = 3'd7;
      7'd29: rom_code = 3'd2;
      7'd30: rom_code = 3'd6;
      7'd32: rom_code = 3'd7;
      7'd33: rom_code = 3'd5;
      7'd34: rom_code = 3'd1;
      7'd35: rom_code = 3'd6;
      7'd36: rom_code = 3'd7;
      7'd38: rom_code = 3'd5;
      7'd39: rom_code = 3'd1;
      7'd41: rom_code = 3'd1;
      7'd42: rom_code = 3'd5;
      7'd44: rom_code = 3'd1;
      7'd45: rom_code = 3'd3;
      7'd46: rom_code = 3'd6;
      7'd47: rom_code = 3'd3;
      7'd48: rom_code = 3'd6;
      7'd49: rom_code = 3'd5;
      7'd50: rom_code = 3'd2;
      7'd51: rom_code = 3'd3;
      7'd52: rom_code = 3'd2;
      7'd53: rom_code = 3'd5;
      7'd54: rom_code = 3'd6;
      7'd55: rom_code = 3'd5;
      7'd56: rom_code = 3'd5;
      7'd57: rom_code = 3'd1;
      7'd58: rom_code = 3'd2;
      7'd59: rom_code = 3'd7;
      7'd60: rom_code = 3'd7;
      7'd61: rom_code = 3'd7;
      7'd62: rom_code = 3'd7;
      7'd63: rom_code = 3'd1;
      7'd64: rom_code = 3'd6;
      7'd65: rom_code = 3'd7;
      7'd66: rom_code = 3'd1;
      7'd67: rom_code = 3'd7;
      7'd68: rom_code = 3'd3;
      7'd69: rom_code = 3'd5;
      7'd70: rom_code = 3'd3;
      7'd71: rom_code = 3'd1;
      7'd72: rom_code = 3'd7;
      7'd73: rom_code = 3'd5;
      7'd74: rom_code = 3'd7;
      7'd75: rom_code = 3'd2;
      7'd76: rom_code = 3'd2;
      7'd77: rom_code = 3'd5;
      7'd78: rom_code = 3'd2;
      7'd79: rom_code = 3'd6;
      7'd81: rom_code = 3'd5;
      7'd82: rom_code = 3'd7;
      7'd83: rom_code = 3'd6;
      7'd84: rom_code = 3'd6;
      7'd85: rom_code = 3'd7;
      7'd86: rom_code = 3'd1;
      7'd87: rom_code = 3'd1;
      7'd88: rom_code = 3'd6;
      7'd90: rom_code = 3'd2;
      7'd91: rom_code = 3'd2;
      7'd92: rom_code = 3'd1;
      7'd93: rom_code = 3'd5;
      7'd94: rom_code = 3'd5;
      7'd95: rom_code = 3'd2;
      default: rom_code = 3'd0;
    endcase
  end
  neat_pot3_nrn u_nrn (
    .mac_clk(mac_clk), .reset(reset), .rom_en(rom_en), .mac_en(mac_en),
    .rom_code(rom_code), .d_sign(d_sign), .d_mag(d_mag), .acc(acc)
  );
endmodule

(* keep_hierarchy *)
module neat_l2_nrn_4 (
  input  wire               mac_clk,
  input  wire               reset,
  input  wire               rom_en,
  input  wire               mac_en,
  input  wire [6:0]         rom_addr,
  input  wire               d_sign,
  input  wire [7:0]         d_mag,
  output wire signed [15:0] acc
);
  reg [2:0] rom_code;
  always @* begin
    case (rom_addr)
      7'd 0: rom_code = 3'd6;
      7'd 3: rom_code = 3'd5;
      7'd 5: rom_code = 3'd7;
      7'd 6: rom_code = 3'd6;
      7'd 7: rom_code = 3'd6;
      7'd 8: rom_code = 3'd7;
      7'd 9: rom_code = 3'd2;
      7'd10: rom_code = 3'd5;
      7'd11: rom_code = 3'd3;
      7'd12: rom_code = 3'd2;
      7'd13: rom_code = 3'd6;
      7'd14: rom_code = 3'd5;
      7'd16: rom_code = 3'd2;
      7'd17: rom_code = 3'd1;
      7'd18: rom_code = 3'd1;
      7'd19: rom_code = 3'd1;
      7'd20: rom_code = 3'd1;
      7'd21: rom_code = 3'd1;
      7'd23: rom_code = 3'd7;
      7'd24: rom_code = 3'd2;
      7'd26: rom_code = 3'd2;
      7'd27: rom_code = 3'd6;
      7'd28: rom_code = 3'd7;
      7'd29: rom_code = 3'd1;
      7'd30: rom_code = 3'd1;
      7'd31: rom_code = 3'd2;
      7'd32: rom_code = 3'd2;
      7'd33: rom_code = 3'd7;
      7'd34: rom_code = 3'd7;
      7'd36: rom_code = 3'd6;
      7'd38: rom_code = 3'd2;
      7'd39: rom_code = 3'd7;
      7'd40: rom_code = 3'd1;
      7'd41: rom_code = 3'd1;
      7'd42: rom_code = 3'd7;
      7'd43: rom_code = 3'd2;
      7'd44: rom_code = 3'd2;
      7'd45: rom_code = 3'd2;
      7'd46: rom_code = 3'd6;
      7'd47: rom_code = 3'd5;
      7'd49: rom_code = 3'd1;
      7'd50: rom_code = 3'd6;
      7'd51: rom_code = 3'd1;
      7'd52: rom_code = 3'd7;
      7'd53: rom_code = 3'd5;
      7'd54: rom_code = 3'd6;
      7'd56: rom_code = 3'd2;
      7'd57: rom_code = 3'd1;
      7'd59: rom_code = 3'd6;
      7'd60: rom_code = 3'd7;
      7'd61: rom_code = 3'd7;
      7'd62: rom_code = 3'd6;
      7'd64: rom_code = 3'd2;
      7'd65: rom_code = 3'd2;
      7'd66: rom_code = 3'd7;
      7'd67: rom_code = 3'd7;
      7'd68: rom_code = 3'd1;
      7'd69: rom_code = 3'd7;
      7'd71: rom_code = 3'd3;
      7'd72: rom_code = 3'd6;
      7'd74: rom_code = 3'd2;
      7'd75: rom_code = 3'd7;
      7'd76: rom_code = 3'd7;
      7'd77: rom_code = 3'd1;
      7'd78: rom_code = 3'd5;
      7'd79: rom_code = 3'd1;
      7'd80: rom_code = 3'd1;
      7'd81: rom_code = 3'd1;
      7'd82: rom_code = 3'd7;
      7'd83: rom_code = 3'd3;
      7'd84: rom_code = 3'd1;
      7'd85: rom_code = 3'd2;
      7'd86: rom_code = 3'd7;
      7'd87: rom_code = 3'd5;
      7'd88: rom_code = 3'd6;
      7'd89: rom_code = 3'd1;
      7'd93: rom_code = 3'd3;
      7'd94: rom_code = 3'd5;
      7'd95: rom_code = 3'd1;
      default: rom_code = 3'd0;
    endcase
  end
  neat_pot3_nrn u_nrn (
    .mac_clk(mac_clk), .reset(reset), .rom_en(rom_en), .mac_en(mac_en),
    .rom_code(rom_code), .d_sign(d_sign), .d_mag(d_mag), .acc(acc)
  );
endmodule

(* keep_hierarchy *)
module neat_l2_nrn_5 (
  input  wire               mac_clk,
  input  wire               reset,
  input  wire               rom_en,
  input  wire               mac_en,
  input  wire [6:0]         rom_addr,
  input  wire               d_sign,
  input  wire [7:0]         d_mag,
  output wire signed [15:0] acc
);
  reg [2:0] rom_code;
  always @* begin
    case (rom_addr)
      7'd 0: rom_code = 3'd6;
      7'd 1: rom_code = 3'd7;
      7'd 2: rom_code = 3'd1;
      7'd 4: rom_code = 3'd2;
      7'd 5: rom_code = 3'd6;
      7'd 6: rom_code = 3'd2;
      7'd 7: rom_code = 3'd5;
      7'd 8: rom_code = 3'd1;
      7'd 9: rom_code = 3'd6;
      7'd10: rom_code = 3'd2;
      7'd11: rom_code = 3'd2;
      7'd12: rom_code = 3'd5;
      7'd13: rom_code = 3'd6;
      7'd14: rom_code = 3'd5;
      7'd15: rom_code = 3'd3;
      7'd16: rom_code = 3'd5;
      7'd18: rom_code = 3'd5;
      7'd19: rom_code = 3'd2;
      7'd20: rom_code = 3'd7;
      7'd21: rom_code = 3'd7;
      7'd23: rom_code = 3'd7;
      7'd24: rom_code = 3'd2;
      7'd25: rom_code = 3'd3;
      7'd27: rom_code = 3'd1;
      7'd28: rom_code = 3'd1;
      7'd29: rom_code = 3'd6;
      7'd30: rom_code = 3'd1;
      7'd31: rom_code = 3'd5;
      7'd32: rom_code = 3'd5;
      7'd33: rom_code = 3'd1;
      7'd34: rom_code = 3'd7;
      7'd35: rom_code = 3'd5;
      7'd37: rom_code = 3'd6;
      7'd38: rom_code = 3'd7;
      7'd39: rom_code = 3'd5;
      7'd40: rom_code = 3'd2;
      7'd42: rom_code = 3'd7;
      7'd43: rom_code = 3'd6;
      7'd45: rom_code = 3'd1;
      7'd46: rom_code = 3'd6;
      7'd47: rom_code = 3'd1;
      7'd48: rom_code = 3'd6;
      7'd49: rom_code = 3'd3;
      7'd50: rom_code = 3'd1;
      7'd51: rom_code = 3'd1;
      7'd52: rom_code = 3'd7;
      7'd53: rom_code = 3'd7;
      7'd54: rom_code = 3'd1;
      7'd55: rom_code = 3'd1;
      7'd56: rom_code = 3'd3;
      7'd57: rom_code = 3'd2;
      7'd58: rom_code = 3'd5;
      7'd59: rom_code = 3'd6;
      7'd60: rom_code = 3'd5;
      7'd61: rom_code = 3'd5;
      7'd62: rom_code = 3'd7;
      7'd63: rom_code = 3'd1;
      7'd64: rom_code = 3'd5;
      7'd65: rom_code = 3'd7;
      7'd67: rom_code = 3'd6;
      7'd68: rom_code = 3'd1;
      7'd69: rom_code = 3'd1;
      7'd70: rom_code = 3'd5;
      7'd71: rom_code = 3'd6;
      7'd72: rom_code = 3'd7;
      7'd74: rom_code = 3'd2;
      7'd75: rom_code = 3'd2;
      7'd76: rom_code = 3'd7;
      7'd77: rom_code = 3'd1;
      7'd79: rom_code = 3'd7;
      7'd80: rom_code = 3'd7;
      7'd81: rom_code = 3'd1;
      7'd83: rom_code = 3'd6;
      7'd84: rom_code = 3'd6;
      7'd85: rom_code = 3'd2;
      7'd88: rom_code = 3'd5;
      7'd89: rom_code = 3'd1;
      7'd90: rom_code = 3'd1;
      7'd91: rom_code = 3'd3;
      7'd92: rom_code = 3'd3;
      7'd93: rom_code = 3'd7;
      7'd94: rom_code = 3'd7;
      7'd95: rom_code = 3'd5;
      default: rom_code = 3'd0;
    endcase
  end
  neat_pot3_nrn u_nrn (
    .mac_clk(mac_clk), .reset(reset), .rom_en(rom_en), .mac_en(mac_en),
    .rom_code(rom_code), .d_sign(d_sign), .d_mag(d_mag), .acc(acc)
  );
endmodule

(* keep_hierarchy *)
module neat_l2_nrn_6 (
  input  wire               mac_clk,
  input  wire               reset,
  input  wire               rom_en,
  input  wire               mac_en,
  input  wire [6:0]         rom_addr,
  input  wire               d_sign,
  input  wire [7:0]         d_mag,
  output wire signed [15:0] acc
);
  reg [2:0] rom_code;
  always @* begin
    case (rom_addr)
      7'd 0: rom_code = 3'd1;
      7'd 1: rom_code = 3'd7;
      7'd 2: rom_code = 3'd3;
      7'd 3: rom_code = 3'd5;
      7'd 4: rom_code = 3'd7;
      7'd 5: rom_code = 3'd1;
      7'd 6: rom_code = 3'd7;
      7'd 7: rom_code = 3'd7;
      7'd 8: rom_code = 3'd6;
      7'd 9: rom_code = 3'd5;
      7'd11: rom_code = 3'd5;
      7'd12: rom_code = 3'd2;
      7'd13: rom_code = 3'd2;
      7'd14: rom_code = 3'd2;
      7'd16: rom_code = 3'd5;
      7'd17: rom_code = 3'd7;
      7'd18: rom_code = 3'd2;
      7'd19: rom_code = 3'd7;
      7'd21: rom_code = 3'd2;
      7'd23: rom_code = 3'd5;
      7'd24: rom_code = 3'd2;
      7'd25: rom_code = 3'd7;
      7'd26: rom_code = 3'd6;
      7'd27: rom_code = 3'd2;
      7'd28: rom_code = 3'd7;
      7'd29: rom_code = 3'd2;
      7'd30: rom_code = 3'd5;
      7'd31: rom_code = 3'd1;
      7'd32: rom_code = 3'd2;
      7'd33: rom_code = 3'd6;
      7'd34: rom_code = 3'd2;
      7'd35: rom_code = 3'd2;
      7'd36: rom_code = 3'd1;
      7'd37: rom_code = 3'd6;
      7'd38: rom_code = 3'd3;
      7'd39: rom_code = 3'd1;
      7'd40: rom_code = 3'd2;
      7'd41: rom_code = 3'd1;
      7'd43: rom_code = 3'd2;
      7'd44: rom_code = 3'd3;
      7'd45: rom_code = 3'd1;
      7'd49: rom_code = 3'd6;
      7'd50: rom_code = 3'd3;
      7'd51: rom_code = 3'd7;
      7'd52: rom_code = 3'd6;
      7'd53: rom_code = 3'd2;
      7'd54: rom_code = 3'd7;
      7'd55: rom_code = 3'd7;
      7'd56: rom_code = 3'd6;
      7'd58: rom_code = 3'd7;
      7'd60: rom_code = 3'd2;
      7'd61: rom_code = 3'd1;
      7'd62: rom_code = 3'd7;
      7'd65: rom_code = 3'd2;
      7'd66: rom_code = 3'd7;
      7'd67: rom_code = 3'd5;
      7'd68: rom_code = 3'd1;
      7'd70: rom_code = 3'd6;
      7'd71: rom_code = 3'd7;
      7'd72: rom_code = 3'd5;
      7'd73: rom_code = 3'd7;
      7'd74: rom_code = 3'd7;
      7'd75: rom_code = 3'd5;
      7'd76: rom_code = 3'd2;
      7'd77: rom_code = 3'd1;
      7'd78: rom_code = 3'd1;
      7'd80: rom_code = 3'd5;
      7'd81: rom_code = 3'd2;
      7'd82: rom_code = 3'd5;
      7'd84: rom_code = 3'd2;
      7'd86: rom_code = 3'd5;
      7'd88: rom_code = 3'd7;
      7'd89: rom_code = 3'd5;
      7'd90: rom_code = 3'd6;
      7'd91: rom_code = 3'd6;
      7'd93: rom_code = 3'd1;
      7'd94: rom_code = 3'd2;
      default: rom_code = 3'd0;
    endcase
  end
  neat_pot3_nrn u_nrn (
    .mac_clk(mac_clk), .reset(reset), .rom_en(rom_en), .mac_en(mac_en),
    .rom_code(rom_code), .d_sign(d_sign), .d_mag(d_mag), .acc(acc)
  );
endmodule

(* keep_hierarchy *)
module neat_l2_nrn_7 (
  input  wire               mac_clk,
  input  wire               reset,
  input  wire               rom_en,
  input  wire               mac_en,
  input  wire [6:0]         rom_addr,
  input  wire               d_sign,
  input  wire [7:0]         d_mag,
  output wire signed [15:0] acc
);
  reg [2:0] rom_code;
  always @* begin
    case (rom_addr)
      7'd 0: rom_code = 3'd5;
      7'd 1: rom_code = 3'd7;
      7'd 2: rom_code = 3'd1;
      7'd 4: rom_code = 3'd1;
      7'd 6: rom_code = 3'd6;
      7'd 7: rom_code = 3'd3;
      7'd 9: rom_code = 3'd7;
      7'd10: rom_code = 3'd7;
      7'd12: rom_code = 3'd5;
      7'd14: rom_code = 3'd2;
      7'd15: rom_code = 3'd7;
      7'd16: rom_code = 3'd2;
      7'd17: rom_code = 3'd2;
      7'd18: rom_code = 3'd7;
      7'd19: rom_code = 3'd1;
      7'd20: rom_code = 3'd6;
      7'd21: rom_code = 3'd6;
      7'd22: rom_code = 3'd2;
      7'd23: rom_code = 3'd7;
      7'd24: rom_code = 3'd5;
      7'd25: rom_code = 3'd2;
      7'd26: rom_code = 3'd6;
      7'd27: rom_code = 3'd1;
      7'd28: rom_code = 3'd3;
      7'd29: rom_code = 3'd1;
      7'd30: rom_code = 3'd2;
      7'd31: rom_code = 3'd1;
      7'd34: rom_code = 3'd2;
      7'd35: rom_code = 3'd3;
      7'd36: rom_code = 3'd6;
      7'd37: rom_code = 3'd1;
      7'd38: rom_code = 3'd3;
      7'd39: rom_code = 3'd7;
      7'd40: rom_code = 3'd6;
      7'd41: rom_code = 3'd3;
      7'd42: rom_code = 3'd7;
      7'd43: rom_code = 3'd3;
      7'd45: rom_code = 3'd1;
      7'd46: rom_code = 3'd6;
      7'd47: rom_code = 3'd6;
      7'd48: rom_code = 3'd6;
      7'd50: rom_code = 3'd5;
      7'd51: rom_code = 3'd1;
      7'd52: rom_code = 3'd6;
      7'd53: rom_code = 3'd6;
      7'd54: rom_code = 3'd7;
      7'd55: rom_code = 3'd2;
      7'd56: rom_code = 3'd5;
      7'd57: rom_code = 3'd5;
      7'd58: rom_code = 3'd7;
      7'd61: rom_code = 3'd1;
      7'd63: rom_code = 3'd5;
      7'd64: rom_code = 3'd3;
      7'd65: rom_code = 3'd2;
      7'd67: rom_code = 3'd7;
      7'd68: rom_code = 3'd3;
      7'd70: rom_code = 3'd1;
      7'd71: rom_code = 3'd2;
      7'd72: rom_code = 3'd5;
      7'd73: rom_code = 3'd6;
      7'd74: rom_code = 3'd2;
      7'd75: rom_code = 3'd6;
      7'd76: rom_code = 3'd1;
      7'd77: rom_code = 3'd1;
      7'd78: rom_code = 3'd5;
      7'd79: rom_code = 3'd1;
      7'd80: rom_code = 3'd2;
      7'd82: rom_code = 3'd1;
      7'd83: rom_code = 3'd5;
      7'd84: rom_code = 3'd1;
      7'd85: rom_code = 3'd5;
      7'd86: rom_code = 3'd7;
      7'd87: rom_code = 3'd3;
      7'd89: rom_code = 3'd5;
      7'd90: rom_code = 3'd7;
      7'd92: rom_code = 3'd2;
      7'd93: rom_code = 3'd1;
      7'd94: rom_code = 3'd7;
      7'd95: rom_code = 3'd3;
      default: rom_code = 3'd0;
    endcase
  end
  neat_pot3_nrn u_nrn (
    .mac_clk(mac_clk), .reset(reset), .rom_en(rom_en), .mac_en(mac_en),
    .rom_code(rom_code), .d_sign(d_sign), .d_mag(d_mag), .acc(acc)
  );
endmodule

(* keep_hierarchy *)
module neat_l2_nrn_8 (
  input  wire               mac_clk,
  input  wire               reset,
  input  wire               rom_en,
  input  wire               mac_en,
  input  wire [6:0]         rom_addr,
  input  wire               d_sign,
  input  wire [7:0]         d_mag,
  output wire signed [15:0] acc
);
  reg [2:0] rom_code;
  always @* begin
    case (rom_addr)
      7'd 1: rom_code = 3'd2;
      7'd 5: rom_code = 3'd1;
      7'd 6: rom_code = 3'd5;
      7'd 7: rom_code = 3'd7;
      7'd 8: rom_code = 3'd5;
      7'd10: rom_code = 3'd6;
      7'd12: rom_code = 3'd7;
      7'd13: rom_code = 3'd2;
      7'd14: rom_code = 3'd1;
      7'd15: rom_code = 3'd5;
      7'd17: rom_code = 3'd1;
      7'd18: rom_code = 3'd2;
      7'd19: rom_code = 3'd2;
      7'd20: rom_code = 3'd2;
      7'd21: rom_code = 3'd3;
      7'd22: rom_code = 3'd5;
      7'd23: rom_code = 3'd7;
      7'd24: rom_code = 3'd6;
      7'd25: rom_code = 3'd6;
      7'd26: rom_code = 3'd1;
      7'd27: rom_code = 3'd2;
      7'd28: rom_code = 3'd7;
      7'd29: rom_code = 3'd2;
      7'd31: rom_code = 3'd7;
      7'd33: rom_code = 3'd5;
      7'd34: rom_code = 3'd2;
      7'd35: rom_code = 3'd7;
      7'd36: rom_code = 3'd7;
      7'd37: rom_code = 3'd2;
      7'd38: rom_code = 3'd1;
      7'd39: rom_code = 3'd1;
      7'd41: rom_code = 3'd7;
      7'd42: rom_code = 3'd7;
      7'd43: rom_code = 3'd2;
      7'd44: rom_code = 3'd3;
      7'd45: rom_code = 3'd2;
      7'd46: rom_code = 3'd1;
      7'd47: rom_code = 3'd7;
      7'd48: rom_code = 3'd3;
      7'd49: rom_code = 3'd2;
      7'd50: rom_code = 3'd1;
      7'd51: rom_code = 3'd2;
      7'd52: rom_code = 3'd7;
      7'd54: rom_code = 3'd2;
      7'd55: rom_code = 3'd3;
      7'd56: rom_code = 3'd1;
      7'd57: rom_code = 3'd1;
      7'd58: rom_code = 3'd2;
      7'd60: rom_code = 3'd5;
      7'd61: rom_code = 3'd7;
      7'd62: rom_code = 3'd7;
      7'd63: rom_code = 3'd5;
      7'd64: rom_code = 3'd5;
      7'd65: rom_code = 3'd2;
      7'd66: rom_code = 3'd6;
      7'd67: rom_code = 3'd7;
      7'd68: rom_code = 3'd2;
      7'd69: rom_code = 3'd7;
      7'd70: rom_code = 3'd5;
      7'd71: rom_code = 3'd3;
      7'd72: rom_code = 3'd5;
      7'd74: rom_code = 3'd1;
      7'd76: rom_code = 3'd7;
      7'd77: rom_code = 3'd7;
      7'd78: rom_code = 3'd2;
      7'd79: rom_code = 3'd5;
      7'd82: rom_code = 3'd7;
      7'd83: rom_code = 3'd2;
      7'd84: rom_code = 3'd5;
      7'd85: rom_code = 3'd1;
      7'd86: rom_code = 3'd1;
      7'd87: rom_code = 3'd7;
      7'd88: rom_code = 3'd6;
      7'd89: rom_code = 3'd5;
      7'd90: rom_code = 3'd2;
      7'd92: rom_code = 3'd2;
      7'd94: rom_code = 3'd6;
      7'd95: rom_code = 3'd3;
      default: rom_code = 3'd0;
    endcase
  end
  neat_pot3_nrn u_nrn (
    .mac_clk(mac_clk), .reset(reset), .rom_en(rom_en), .mac_en(mac_en),
    .rom_code(rom_code), .d_sign(d_sign), .d_mag(d_mag), .acc(acc)
  );
endmodule

(* keep_hierarchy *)
module neat_l2_nrn_9 (
  input  wire               mac_clk,
  input  wire               reset,
  input  wire               rom_en,
  input  wire               mac_en,
  input  wire [6:0]         rom_addr,
  input  wire               d_sign,
  input  wire [7:0]         d_mag,
  output wire signed [15:0] acc
);
  reg [2:0] rom_code;
  always @* begin
    case (rom_addr)
      7'd 0: rom_code = 3'd2;
      7'd 1: rom_code = 3'd5;
      7'd 2: rom_code = 3'd6;
      7'd 3: rom_code = 3'd6;
      7'd 5: rom_code = 3'd7;
      7'd 6: rom_code = 3'd1;
      7'd 7: rom_code = 3'd5;
      7'd 8: rom_code = 3'd7;
      7'd 9: rom_code = 3'd2;
      7'd11: rom_code = 3'd2;
      7'd12: rom_code = 3'd6;
      7'd13: rom_code = 3'd6;
      7'd14: rom_code = 3'd1;
      7'd15: rom_code = 3'd2;
      7'd16: rom_code = 3'd7;
      7'd17: rom_code = 3'd2;
      7'd18: rom_code = 3'd1;
      7'd19: rom_code = 3'd2;
      7'd22: rom_code = 3'd6;
      7'd24: rom_code = 3'd3;
      7'd25: rom_code = 3'd6;
      7'd26: rom_code = 3'd6;
      7'd27: rom_code = 3'd6;
      7'd28: rom_code = 3'd6;
      7'd29: rom_code = 3'd1;
      7'd30: rom_code = 3'd1;
      7'd31: rom_code = 3'd1;
      7'd32: rom_code = 3'd1;
      7'd33: rom_code = 3'd5;
      7'd34: rom_code = 3'd5;
      7'd35: rom_code = 3'd6;
      7'd37: rom_code = 3'd6;
      7'd38: rom_code = 3'd1;
      7'd40: rom_code = 3'd1;
      7'd41: rom_code = 3'd6;
      7'd42: rom_code = 3'd7;
      7'd43: rom_code = 3'd6;
      7'd44: rom_code = 3'd7;
      7'd45: rom_code = 3'd5;
      7'd46: rom_code = 3'd1;
      7'd47: rom_code = 3'd5;
      7'd48: rom_code = 3'd7;
      7'd49: rom_code = 3'd1;
      7'd50: rom_code = 3'd1;
      7'd51: rom_code = 3'd2;
      7'd52: rom_code = 3'd7;
      7'd53: rom_code = 3'd7;
      7'd54: rom_code = 3'd1;
      7'd55: rom_code = 3'd1;
      7'd56: rom_code = 3'd6;
      7'd59: rom_code = 3'd7;
      7'd60: rom_code = 3'd3;
      7'd61: rom_code = 3'd2;
      7'd62: rom_code = 3'd7;
      7'd63: rom_code = 3'd1;
      7'd64: rom_code = 3'd3;
      7'd66: rom_code = 3'd5;
      7'd67: rom_code = 3'd7;
      7'd68: rom_code = 3'd2;
      7'd69: rom_code = 3'd7;
      7'd70: rom_code = 3'd5;
      7'd71: rom_code = 3'd6;
      7'd72: rom_code = 3'd6;
      7'd73: rom_code = 3'd1;
      7'd74: rom_code = 3'd1;
      7'd75: rom_code = 3'd5;
      7'd76: rom_code = 3'd7;
      7'd77: rom_code = 3'd6;
      7'd78: rom_code = 3'd6;
      7'd79: rom_code = 3'd6;
      7'd80: rom_code = 3'd6;
      7'd81: rom_code = 3'd5;
      7'd82: rom_code = 3'd5;
      7'd83: rom_code = 3'd2;
      7'd85: rom_code = 3'd1;
      7'd86: rom_code = 3'd1;
      7'd87: rom_code = 3'd7;
      7'd88: rom_code = 3'd6;
      7'd90: rom_code = 3'd1;
      7'd91: rom_code = 3'd1;
      7'd92: rom_code = 3'd1;
      7'd93: rom_code = 3'd7;
      7'd94: rom_code = 3'd5;
      7'd95: rom_code = 3'd5;
      default: rom_code = 3'd0;
    endcase
  end
  neat_pot3_nrn u_nrn (
    .mac_clk(mac_clk), .reset(reset), .rom_en(rom_en), .mac_en(mac_en),
    .rom_code(rom_code), .d_sign(d_sign), .d_mag(d_mag), .acc(acc)
  );
endmodule

(* keep_hierarchy *)
module neat_l2_nrn_10 (
  input  wire               mac_clk,
  input  wire               reset,
  input  wire               rom_en,
  input  wire               mac_en,
  input  wire [6:0]         rom_addr,
  input  wire               d_sign,
  input  wire [7:0]         d_mag,
  output wire signed [15:0] acc
);
  reg [2:0] rom_code;
  always @* begin
    case (rom_addr)
      7'd 0: rom_code = 3'd6;
      7'd 1: rom_code = 3'd1;
      7'd 2: rom_code = 3'd5;
      7'd 3: rom_code = 3'd6;
      7'd 6: rom_code = 3'd5;
      7'd 8: rom_code = 3'd2;
      7'd 9: rom_code = 3'd6;
      7'd10: rom_code = 3'd2;
      7'd12: rom_code = 3'd6;
      7'd13: rom_code = 3'd2;
      7'd14: rom_code = 3'd1;
      7'd15: rom_code = 3'd2;
      7'd16: rom_code = 3'd6;
      7'd17: rom_code = 3'd2;
      7'd18: rom_code = 3'd1;
      7'd19: rom_code = 3'd1;
      7'd20: rom_code = 3'd5;
      7'd21: rom_code = 3'd6;
      7'd22: rom_code = 3'd2;
      7'd23: rom_code = 3'd5;
      7'd24: rom_code = 3'd7;
      7'd25: rom_code = 3'd5;
      7'd26: rom_code = 3'd1;
      7'd27: rom_code = 3'd6;
      7'd28: rom_code = 3'd1;
      7'd31: rom_code = 3'd7;
      7'd33: rom_code = 3'd1;
      7'd34: rom_code = 3'd6;
      7'd35: rom_code = 3'd7;
      7'd36: rom_code = 3'd7;
      7'd37: rom_code = 3'd3;
      7'd38: rom_code = 3'd5;
      7'd39: rom_code = 3'd1;
      7'd40: rom_code = 3'd1;
      7'd41: rom_code = 3'd7;
      7'd42: rom_code = 3'd7;
      7'd43: rom_code = 3'd2;
      7'd44: rom_code = 3'd2;
      7'd45: rom_code = 3'd2;
      7'd46: rom_code = 3'd5;
      7'd48: rom_code = 3'd3;
      7'd49: rom_code = 3'd2;
      7'd51: rom_code = 3'd2;
      7'd52: rom_code = 3'd6;
      7'd53: rom_code = 3'd5;
      7'd54: rom_code = 3'd1;
      7'd55: rom_code = 3'd2;
      7'd56: rom_code = 3'd1;
      7'd57: rom_code = 3'd2;
      7'd58: rom_code = 3'd1;
      7'd59: rom_code = 3'd1;
      7'd60: rom_code = 3'd2;
      7'd61: rom_code = 3'd7;
      7'd62: rom_code = 3'd7;
      7'd63: rom_code = 3'd7;
      7'd64: rom_code = 3'd1;
      7'd65: rom_code = 3'd1;
      7'd67: rom_code = 3'd6;
      7'd68: rom_code = 3'd3;
      7'd71: rom_code = 3'd3;
      7'd73: rom_code = 3'd1;
      7'd74: rom_code = 3'd2;
      7'd75: rom_code = 3'd2;
      7'd76: rom_code = 3'd5;
      7'd77: rom_code = 3'd6;
      7'd78: rom_code = 3'd2;
      7'd79: rom_code = 3'd1;
      7'd80: rom_code = 3'd2;
      7'd81: rom_code = 3'd1;
      7'd83: rom_code = 3'd6;
      7'd84: rom_code = 3'd7;
      7'd86: rom_code = 3'd6;
      7'd88: rom_code = 3'd5;
      7'd89: rom_code = 3'd5;
      7'd90: rom_code = 3'd5;
      7'd91: rom_code = 3'd2;
      7'd92: rom_code = 3'd2;
      7'd93: rom_code = 3'd2;
      7'd94: rom_code = 3'd6;
      default: rom_code = 3'd0;
    endcase
  end
  neat_pot3_nrn u_nrn (
    .mac_clk(mac_clk), .reset(reset), .rom_en(rom_en), .mac_en(mac_en),
    .rom_code(rom_code), .d_sign(d_sign), .d_mag(d_mag), .acc(acc)
  );
endmodule

(* keep_hierarchy *)
module neat_l2_nrn_11 (
  input  wire               mac_clk,
  input  wire               reset,
  input  wire               rom_en,
  input  wire               mac_en,
  input  wire [6:0]         rom_addr,
  input  wire               d_sign,
  input  wire [7:0]         d_mag,
  output wire signed [15:0] acc
);
  reg [2:0] rom_code;
  always @* begin
    case (rom_addr)
      7'd 0: rom_code = 3'd5;
      7'd 1: rom_code = 3'd7;
      7'd 2: rom_code = 3'd1;
      7'd 3: rom_code = 3'd2;
      7'd 4: rom_code = 3'd2;
      7'd 7: rom_code = 3'd6;
      7'd 8: rom_code = 3'd1;
      7'd10: rom_code = 3'd6;
      7'd12: rom_code = 3'd5;
      7'd13: rom_code = 3'd1;
      7'd14: rom_code = 3'd7;
      7'd15: rom_code = 3'd6;
      7'd16: rom_code = 3'd7;
      7'd17: rom_code = 3'd5;
      7'd18: rom_code = 3'd6;
      7'd19: rom_code = 3'd5;
      7'd20: rom_code = 3'd5;
      7'd21: rom_code = 3'd1;
      7'd22: rom_code = 3'd5;
      7'd23: rom_code = 3'd7;
      7'd24: rom_code = 3'd1;
      7'd25: rom_code = 3'd1;
      7'd26: rom_code = 3'd6;
      7'd27: rom_code = 3'd1;
      7'd28: rom_code = 3'd6;
      7'd30: rom_code = 3'd1;
      7'd31: rom_code = 3'd2;
      7'd32: rom_code = 3'd6;
      7'd33: rom_code = 3'd3;
      7'd34: rom_code = 3'd5;
      7'd35: rom_code = 3'd1;
      7'd36: rom_code = 3'd7;
      7'd37: rom_code = 3'd2;
      7'd38: rom_code = 3'd1;
      7'd39: rom_code = 3'd1;
      7'd40: rom_code = 3'd3;
      7'd41: rom_code = 3'd2;
      7'd42: rom_code = 3'd7;
      7'd43: rom_code = 3'd5;
      7'd44: rom_code = 3'd5;
      7'd45: rom_code = 3'd2;
      7'd46: rom_code = 3'd1;
      7'd47: rom_code = 3'd1;
      7'd48: rom_code = 3'd7;
      7'd50: rom_code = 3'd2;
      7'd51: rom_code = 3'd6;
      7'd52: rom_code = 3'd7;
      7'd53: rom_code = 3'd7;
      7'd54: rom_code = 3'd1;
      7'd56: rom_code = 3'd1;
      7'd57: rom_code = 3'd1;
      7'd58: rom_code = 3'd5;
      7'd59: rom_code = 3'd6;
      7'd60: rom_code = 3'd3;
      7'd61: rom_code = 3'd7;
      7'd62: rom_code = 3'd7;
      7'd63: rom_code = 3'd2;
      7'd64: rom_code = 3'd6;
      7'd65: rom_code = 3'd7;
      7'd66: rom_code = 3'd2;
      7'd67: rom_code = 3'd7;
      7'd69: rom_code = 3'd5;
      7'd70: rom_code = 3'd2;
      7'd71: rom_code = 3'd5;
      7'd72: rom_code = 3'd7;
      7'd73: rom_code = 3'd5;
      7'd75: rom_code = 3'd2;
      7'd76: rom_code = 3'd2;
      7'd78: rom_code = 3'd7;
      7'd80: rom_code = 3'd2;
      7'd81: rom_code = 3'd6;
      7'd82: rom_code = 3'd7;
      7'd84: rom_code = 3'd7;
      7'd85: rom_code = 3'd5;
      7'd87: rom_code = 3'd2;
      7'd89: rom_code = 3'd2;
      7'd91: rom_code = 3'd1;
      7'd92: rom_code = 3'd2;
      7'd93: rom_code = 3'd2;
      7'd94: rom_code = 3'd7;
      7'd95: rom_code = 3'd6;
      default: rom_code = 3'd0;
    endcase
  end
  neat_pot3_nrn u_nrn (
    .mac_clk(mac_clk), .reset(reset), .rom_en(rom_en), .mac_en(mac_en),
    .rom_code(rom_code), .d_sign(d_sign), .d_mag(d_mag), .acc(acc)
  );
endmodule

(* keep_hierarchy *)
module neat_l2_nrn_12 (
  input  wire               mac_clk,
  input  wire               reset,
  input  wire               rom_en,
  input  wire               mac_en,
  input  wire [6:0]         rom_addr,
  input  wire               d_sign,
  input  wire [7:0]         d_mag,
  output wire signed [15:0] acc
);
  reg [2:0] rom_code;
  always @* begin
    case (rom_addr)
      7'd 2: rom_code = 3'd1;
      7'd 3: rom_code = 3'd2;
      7'd 4: rom_code = 3'd2;
      7'd 5: rom_code = 3'd2;
      7'd 6: rom_code = 3'd6;
      7'd 7: rom_code = 3'd6;
      7'd 8: rom_code = 3'd5;
      7'd 9: rom_code = 3'd5;
      7'd10: rom_code = 3'd3;
      7'd12: rom_code = 3'd5;
      7'd13: rom_code = 3'd2;
      7'd14: rom_code = 3'd3;
      7'd16: rom_code = 3'd5;
      7'd17: rom_code = 3'd1;
      7'd18: rom_code = 3'd2;
      7'd20: rom_code = 3'd1;
      7'd21: rom_code = 3'd6;
      7'd22: rom_code = 3'd2;
      7'd23: rom_code = 3'd6;
      7'd24: rom_code = 3'd7;
      7'd25: rom_code = 3'd6;
      7'd27: rom_code = 3'd6;
      7'd28: rom_code = 3'd1;
      7'd29: rom_code = 3'd6;
      7'd30: rom_code = 3'd7;
      7'd31: rom_code = 3'd7;
      7'd32: rom_code = 3'd1;
      7'd33: rom_code = 3'd1;
      7'd35: rom_code = 3'd7;
      7'd37: rom_code = 3'd2;
      7'd38: rom_code = 3'd1;
      7'd40: rom_code = 3'd3;
      7'd41: rom_code = 3'd7;
      7'd42: rom_code = 3'd7;
      7'd43: rom_code = 3'd3;
      7'd45: rom_code = 3'd2;
      7'd46: rom_code = 3'd6;
      7'd47: rom_code = 3'd3;
      7'd48: rom_code = 3'd2;
      7'd49: rom_code = 3'd3;
      7'd51: rom_code = 3'd1;
      7'd52: rom_code = 3'd6;
      7'd54: rom_code = 3'd3;
      7'd55: rom_code = 3'd2;
      7'd56: rom_code = 3'd1;
      7'd57: rom_code = 3'd2;
      7'd58: rom_code = 3'd3;
      7'd59: rom_code = 3'd6;
      7'd60: rom_code = 3'd6;
      7'd61: rom_code = 3'd7;
      7'd62: rom_code = 3'd6;
      7'd63: rom_code = 3'd6;
      7'd64: rom_code = 3'd7;
      7'd65: rom_code = 3'd3;
      7'd67: rom_code = 3'd5;
      7'd69: rom_code = 3'd6;
      7'd71: rom_code = 3'd6;
      7'd72: rom_code = 3'd6;
      7'd73: rom_code = 3'd1;
      7'd74: rom_code = 3'd3;
      7'd75: rom_code = 3'd3;
      7'd76: rom_code = 3'd6;
      7'd77: rom_code = 3'd1;
      7'd78: rom_code = 3'd6;
      7'd80: rom_code = 3'd5;
      7'd81: rom_code = 3'd2;
      7'd82: rom_code = 3'd7;
      7'd84: rom_code = 3'd5;
      7'd85: rom_code = 3'd5;
      7'd86: rom_code = 3'd1;
      7'd87: rom_code = 3'd6;
      7'd88: rom_code = 3'd7;
      7'd89: rom_code = 3'd2;
      7'd90: rom_code = 3'd1;
      7'd91: rom_code = 3'd3;
      7'd92: rom_code = 3'd2;
      7'd93: rom_code = 3'd6;
      7'd95: rom_code = 3'd5;
      default: rom_code = 3'd0;
    endcase
  end
  neat_pot3_nrn u_nrn (
    .mac_clk(mac_clk), .reset(reset), .rom_en(rom_en), .mac_en(mac_en),
    .rom_code(rom_code), .d_sign(d_sign), .d_mag(d_mag), .acc(acc)
  );
endmodule

(* keep_hierarchy *)
module neat_l2_nrn_13 (
  input  wire               mac_clk,
  input  wire               reset,
  input  wire               rom_en,
  input  wire               mac_en,
  input  wire [6:0]         rom_addr,
  input  wire               d_sign,
  input  wire [7:0]         d_mag,
  output wire signed [15:0] acc
);
  reg [2:0] rom_code;
  always @* begin
    case (rom_addr)
      7'd 1: rom_code = 3'd7;
      7'd 2: rom_code = 3'd5;
      7'd 3: rom_code = 3'd1;
      7'd 4: rom_code = 3'd2;
      7'd 5: rom_code = 3'd3;
      7'd 6: rom_code = 3'd7;
      7'd 7: rom_code = 3'd7;
      7'd 8: rom_code = 3'd2;
      7'd 9: rom_code = 3'd5;
      7'd10: rom_code = 3'd2;
      7'd11: rom_code = 3'd2;
      7'd12: rom_code = 3'd5;
      7'd13: rom_code = 3'd3;
      7'd15: rom_code = 3'd7;
      7'd16: rom_code = 3'd5;
      7'd17: rom_code = 3'd1;
      7'd19: rom_code = 3'd6;
      7'd21: rom_code = 3'd5;
      7'd23: rom_code = 3'd7;
      7'd25: rom_code = 3'd2;
      7'd26: rom_code = 3'd2;
      7'd27: rom_code = 3'd5;
      7'd28: rom_code = 3'd2;
      7'd29: rom_code = 3'd6;
      7'd30: rom_code = 3'd7;
      7'd31: rom_code = 3'd6;
      7'd33: rom_code = 3'd1;
      7'd35: rom_code = 3'd7;
      7'd37: rom_code = 3'd1;
      7'd39: rom_code = 3'd1;
      7'd40: rom_code = 3'd1;
      7'd41: rom_code = 3'd7;
      7'd44: rom_code = 3'd3;
      7'd45: rom_code = 3'd2;
      7'd46: rom_code = 3'd5;
      7'd47: rom_code = 3'd3;
      7'd48: rom_code = 3'd6;
      7'd49: rom_code = 3'd1;
      7'd50: rom_code = 3'd5;
      7'd51: rom_code = 3'd6;
      7'd52: rom_code = 3'd6;
      7'd53: rom_code = 3'd7;
      7'd54: rom_code = 3'd1;
      7'd56: rom_code = 3'd2;
      7'd57: rom_code = 3'd1;
      7'd58: rom_code = 3'd2;
      7'd59: rom_code = 3'd7;
      7'd60: rom_code = 3'd1;
      7'd61: rom_code = 3'd7;
      7'd62: rom_code = 3'd7;
      7'd64: rom_code = 3'd5;
      7'd65: rom_code = 3'd1;
      7'd66: rom_code = 3'd3;
      7'd67: rom_code = 3'd7;
      7'd68: rom_code = 3'd5;
      7'd69: rom_code = 3'd1;
      7'd70: rom_code = 3'd2;
      7'd71: rom_code = 3'd7;
      7'd72: rom_code = 3'd7;
      7'd73: rom_code = 3'd5;
      7'd75: rom_code = 3'd3;
      7'd77: rom_code = 3'd1;
      7'd78: rom_code = 3'd2;
      7'd80: rom_code = 3'd5;
      7'd82: rom_code = 3'd3;
      7'd84: rom_code = 3'd7;
      7'd85: rom_code = 3'd6;
      7'd86: rom_code = 3'd5;
      7'd87: rom_code = 3'd5;
      7'd88: rom_code = 3'd7;
      7'd89: rom_code = 3'd1;
      7'd91: rom_code = 3'd2;
      7'd92: rom_code = 3'd2;
      7'd94: rom_code = 3'd2;
      default: rom_code = 3'd0;
    endcase
  end
  neat_pot3_nrn u_nrn (
    .mac_clk(mac_clk), .reset(reset), .rom_en(rom_en), .mac_en(mac_en),
    .rom_code(rom_code), .d_sign(d_sign), .d_mag(d_mag), .acc(acc)
  );
endmodule

(* keep_hierarchy *)
module neat_l2_nrn_14 (
  input  wire               mac_clk,
  input  wire               reset,
  input  wire               rom_en,
  input  wire               mac_en,
  input  wire [6:0]         rom_addr,
  input  wire               d_sign,
  input  wire [7:0]         d_mag,
  output wire signed [15:0] acc
);
  reg [2:0] rom_code;
  always @* begin
    case (rom_addr)
      7'd 0: rom_code = 3'd2;
      7'd 1: rom_code = 3'd2;
      7'd 2: rom_code = 3'd7;
      7'd 3: rom_code = 3'd7;
      7'd 5: rom_code = 3'd7;
      7'd 6: rom_code = 3'd1;
      7'd 7: rom_code = 3'd7;
      7'd 8: rom_code = 3'd5;
      7'd 9: rom_code = 3'd3;
      7'd10: rom_code = 3'd7;
      7'd11: rom_code = 3'd3;
      7'd12: rom_code = 3'd6;
      7'd13: rom_code = 3'd6;
      7'd14: rom_code = 3'd2;
      7'd15: rom_code = 3'd5;
      7'd16: rom_code = 3'd6;
      7'd17: rom_code = 3'd2;
      7'd18: rom_code = 3'd3;
      7'd19: rom_code = 3'd3;
      7'd20: rom_code = 3'd3;
      7'd21: rom_code = 3'd3;
      7'd23: rom_code = 3'd7;
      7'd24: rom_code = 3'd2;
      7'd25: rom_code = 3'd5;
      7'd26: rom_code = 3'd2;
      7'd27: rom_code = 3'd6;
      7'd28: rom_code = 3'd7;
      7'd29: rom_code = 3'd3;
      7'd31: rom_code = 3'd7;
      7'd32: rom_code = 3'd1;
      7'd33: rom_code = 3'd5;
      7'd34: rom_code = 3'd7;
      7'd35: rom_code = 3'd7;
      7'd36: rom_code = 3'd7;
      7'd37: rom_code = 3'd2;
      7'd39: rom_code = 3'd2;
      7'd40: rom_code = 3'd1;
      7'd41: rom_code = 3'd6;
      7'd42: rom_code = 3'd7;
      7'd43: rom_code = 3'd3;
      7'd44: rom_code = 3'd3;
      7'd45: rom_code = 3'd2;
      7'd46: rom_code = 3'd2;
      7'd47: rom_code = 3'd7;
      7'd48: rom_code = 3'd1;
      7'd49: rom_code = 3'd3;
      7'd50: rom_code = 3'd7;
      7'd51: rom_code = 3'd6;
      7'd52: rom_code = 3'd6;
      7'd53: rom_code = 3'd7;
      7'd54: rom_code = 3'd2;
      7'd56: rom_code = 3'd1;
      7'd57: rom_code = 3'd1;
      7'd58: rom_code = 3'd2;
      7'd59: rom_code = 3'd6;
      7'd60: rom_code = 3'd2;
      7'd61: rom_code = 3'd7;
      7'd62: rom_code = 3'd5;
      7'd63: rom_code = 3'd6;
      7'd64: rom_code = 3'd2;
      7'd66: rom_code = 3'd5;
      7'd67: rom_code = 3'd6;
      7'd68: rom_code = 3'd3;
      7'd69: rom_code = 3'd7;
      7'd70: rom_code = 3'd6;
      7'd71: rom_code = 3'd2;
      7'd73: rom_code = 3'd1;
      7'd74: rom_code = 3'd6;
      7'd75: rom_code = 3'd7;
      7'd76: rom_code = 3'd7;
      7'd77: rom_code = 3'd7;
      7'd78: rom_code = 3'd7;
      7'd79: rom_code = 3'd7;
      7'd80: rom_code = 3'd1;
      7'd81: rom_code = 3'd5;
      7'd82: rom_code = 3'd7;
      7'd83: rom_code = 3'd2;
      7'd84: rom_code = 3'd7;
      7'd85: rom_code = 3'd3;
      7'd86: rom_code = 3'd1;
      7'd87: rom_code = 3'd7;
      7'd88: rom_code = 3'd6;
      7'd89: rom_code = 3'd6;
      7'd90: rom_code = 3'd1;
      7'd91: rom_code = 3'd5;
      7'd92: rom_code = 3'd1;
      7'd93: rom_code = 3'd7;
      7'd94: rom_code = 3'd5;
      7'd95: rom_code = 3'd2;
      default: rom_code = 3'd0;
    endcase
  end
  neat_pot3_nrn u_nrn (
    .mac_clk(mac_clk), .reset(reset), .rom_en(rom_en), .mac_en(mac_en),
    .rom_code(rom_code), .d_sign(d_sign), .d_mag(d_mag), .acc(acc)
  );
endmodule

(* keep_hierarchy *)
module neat_l2_nrn_15 (
  input  wire               mac_clk,
  input  wire               reset,
  input  wire               rom_en,
  input  wire               mac_en,
  input  wire [6:0]         rom_addr,
  input  wire               d_sign,
  input  wire [7:0]         d_mag,
  output wire signed [15:0] acc
);
  reg [2:0] rom_code;
  always @* begin
    case (rom_addr)
      7'd 0: rom_code = 3'd7;
      7'd 1: rom_code = 3'd7;
      7'd 2: rom_code = 3'd6;
      7'd 4: rom_code = 3'd2;
      7'd 5: rom_code = 3'd5;
      7'd 6: rom_code = 3'd1;
      7'd 8: rom_code = 3'd5;
      7'd 9: rom_code = 3'd5;
      7'd10: rom_code = 3'd2;
      7'd11: rom_code = 3'd2;
      7'd12: rom_code = 3'd6;
      7'd13: rom_code = 3'd6;
      7'd15: rom_code = 3'd1;
      7'd16: rom_code = 3'd5;
      7'd17: rom_code = 3'd6;
      7'd18: rom_code = 3'd7;
      7'd20: rom_code = 3'd7;
      7'd21: rom_code = 3'd6;
      7'd22: rom_code = 3'd5;
      7'd23: rom_code = 3'd7;
      7'd24: rom_code = 3'd3;
      7'd25: rom_code = 3'd1;
      7'd26: rom_code = 3'd6;
      7'd28: rom_code = 3'd7;
      7'd29: rom_code = 3'd5;
      7'd30: rom_code = 3'd2;
      7'd31: rom_code = 3'd2;
      7'd32: rom_code = 3'd2;
      7'd33: rom_code = 3'd1;
      7'd34: rom_code = 3'd5;
      7'd36: rom_code = 3'd6;
      7'd37: rom_code = 3'd6;
      7'd38: rom_code = 3'd1;
      7'd39: rom_code = 3'd6;
      7'd40: rom_code = 3'd3;
      7'd41: rom_code = 3'd3;
      7'd42: rom_code = 3'd7;
      7'd44: rom_code = 3'd1;
      7'd45: rom_code = 3'd6;
      7'd46: rom_code = 3'd7;
      7'd47: rom_code = 3'd3;
      7'd48: rom_code = 3'd5;
      7'd49: rom_code = 3'd2;
      7'd50: rom_code = 3'd1;
      7'd51: rom_code = 3'd2;
      7'd52: rom_code = 3'd7;
      7'd53: rom_code = 3'd6;
      7'd55: rom_code = 3'd5;
      7'd56: rom_code = 3'd2;
      7'd59: rom_code = 3'd6;
      7'd62: rom_code = 3'd7;
      7'd63: rom_code = 3'd2;
      7'd64: rom_code = 3'd5;
      7'd65: rom_code = 3'd6;
      7'd66: rom_code = 3'd1;
      7'd67: rom_code = 3'd7;
      7'd69: rom_code = 3'd6;
      7'd70: rom_code = 3'd1;
      7'd71: rom_code = 3'd6;
      7'd72: rom_code = 3'd5;
      7'd73: rom_code = 3'd6;
      7'd75: rom_code = 3'd5;
      7'd76: rom_code = 3'd5;
      7'd77: rom_code = 3'd2;
      7'd78: rom_code = 3'd5;
      7'd81: rom_code = 3'd5;
      7'd82: rom_code = 3'd6;
      7'd83: rom_code = 3'd6;
      7'd84: rom_code = 3'd6;
      7'd85: rom_code = 3'd1;
      7'd86: rom_code = 3'd5;
      7'd88: rom_code = 3'd1;
      7'd89: rom_code = 3'd2;
      7'd90: rom_code = 3'd1;
      7'd91: rom_code = 3'd2;
      7'd92: rom_code = 3'd3;
      7'd93: rom_code = 3'd1;
      7'd94: rom_code = 3'd5;
      7'd95: rom_code = 3'd5;
      default: rom_code = 3'd0;
    endcase
  end
  neat_pot3_nrn u_nrn (
    .mac_clk(mac_clk), .reset(reset), .rom_en(rom_en), .mac_en(mac_en),
    .rom_code(rom_code), .d_sign(d_sign), .d_mag(d_mag), .acc(acc)
  );
endmodule

(* keep_hierarchy *)
module neat_l2_nrn_16 (
  input  wire               mac_clk,
  input  wire               reset,
  input  wire               rom_en,
  input  wire               mac_en,
  input  wire [6:0]         rom_addr,
  input  wire               d_sign,
  input  wire [7:0]         d_mag,
  output wire signed [15:0] acc
);
  reg [2:0] rom_code;
  always @* begin
    case (rom_addr)
      7'd 1: rom_code = 3'd7;
      7'd 2: rom_code = 3'd6;
      7'd 3: rom_code = 3'd1;
      7'd 4: rom_code = 3'd2;
      7'd 6: rom_code = 3'd5;
      7'd 7: rom_code = 3'd5;
      7'd 8: rom_code = 3'd2;
      7'd10: rom_code = 3'd2;
      7'd11: rom_code = 3'd5;
      7'd12: rom_code = 3'd1;
      7'd13: rom_code = 3'd2;
      7'd15: rom_code = 3'd1;
      7'd16: rom_code = 3'd1;
      7'd17: rom_code = 3'd2;
      7'd18: rom_code = 3'd5;
      7'd20: rom_code = 3'd6;
      7'd21: rom_code = 3'd6;
      7'd22: rom_code = 3'd1;
      7'd23: rom_code = 3'd7;
      7'd24: rom_code = 3'd5;
      7'd25: rom_code = 3'd1;
      7'd26: rom_code = 3'd2;
      7'd27: rom_code = 3'd5;
      7'd28: rom_code = 3'd2;
      7'd29: rom_code = 3'd5;
      7'd31: rom_code = 3'd6;
      7'd33: rom_code = 3'd5;
      7'd34: rom_code = 3'd5;
      7'd35: rom_code = 3'd7;
      7'd36: rom_code = 3'd7;
      7'd37: rom_code = 3'd5;
      7'd38: rom_code = 3'd7;
      7'd39: rom_code = 3'd3;
      7'd40: rom_code = 3'd5;
      7'd41: rom_code = 3'd5;
      7'd42: rom_code = 3'd7;
      7'd43: rom_code = 3'd1;
      7'd44: rom_code = 3'd1;
      7'd45: rom_code = 3'd2;
      7'd47: rom_code = 3'd1;
      7'd48: rom_code = 3'd5;
      7'd49: rom_code = 3'd2;
      7'd50: rom_code = 3'd1;
      7'd51: rom_code = 3'd1;
      7'd53: rom_code = 3'd6;
      7'd54: rom_code = 3'd1;
      7'd56: rom_code = 3'd1;
      7'd57: rom_code = 3'd5;
      7'd59: rom_code = 3'd6;
      7'd60: rom_code = 3'd6;
      7'd61: rom_code = 3'd6;
      7'd62: rom_code = 3'd7;
      7'd63: rom_code = 3'd5;
      7'd64: rom_code = 3'd5;
      7'd66: rom_code = 3'd6;
      7'd67: rom_code = 3'd6;
      7'd69: rom_code = 3'd2;
      7'd70: rom_code = 3'd2;
      7'd71: rom_code = 3'd7;
      7'd72: rom_code = 3'd1;
      7'd73: rom_code = 3'd6;
      7'd74: rom_code = 3'd2;
      7'd75: rom_code = 3'd1;
      7'd76: rom_code = 3'd3;
      7'd77: rom_code = 3'd6;
      7'd78: rom_code = 3'd1;
      7'd79: rom_code = 3'd6;
      7'd80: rom_code = 3'd6;
      7'd81: rom_code = 3'd2;
      7'd82: rom_code = 3'd5;
      7'd83: rom_code = 3'd5;
      7'd84: rom_code = 3'd7;
      7'd85: rom_code = 3'd7;
      7'd86: rom_code = 3'd1;
      7'd87: rom_code = 3'd5;
      7'd88: rom_code = 3'd6;
      7'd90: rom_code = 3'd2;
      7'd91: rom_code = 3'd2;
      7'd92: rom_code = 3'd2;
      7'd93: rom_code = 3'd6;
      7'd94: rom_code = 3'd6;
      7'd95: rom_code = 3'd3;
      default: rom_code = 3'd0;
    endcase
  end
  neat_pot3_nrn u_nrn (
    .mac_clk(mac_clk), .reset(reset), .rom_en(rom_en), .mac_en(mac_en),
    .rom_code(rom_code), .d_sign(d_sign), .d_mag(d_mag), .acc(acc)
  );
endmodule

(* keep_hierarchy *)
module neat_l2_nrn_17 (
  input  wire               mac_clk,
  input  wire               reset,
  input  wire               rom_en,
  input  wire               mac_en,
  input  wire [6:0]         rom_addr,
  input  wire               d_sign,
  input  wire [7:0]         d_mag,
  output wire signed [15:0] acc
);
  reg [2:0] rom_code;
  always @* begin
    case (rom_addr)
      7'd 0: rom_code = 3'd2;
      7'd 1: rom_code = 3'd6;
      7'd 2: rom_code = 3'd3;
      7'd 3: rom_code = 3'd6;
      7'd 4: rom_code = 3'd1;
      7'd 5: rom_code = 3'd6;
      7'd 6: rom_code = 3'd6;
      7'd 7: rom_code = 3'd5;
      7'd 8: rom_code = 3'd5;
      7'd11: rom_code = 3'd3;
      7'd12: rom_code = 3'd6;
      7'd13: rom_code = 3'd7;
      7'd14: rom_code = 3'd7;
      7'd15: rom_code = 3'd5;
      7'd16: rom_code = 3'd7;
      7'd17: rom_code = 3'd2;
      7'd19: rom_code = 3'd6;
      7'd21: rom_code = 3'd2;
      7'd22: rom_code = 3'd7;
      7'd23: rom_code = 3'd3;
      7'd24: rom_code = 3'd1;
      7'd25: rom_code = 3'd1;
      7'd26: rom_code = 3'd6;
      7'd27: rom_code = 3'd1;
      7'd28: rom_code = 3'd7;
      7'd29: rom_code = 3'd5;
      7'd30: rom_code = 3'd1;
      7'd31: rom_code = 3'd6;
      7'd32: rom_code = 3'd7;
      7'd33: rom_code = 3'd2;
      7'd34: rom_code = 3'd5;
      7'd36: rom_code = 3'd1;
      7'd37: rom_code = 3'd6;
      7'd38: rom_code = 3'd5;
      7'd39: rom_code = 3'd2;
      7'd40: rom_code = 3'd1;
      7'd41: rom_code = 3'd2;
      7'd42: rom_code = 3'd7;
      7'd43: rom_code = 3'd6;
      7'd44: rom_code = 3'd5;
      7'd45: rom_code = 3'd7;
      7'd46: rom_code = 3'd3;
      7'd47: rom_code = 3'd7;
      7'd48: rom_code = 3'd7;
      7'd49: rom_code = 3'd2;
      7'd50: rom_code = 3'd2;
      7'd51: rom_code = 3'd1;
      7'd52: rom_code = 3'd7;
      7'd53: rom_code = 3'd7;
      7'd54: rom_code = 3'd2;
      7'd55: rom_code = 3'd1;
      7'd57: rom_code = 3'd2;
      7'd59: rom_code = 3'd6;
      7'd60: rom_code = 3'd3;
      7'd61: rom_code = 3'd7;
      7'd62: rom_code = 3'd1;
      7'd63: rom_code = 3'd2;
      7'd65: rom_code = 3'd6;
      7'd66: rom_code = 3'd1;
      7'd67: rom_code = 3'd7;
      7'd68: rom_code = 3'd1;
      7'd69: rom_code = 3'd1;
      7'd70: rom_code = 3'd6;
      7'd71: rom_code = 3'd5;
      7'd72: rom_code = 3'd5;
      7'd73: rom_code = 3'd3;
      7'd74: rom_code = 3'd5;
      7'd75: rom_code = 3'd1;
      7'd76: rom_code = 3'd6;
      7'd77: rom_code = 3'd2;
      7'd78: rom_code = 3'd7;
      7'd79: rom_code = 3'd7;
      7'd80: rom_code = 3'd2;
      7'd81: rom_code = 3'd6;
      7'd82: rom_code = 3'd7;
      7'd83: rom_code = 3'd2;
      7'd84: rom_code = 3'd6;
      7'd85: rom_code = 3'd1;
      7'd86: rom_code = 3'd1;
      7'd87: rom_code = 3'd6;
      7'd88: rom_code = 3'd1;
      7'd89: rom_code = 3'd1;
      7'd91: rom_code = 3'd6;
      7'd92: rom_code = 3'd1;
      7'd93: rom_code = 3'd7;
      7'd94: rom_code = 3'd6;
      7'd95: rom_code = 3'd7;
      default: rom_code = 3'd0;
    endcase
  end
  neat_pot3_nrn u_nrn (
    .mac_clk(mac_clk), .reset(reset), .rom_en(rom_en), .mac_en(mac_en),
    .rom_code(rom_code), .d_sign(d_sign), .d_mag(d_mag), .acc(acc)
  );
endmodule

(* keep_hierarchy *)
module neat_l2_nrn_18 (
  input  wire               mac_clk,
  input  wire               reset,
  input  wire               rom_en,
  input  wire               mac_en,
  input  wire [6:0]         rom_addr,
  input  wire               d_sign,
  input  wire [7:0]         d_mag,
  output wire signed [15:0] acc
);
  reg [2:0] rom_code;
  always @* begin
    case (rom_addr)
      7'd 1: rom_code = 3'd6;
      7'd 2: rom_code = 3'd3;
      7'd 3: rom_code = 3'd2;
      7'd 5: rom_code = 3'd3;
      7'd 6: rom_code = 3'd7;
      7'd 7: rom_code = 3'd1;
      7'd 9: rom_code = 3'd7;
      7'd11: rom_code = 3'd5;
      7'd12: rom_code = 3'd5;
      7'd13: rom_code = 3'd3;
      7'd14: rom_code = 3'd1;
      7'd16: rom_code = 3'd5;
      7'd17: rom_code = 3'd3;
      7'd18: rom_code = 3'd5;
      7'd19: rom_code = 3'd5;
      7'd21: rom_code = 3'd5;
      7'd22: rom_code = 3'd5;
      7'd23: rom_code = 3'd7;
      7'd25: rom_code = 3'd6;
      7'd26: rom_code = 3'd7;
      7'd27: rom_code = 3'd1;
      7'd28: rom_code = 3'd2;
      7'd32: rom_code = 3'd6;
      7'd33: rom_code = 3'd5;
      7'd34: rom_code = 3'd2;
      7'd36: rom_code = 3'd6;
      7'd37: rom_code = 3'd2;
      7'd38: rom_code = 3'd1;
      7'd39: rom_code = 3'd7;
      7'd40: rom_code = 3'd2;
      7'd41: rom_code = 3'd1;
      7'd43: rom_code = 3'd2;
      7'd44: rom_code = 3'd5;
      7'd45: rom_code = 3'd1;
      7'd46: rom_code = 3'd6;
      7'd47: rom_code = 3'd2;
      7'd48: rom_code = 3'd6;
      7'd49: rom_code = 3'd5;
      7'd51: rom_code = 3'd2;
      7'd52: rom_code = 3'd6;
      7'd53: rom_code = 3'd1;
      7'd54: rom_code = 3'd7;
      7'd55: rom_code = 3'd2;
      7'd56: rom_code = 3'd7;
      7'd57: rom_code = 3'd1;
      7'd58: rom_code = 3'd5;
      7'd59: rom_code = 3'd6;
      7'd60: rom_code = 3'd6;
      7'd61: rom_code = 3'd2;
      7'd62: rom_code = 3'd6;
      7'd63: rom_code = 3'd5;
      7'd65: rom_code = 3'd6;
      7'd66: rom_code = 3'd6;
      7'd67: rom_code = 3'd6;
      7'd68: rom_code = 3'd2;
      7'd69: rom_code = 3'd2;
      7'd72: rom_code = 3'd7;
      7'd73: rom_code = 3'd5;
      7'd74: rom_code = 3'd5;
      7'd75: rom_code = 3'd1;
      7'd76: rom_code = 3'd7;
      7'd77: rom_code = 3'd5;
      7'd78: rom_code = 3'd2;
      7'd80: rom_code = 3'd2;
      7'd82: rom_code = 3'd6;
      7'd83: rom_code = 3'd2;
      7'd84: rom_code = 3'd7;
      7'd85: rom_code = 3'd7;
      7'd86: rom_code = 3'd7;
      7'd87: rom_code = 3'd3;
      7'd88: rom_code = 3'd7;
      7'd89: rom_code = 3'd1;
      7'd90: rom_code = 3'd6;
      7'd91: rom_code = 3'd1;
      7'd92: rom_code = 3'd2;
      7'd93: rom_code = 3'd2;
      7'd94: rom_code = 3'd6;
      7'd95: rom_code = 3'd2;
      default: rom_code = 3'd0;
    endcase
  end
  neat_pot3_nrn u_nrn (
    .mac_clk(mac_clk), .reset(reset), .rom_en(rom_en), .mac_en(mac_en),
    .rom_code(rom_code), .d_sign(d_sign), .d_mag(d_mag), .acc(acc)
  );
endmodule

(* keep_hierarchy *)
module neat_l2_nrn_19 (
  input  wire               mac_clk,
  input  wire               reset,
  input  wire               rom_en,
  input  wire               mac_en,
  input  wire [6:0]         rom_addr,
  input  wire               d_sign,
  input  wire [7:0]         d_mag,
  output wire signed [15:0] acc
);
  reg [2:0] rom_code;
  always @* begin
    case (rom_addr)
      7'd 0: rom_code = 3'd6;
      7'd 1: rom_code = 3'd2;
      7'd 2: rom_code = 3'd2;
      7'd 3: rom_code = 3'd3;
      7'd 5: rom_code = 3'd3;
      7'd 6: rom_code = 3'd7;
      7'd 7: rom_code = 3'd2;
      7'd 8: rom_code = 3'd5;
      7'd 9: rom_code = 3'd5;
      7'd10: rom_code = 3'd3;
      7'd11: rom_code = 3'd6;
      7'd12: rom_code = 3'd5;
      7'd13: rom_code = 3'd3;
      7'd14: rom_code = 3'd1;
      7'd15: rom_code = 3'd6;
      7'd16: rom_code = 3'd6;
      7'd17: rom_code = 3'd1;
      7'd19: rom_code = 3'd7;
      7'd20: rom_code = 3'd6;
      7'd21: rom_code = 3'd2;
      7'd22: rom_code = 3'd1;
      7'd23: rom_code = 3'd1;
      7'd24: rom_code = 3'd5;
      7'd25: rom_code = 3'd6;
      7'd27: rom_code = 3'd1;
      7'd28: rom_code = 3'd5;
      7'd32: rom_code = 3'd7;
      7'd33: rom_code = 3'd1;
      7'd34: rom_code = 3'd3;
      7'd35: rom_code = 3'd5;
      7'd36: rom_code = 3'd6;
      7'd37: rom_code = 3'd6;
      7'd39: rom_code = 3'd6;
      7'd40: rom_code = 3'd1;
      7'd41: rom_code = 3'd2;
      7'd42: rom_code = 3'd1;
      7'd43: rom_code = 3'd1;
      7'd44: rom_code = 3'd3;
      7'd45: rom_code = 3'd1;
      7'd46: rom_code = 3'd6;
      7'd47: rom_code = 3'd3;
      7'd48: rom_code = 3'd6;
      7'd49: rom_code = 3'd6;
      7'd50: rom_code = 3'd1;
      7'd51: rom_code = 3'd3;
      7'd52: rom_code = 3'd2;
      7'd53: rom_code = 3'd2;
      7'd54: rom_code = 3'd6;
      7'd55: rom_code = 3'd5;
      7'd56: rom_code = 3'd7;
      7'd57: rom_code = 3'd2;
      7'd58: rom_code = 3'd2;
      7'd59: rom_code = 3'd7;
      7'd60: rom_code = 3'd7;
      7'd61: rom_code = 3'd6;
      7'd62: rom_code = 3'd7;
      7'd63: rom_code = 3'd1;
      7'd65: rom_code = 3'd6;
      7'd67: rom_code = 3'd6;
      7'd68: rom_code = 3'd2;
      7'd69: rom_code = 3'd5;
      7'd70: rom_code = 3'd2;
      7'd71: rom_code = 3'd5;
      7'd73: rom_code = 3'd5;
      7'd74: rom_code = 3'd5;
      7'd77: rom_code = 3'd6;
      7'd78: rom_code = 3'd3;
      7'd79: rom_code = 3'd5;
      7'd81: rom_code = 3'd1;
      7'd83: rom_code = 3'd2;
      7'd85: rom_code = 3'd6;
      7'd86: rom_code = 3'd5;
      7'd87: rom_code = 3'd1;
      7'd88: rom_code = 3'd7;
      7'd89: rom_code = 3'd1;
      7'd90: rom_code = 3'd2;
      7'd91: rom_code = 3'd2;
      7'd92: rom_code = 3'd1;
      7'd94: rom_code = 3'd5;
      7'd95: rom_code = 3'd7;
      default: rom_code = 3'd0;
    endcase
  end
  neat_pot3_nrn u_nrn (
    .mac_clk(mac_clk), .reset(reset), .rom_en(rom_en), .mac_en(mac_en),
    .rom_code(rom_code), .d_sign(d_sign), .d_mag(d_mag), .acc(acc)
  );
endmodule

(* keep_hierarchy *)
module neat_l2_nrn_20 (
  input  wire               mac_clk,
  input  wire               reset,
  input  wire               rom_en,
  input  wire               mac_en,
  input  wire [6:0]         rom_addr,
  input  wire               d_sign,
  input  wire [7:0]         d_mag,
  output wire signed [15:0] acc
);
  reg [2:0] rom_code;
  always @* begin
    case (rom_addr)
      7'd 0: rom_code = 3'd7;
      7'd 1: rom_code = 3'd7;
      7'd 2: rom_code = 3'd1;
      7'd 3: rom_code = 3'd2;
      7'd 4: rom_code = 3'd2;
      7'd 5: rom_code = 3'd6;
      7'd 6: rom_code = 3'd5;
      7'd 7: rom_code = 3'd5;
      7'd 8: rom_code = 3'd6;
      7'd 9: rom_code = 3'd6;
      7'd10: rom_code = 3'd3;
      7'd11: rom_code = 3'd3;
      7'd12: rom_code = 3'd1;
      7'd14: rom_code = 3'd7;
      7'd15: rom_code = 3'd7;
      7'd16: rom_code = 3'd5;
      7'd17: rom_code = 3'd5;
      7'd18: rom_code = 3'd6;
      7'd19: rom_code = 3'd1;
      7'd20: rom_code = 3'd5;
      7'd21: rom_code = 3'd1;
      7'd22: rom_code = 3'd2;
      7'd23: rom_code = 3'd7;
      7'd26: rom_code = 3'd6;
      7'd28: rom_code = 3'd7;
      7'd29: rom_code = 3'd2;
      7'd30: rom_code = 3'd6;
      7'd31: rom_code = 3'd2;
      7'd32: rom_code = 3'd6;
      7'd33: rom_code = 3'd1;
      7'd34: rom_code = 3'd7;
      7'd35: rom_code = 3'd3;
      7'd36: rom_code = 3'd2;
      7'd37: rom_code = 3'd2;
      7'd38: rom_code = 3'd3;
      7'd39: rom_code = 3'd7;
      7'd41: rom_code = 3'd3;
      7'd42: rom_code = 3'd7;
      7'd43: rom_code = 3'd1;
      7'd44: rom_code = 3'd2;
      7'd46: rom_code = 3'd6;
      7'd47: rom_code = 3'd3;
      7'd48: rom_code = 3'd7;
      7'd49: rom_code = 3'd2;
      7'd50: rom_code = 3'd6;
      7'd51: rom_code = 3'd1;
      7'd52: rom_code = 3'd6;
      7'd53: rom_code = 3'd7;
      7'd54: rom_code = 3'd6;
      7'd55: rom_code = 3'd5;
      7'd56: rom_code = 3'd5;
      7'd57: rom_code = 3'd2;
      7'd58: rom_code = 3'd6;
      7'd59: rom_code = 3'd6;
      7'd60: rom_code = 3'd5;
      7'd61: rom_code = 3'd7;
      7'd62: rom_code = 3'd7;
      7'd63: rom_code = 3'd3;
      7'd64: rom_code = 3'd2;
      7'd66: rom_code = 3'd2;
      7'd67: rom_code = 3'd7;
      7'd68: rom_code = 3'd1;
      7'd69: rom_code = 3'd7;
      7'd71: rom_code = 3'd5;
      7'd72: rom_code = 3'd7;
      7'd73: rom_code = 3'd7;
      7'd74: rom_code = 3'd1;
      7'd75: rom_code = 3'd1;
      7'd76: rom_code = 3'd1;
      7'd77: rom_code = 3'd2;
      7'd78: rom_code = 3'd7;
      7'd79: rom_code = 3'd5;
      7'd80: rom_code = 3'd1;
      7'd81: rom_code = 3'd1;
      7'd82: rom_code = 3'd6;
      7'd83: rom_code = 3'd5;
      7'd84: rom_code = 3'd3;
      7'd85: rom_code = 3'd2;
      7'd86: rom_code = 3'd7;
      7'd87: rom_code = 3'd1;
      7'd88: rom_code = 3'd1;
      7'd89: rom_code = 3'd3;
      7'd90: rom_code = 3'd1;
      7'd91: rom_code = 3'd2;
      7'd93: rom_code = 3'd2;
      7'd94: rom_code = 3'd7;
      7'd95: rom_code = 3'd5;
      default: rom_code = 3'd0;
    endcase
  end
  neat_pot3_nrn u_nrn (
    .mac_clk(mac_clk), .reset(reset), .rom_en(rom_en), .mac_en(mac_en),
    .rom_code(rom_code), .d_sign(d_sign), .d_mag(d_mag), .acc(acc)
  );
endmodule

(* keep_hierarchy *)
module neat_l2_nrn_21 (
  input  wire               mac_clk,
  input  wire               reset,
  input  wire               rom_en,
  input  wire               mac_en,
  input  wire [6:0]         rom_addr,
  input  wire               d_sign,
  input  wire [7:0]         d_mag,
  output wire signed [15:0] acc
);
  reg [2:0] rom_code;
  always @* begin
    case (rom_addr)
      7'd 1: rom_code = 3'd1;
      7'd 2: rom_code = 3'd5;
      7'd 3: rom_code = 3'd3;
      7'd 4: rom_code = 3'd6;
      7'd 5: rom_code = 3'd2;
      7'd 6: rom_code = 3'd5;
      7'd 8: rom_code = 3'd6;
      7'd 9: rom_code = 3'd3;
      7'd10: rom_code = 3'd6;
      7'd11: rom_code = 3'd2;
      7'd12: rom_code = 3'd2;
      7'd13: rom_code = 3'd5;
      7'd15: rom_code = 3'd5;
      7'd16: rom_code = 3'd7;
      7'd18: rom_code = 3'd3;
      7'd19: rom_code = 3'd1;
      7'd20: rom_code = 3'd2;
      7'd21: rom_code = 3'd3;
      7'd22: rom_code = 3'd6;
      7'd23: rom_code = 3'd1;
      7'd25: rom_code = 3'd5;
      7'd28: rom_code = 3'd7;
      7'd29: rom_code = 3'd5;
      7'd31: rom_code = 3'd5;
      7'd33: rom_code = 3'd1;
      7'd34: rom_code = 3'd3;
      7'd35: rom_code = 3'd1;
      7'd37: rom_code = 3'd6;
      7'd38: rom_code = 3'd3;
      7'd39: rom_code = 3'd2;
      7'd40: rom_code = 3'd2;
      7'd41: rom_code = 3'd5;
      7'd42: rom_code = 3'd6;
      7'd43: rom_code = 3'd6;
      7'd44: rom_code = 3'd3;
      7'd45: rom_code = 3'd2;
      7'd46: rom_code = 3'd3;
      7'd47: rom_code = 3'd7;
      7'd48: rom_code = 3'd7;
      7'd49: rom_code = 3'd6;
      7'd50: rom_code = 3'd1;
      7'd51: rom_code = 3'd5;
      7'd52: rom_code = 3'd7;
      7'd54: rom_code = 3'd1;
      7'd55: rom_code = 3'd5;
      7'd56: rom_code = 3'd6;
      7'd57: rom_code = 3'd5;
      7'd58: rom_code = 3'd6;
      7'd59: rom_code = 3'd6;
      7'd60: rom_code = 3'd3;
      7'd61: rom_code = 3'd7;
      7'd63: rom_code = 3'd3;
      7'd64: rom_code = 3'd1;
      7'd65: rom_code = 3'd6;
      7'd66: rom_code = 3'd3;
      7'd67: rom_code = 3'd7;
      7'd69: rom_code = 3'd5;
      7'd70: rom_code = 3'd6;
      7'd71: rom_code = 3'd2;
      7'd72: rom_code = 3'd1;
      7'd73: rom_code = 3'd1;
      7'd74: rom_code = 3'd7;
      7'd75: rom_code = 3'd5;
      7'd76: rom_code = 3'd6;
      7'd77: rom_code = 3'd5;
      7'd79: rom_code = 3'd6;
      7'd81: rom_code = 3'd1;
      7'd82: rom_code = 3'd5;
      7'd83: rom_code = 3'd2;
      7'd84: rom_code = 3'd2;
      7'd86: rom_code = 3'd2;
      7'd87: rom_code = 3'd7;
      7'd88: rom_code = 3'd6;
      7'd89: rom_code = 3'd6;
      7'd91: rom_code = 3'd1;
      7'd92: rom_code = 3'd6;
      7'd94: rom_code = 3'd2;
      7'd95: rom_code = 3'd1;
      default: rom_code = 3'd0;
    endcase
  end
  neat_pot3_nrn u_nrn (
    .mac_clk(mac_clk), .reset(reset), .rom_en(rom_en), .mac_en(mac_en),
    .rom_code(rom_code), .d_sign(d_sign), .d_mag(d_mag), .acc(acc)
  );
endmodule

(* keep_hierarchy *)
module neat_l2_nrn_22 (
  input  wire               mac_clk,
  input  wire               reset,
  input  wire               rom_en,
  input  wire               mac_en,
  input  wire [6:0]         rom_addr,
  input  wire               d_sign,
  input  wire [7:0]         d_mag,
  output wire signed [15:0] acc
);
  reg [2:0] rom_code;
  always @* begin
    case (rom_addr)
      7'd 0: rom_code = 3'd5;
      7'd 1: rom_code = 3'd7;
      7'd 3: rom_code = 3'd7;
      7'd 4: rom_code = 3'd1;
      7'd 5: rom_code = 3'd7;
      7'd 6: rom_code = 3'd2;
      7'd 7: rom_code = 3'd5;
      7'd 8: rom_code = 3'd7;
      7'd 9: rom_code = 3'd6;
      7'd10: rom_code = 3'd7;
      7'd11: rom_code = 3'd2;
      7'd12: rom_code = 3'd2;
      7'd13: rom_code = 3'd7;
      7'd15: rom_code = 3'd2;
      7'd16: rom_code = 3'd7;
      7'd18: rom_code = 3'd2;
      7'd19: rom_code = 3'd1;
      7'd20: rom_code = 3'd5;
      7'd21: rom_code = 3'd7;
      7'd22: rom_code = 3'd7;
      7'd23: rom_code = 3'd6;
      7'd24: rom_code = 3'd2;
      7'd26: rom_code = 3'd7;
      7'd27: rom_code = 3'd7;
      7'd28: rom_code = 3'd7;
      7'd29: rom_code = 3'd3;
      7'd30: rom_code = 3'd3;
      7'd31: rom_code = 3'd2;
      7'd32: rom_code = 3'd2;
      7'd33: rom_code = 3'd1;
      7'd35: rom_code = 3'd7;
      7'd36: rom_code = 3'd5;
      7'd37: rom_code = 3'd7;
      7'd38: rom_code = 3'd1;
      7'd40: rom_code = 3'd3;
      7'd41: rom_code = 3'd2;
      7'd42: rom_code = 3'd5;
      7'd43: rom_code = 3'd7;
      7'd44: rom_code = 3'd7;
      7'd45: rom_code = 3'd7;
      7'd46: rom_code = 3'd2;
      7'd47: rom_code = 3'd7;
      7'd48: rom_code = 3'd7;
      7'd49: rom_code = 3'd3;
      7'd50: rom_code = 3'd1;
      7'd51: rom_code = 3'd6;
      7'd52: rom_code = 3'd7;
      7'd53: rom_code = 3'd7;
      7'd54: rom_code = 3'd1;
      7'd55: rom_code = 3'd6;
      7'd56: rom_code = 3'd5;
      7'd58: rom_code = 3'd5;
      7'd59: rom_code = 3'd7;
      7'd60: rom_code = 3'd3;
      7'd61: rom_code = 3'd7;
      7'd62: rom_code = 3'd6;
      7'd65: rom_code = 3'd7;
      7'd66: rom_code = 3'd5;
      7'd67: rom_code = 3'd5;
      7'd68: rom_code = 3'd3;
      7'd69: rom_code = 3'd6;
      7'd70: rom_code = 3'd6;
      7'd72: rom_code = 3'd5;
      7'd73: rom_code = 3'd2;
      7'd74: rom_code = 3'd1;
      7'd75: rom_code = 3'd1;
      7'd76: rom_code = 3'd6;
      7'd77: rom_code = 3'd2;
      7'd78: rom_code = 3'd5;
      7'd79: rom_code = 3'd7;
      7'd80: rom_code = 3'd2;
      7'd81: rom_code = 3'd2;
      7'd82: rom_code = 3'd7;
      7'd83: rom_code = 3'd5;
      7'd84: rom_code = 3'd5;
      7'd85: rom_code = 3'd1;
      7'd86: rom_code = 3'd1;
      7'd87: rom_code = 3'd6;
      7'd88: rom_code = 3'd6;
      7'd89: rom_code = 3'd1;
      7'd90: rom_code = 3'd1;
      7'd91: rom_code = 3'd6;
      7'd92: rom_code = 3'd1;
      7'd93: rom_code = 3'd7;
      7'd94: rom_code = 3'd7;
      7'd95: rom_code = 3'd6;
      default: rom_code = 3'd0;
    endcase
  end
  neat_pot3_nrn u_nrn (
    .mac_clk(mac_clk), .reset(reset), .rom_en(rom_en), .mac_en(mac_en),
    .rom_code(rom_code), .d_sign(d_sign), .d_mag(d_mag), .acc(acc)
  );
endmodule

(* keep_hierarchy *)
module neat_l2_nrn_23 (
  input  wire               mac_clk,
  input  wire               reset,
  input  wire               rom_en,
  input  wire               mac_en,
  input  wire [6:0]         rom_addr,
  input  wire               d_sign,
  input  wire [7:0]         d_mag,
  output wire signed [15:0] acc
);
  reg [2:0] rom_code;
  always @* begin
    case (rom_addr)
      7'd 1: rom_code = 3'd3;
      7'd 3: rom_code = 3'd6;
      7'd 4: rom_code = 3'd5;
      7'd 5: rom_code = 3'd7;
      7'd 6: rom_code = 3'd5;
      7'd 7: rom_code = 3'd6;
      7'd 8: rom_code = 3'd7;
      7'd 9: rom_code = 3'd1;
      7'd10: rom_code = 3'd2;
      7'd11: rom_code = 3'd6;
      7'd12: rom_code = 3'd5;
      7'd13: rom_code = 3'd7;
      7'd14: rom_code = 3'd5;
      7'd15: rom_code = 3'd5;
      7'd16: rom_code = 3'd2;
      7'd17: rom_code = 3'd1;
      7'd18: rom_code = 3'd5;
      7'd19: rom_code = 3'd2;
      7'd21: rom_code = 3'd2;
      7'd22: rom_code = 3'd7;
      7'd23: rom_code = 3'd5;
      7'd24: rom_code = 3'd1;
      7'd25: rom_code = 3'd7;
      7'd26: rom_code = 3'd2;
      7'd27: rom_code = 3'd7;
      7'd28: rom_code = 3'd6;
      7'd29: rom_code = 3'd7;
      7'd30: rom_code = 3'd7;
      7'd31: rom_code = 3'd5;
      7'd32: rom_code = 3'd3;
      7'd33: rom_code = 3'd7;
      7'd34: rom_code = 3'd6;
      7'd35: rom_code = 3'd6;
      7'd38: rom_code = 3'd7;
      7'd39: rom_code = 3'd2;
      7'd40: rom_code = 3'd1;
      7'd42: rom_code = 3'd7;
      7'd43: rom_code = 3'd6;
      7'd44: rom_code = 3'd2;
      7'd45: rom_code = 3'd1;
      7'd47: rom_code = 3'd1;
      7'd48: rom_code = 3'd3;
      7'd49: rom_code = 3'd1;
      7'd50: rom_code = 3'd5;
      7'd52: rom_code = 3'd1;
      7'd53: rom_code = 3'd1;
      7'd55: rom_code = 3'd5;
      7'd56: rom_code = 3'd2;
      7'd57: rom_code = 3'd3;
      7'd58: rom_code = 3'd5;
      7'd59: rom_code = 3'd1;
      7'd60: rom_code = 3'd6;
      7'd61: rom_code = 3'd6;
      7'd62: rom_code = 3'd2;
      7'd63: rom_code = 3'd2;
      7'd64: rom_code = 3'd5;
      7'd65: rom_code = 3'd1;
      7'd66: rom_code = 3'd7;
      7'd67: rom_code = 3'd1;
      7'd68: rom_code = 3'd5;
      7'd69: rom_code = 3'd5;
      7'd70: rom_code = 3'd1;
      7'd72: rom_code = 3'd5;
      7'd73: rom_code = 3'd1;
      7'd74: rom_code = 3'd3;
      7'd75: rom_code = 3'd1;
      7'd76: rom_code = 3'd7;
      7'd77: rom_code = 3'd1;
      7'd80: rom_code = 3'd3;
      7'd81: rom_code = 3'd2;
      7'd82: rom_code = 3'd1;
      7'd83: rom_code = 3'd1;
      7'd84: rom_code = 3'd2;
      7'd85: rom_code = 3'd6;
      7'd86: rom_code = 3'd6;
      7'd87: rom_code = 3'd7;
      7'd88: rom_code = 3'd1;
      7'd90: rom_code = 3'd1;
      7'd92: rom_code = 3'd6;
      7'd94: rom_code = 3'd3;
      7'd95: rom_code = 3'd7;
      default: rom_code = 3'd0;
    endcase
  end
  neat_pot3_nrn u_nrn (
    .mac_clk(mac_clk), .reset(reset), .rom_en(rom_en), .mac_en(mac_en),
    .rom_code(rom_code), .d_sign(d_sign), .d_mag(d_mag), .acc(acc)
  );
endmodule

(* keep_hierarchy *)
module neat_l2_nrn_24 (
  input  wire               mac_clk,
  input  wire               reset,
  input  wire               rom_en,
  input  wire               mac_en,
  input  wire [6:0]         rom_addr,
  input  wire               d_sign,
  input  wire [7:0]         d_mag,
  output wire signed [15:0] acc
);
  reg [2:0] rom_code;
  always @* begin
    case (rom_addr)
      7'd 0: rom_code = 3'd3;
      7'd 1: rom_code = 3'd1;
      7'd 2: rom_code = 3'd7;
      7'd 3: rom_code = 3'd5;
      7'd 4: rom_code = 3'd5;
      7'd 5: rom_code = 3'd6;
      7'd 6: rom_code = 3'd2;
      7'd 7: rom_code = 3'd6;
      7'd 8: rom_code = 3'd1;
      7'd 9: rom_code = 3'd3;
      7'd10: rom_code = 3'd6;
      7'd11: rom_code = 3'd2;
      7'd12: rom_code = 3'd6;
      7'd13: rom_code = 3'd1;
      7'd14: rom_code = 3'd3;
      7'd16: rom_code = 3'd7;
      7'd17: rom_code = 3'd1;
      7'd18: rom_code = 3'd3;
      7'd19: rom_code = 3'd2;
      7'd20: rom_code = 3'd2;
      7'd21: rom_code = 3'd1;
      7'd23: rom_code = 3'd7;
      7'd24: rom_code = 3'd2;
      7'd25: rom_code = 3'd2;
      7'd27: rom_code = 3'd7;
      7'd28: rom_code = 3'd5;
      7'd30: rom_code = 3'd1;
      7'd31: rom_code = 3'd6;
      7'd32: rom_code = 3'd1;
      7'd33: rom_code = 3'd7;
      7'd34: rom_code = 3'd5;
      7'd35: rom_code = 3'd7;
      7'd36: rom_code = 3'd7;
      7'd37: rom_code = 3'd5;
      7'd38: rom_code = 3'd7;
      7'd39: rom_code = 3'd3;
      7'd41: rom_code = 3'd5;
      7'd42: rom_code = 3'd7;
      7'd43: rom_code = 3'd5;
      7'd44: rom_code = 3'd7;
      7'd45: rom_code = 3'd3;
      7'd46: rom_code = 3'd5;
      7'd47: rom_code = 3'd6;
      7'd48: rom_code = 3'd6;
      7'd49: rom_code = 3'd1;
      7'd50: rom_code = 3'd5;
      7'd51: rom_code = 3'd7;
      7'd52: rom_code = 3'd5;
      7'd53: rom_code = 3'd6;
      7'd54: rom_code = 3'd2;
      7'd55: rom_code = 3'd2;
      7'd56: rom_code = 3'd2;
      7'd57: rom_code = 3'd7;
      7'd58: rom_code = 3'd2;
      7'd59: rom_code = 3'd7;
      7'd60: rom_code = 3'd1;
      7'd61: rom_code = 3'd7;
      7'd62: rom_code = 3'd7;
      7'd63: rom_code = 3'd1;
      7'd64: rom_code = 3'd6;
      7'd65: rom_code = 3'd6;
      7'd66: rom_code = 3'd6;
      7'd67: rom_code = 3'd5;
      7'd68: rom_code = 3'd1;
      7'd69: rom_code = 3'd2;
      7'd71: rom_code = 3'd7;
      7'd72: rom_code = 3'd2;
      7'd73: rom_code = 3'd6;
      7'd74: rom_code = 3'd3;
      7'd75: rom_code = 3'd2;
      7'd76: rom_code = 3'd6;
      7'd77: rom_code = 3'd7;
      7'd78: rom_code = 3'd1;
      7'd79: rom_code = 3'd7;
      7'd80: rom_code = 3'd7;
      7'd82: rom_code = 3'd7;
      7'd83: rom_code = 3'd3;
      7'd84: rom_code = 3'd7;
      7'd85: rom_code = 3'd2;
      7'd86: rom_code = 3'd2;
      7'd87: rom_code = 3'd6;
      7'd88: rom_code = 3'd5;
      7'd89: rom_code = 3'd1;
      7'd90: rom_code = 3'd3;
      7'd91: rom_code = 3'd3;
      7'd92: rom_code = 3'd1;
      7'd93: rom_code = 3'd1;
      7'd94: rom_code = 3'd7;
      7'd95: rom_code = 3'd6;
      default: rom_code = 3'd0;
    endcase
  end
  neat_pot3_nrn u_nrn (
    .mac_clk(mac_clk), .reset(reset), .rom_en(rom_en), .mac_en(mac_en),
    .rom_code(rom_code), .d_sign(d_sign), .d_mag(d_mag), .acc(acc)
  );
endmodule

(* keep_hierarchy *)
module neat_l2_nrn_25 (
  input  wire               mac_clk,
  input  wire               reset,
  input  wire               rom_en,
  input  wire               mac_en,
  input  wire [6:0]         rom_addr,
  input  wire               d_sign,
  input  wire [7:0]         d_mag,
  output wire signed [15:0] acc
);
  reg [2:0] rom_code;
  always @* begin
    case (rom_addr)
      7'd 0: rom_code = 3'd6;
      7'd 1: rom_code = 3'd7;
      7'd 2: rom_code = 3'd2;
      7'd 3: rom_code = 3'd5;
      7'd 5: rom_code = 3'd5;
      7'd 6: rom_code = 3'd6;
      7'd 9: rom_code = 3'd7;
      7'd10: rom_code = 3'd6;
      7'd12: rom_code = 3'd1;
      7'd13: rom_code = 3'd2;
      7'd14: rom_code = 3'd2;
      7'd15: rom_code = 3'd1;
      7'd16: rom_code = 3'd7;
      7'd17: rom_code = 3'd2;
      7'd19: rom_code = 3'd7;
      7'd20: rom_code = 3'd5;
      7'd22: rom_code = 3'd5;
      7'd23: rom_code = 3'd7;
      7'd24: rom_code = 3'd1;
      7'd26: rom_code = 3'd7;
      7'd28: rom_code = 3'd1;
      7'd29: rom_code = 3'd3;
      7'd31: rom_code = 3'd2;
      7'd32: rom_code = 3'd1;
      7'd33: rom_code = 3'd1;
      7'd34: rom_code = 3'd2;
      7'd35: rom_code = 3'd2;
      7'd36: rom_code = 3'd7;
      7'd37: rom_code = 3'd5;
      7'd38: rom_code = 3'd1;
      7'd39: rom_code = 3'd5;
      7'd40: rom_code = 3'd2;
      7'd41: rom_code = 3'd2;
      7'd42: rom_code = 3'd6;
      7'd43: rom_code = 3'd1;
      7'd44: rom_code = 3'd5;
      7'd45: rom_code = 3'd6;
      7'd46: rom_code = 3'd7;
      7'd47: rom_code = 3'd1;
      7'd48: rom_code = 3'd7;
      7'd49: rom_code = 3'd7;
      7'd50: rom_code = 3'd2;
      7'd51: rom_code = 3'd2;
      7'd52: rom_code = 3'd6;
      7'd53: rom_code = 3'd2;
      7'd54: rom_code = 3'd7;
      7'd56: rom_code = 3'd7;
      7'd57: rom_code = 3'd2;
      7'd58: rom_code = 3'd6;
      7'd59: rom_code = 3'd6;
      7'd60: rom_code = 3'd2;
      7'd61: rom_code = 3'd3;
      7'd62: rom_code = 3'd7;
      7'd63: rom_code = 3'd1;
      7'd65: rom_code = 3'd1;
      7'd67: rom_code = 3'd6;
      7'd68: rom_code = 3'd2;
      7'd69: rom_code = 3'd1;
      7'd70: rom_code = 3'd3;
      7'd71: rom_code = 3'd6;
      7'd73: rom_code = 3'd6;
      7'd74: rom_code = 3'd5;
      7'd75: rom_code = 3'd5;
      7'd77: rom_code = 3'd6;
      7'd78: rom_code = 3'd2;
      7'd79: rom_code = 3'd5;
      7'd80: rom_code = 3'd2;
      7'd81: rom_code = 3'd5;
      7'd82: rom_code = 3'd7;
      7'd83: rom_code = 3'd2;
      7'd84: rom_code = 3'd1;
      7'd86: rom_code = 3'd6;
      7'd87: rom_code = 3'd2;
      7'd88: rom_code = 3'd7;
      7'd89: rom_code = 3'd5;
      7'd90: rom_code = 3'd7;
      7'd92: rom_code = 3'd1;
      7'd93: rom_code = 3'd1;
      7'd95: rom_code = 3'd5;
      default: rom_code = 3'd0;
    endcase
  end
  neat_pot3_nrn u_nrn (
    .mac_clk(mac_clk), .reset(reset), .rom_en(rom_en), .mac_en(mac_en),
    .rom_code(rom_code), .d_sign(d_sign), .d_mag(d_mag), .acc(acc)
  );
endmodule

(* keep_hierarchy *)
module neat_l2_nrn_26 (
  input  wire               mac_clk,
  input  wire               reset,
  input  wire               rom_en,
  input  wire               mac_en,
  input  wire [6:0]         rom_addr,
  input  wire               d_sign,
  input  wire [7:0]         d_mag,
  output wire signed [15:0] acc
);
  reg [2:0] rom_code;
  always @* begin
    case (rom_addr)
      7'd 0: rom_code = 3'd7;
      7'd 1: rom_code = 3'd6;
      7'd 2: rom_code = 3'd1;
      7'd 3: rom_code = 3'd3;
      7'd 4: rom_code = 3'd2;
      7'd 5: rom_code = 3'd3;
      7'd 6: rom_code = 3'd1;
      7'd 7: rom_code = 3'd5;
      7'd 9: rom_code = 3'd6;
      7'd11: rom_code = 3'd5;
      7'd13: rom_code = 3'd1;
      7'd14: rom_code = 3'd6;
      7'd15: rom_code = 3'd6;
      7'd16: rom_code = 3'd7;
      7'd17: rom_code = 3'd2;
      7'd18: rom_code = 3'd7;
      7'd19: rom_code = 3'd6;
      7'd20: rom_code = 3'd5;
      7'd22: rom_code = 3'd6;
      7'd23: rom_code = 3'd7;
      7'd24: rom_code = 3'd1;
      7'd25: rom_code = 3'd5;
      7'd26: rom_code = 3'd6;
      7'd27: rom_code = 3'd2;
      7'd28: rom_code = 3'd7;
      7'd31: rom_code = 3'd6;
      7'd32: rom_code = 3'd7;
      7'd33: rom_code = 3'd3;
      7'd34: rom_code = 3'd2;
      7'd35: rom_code = 3'd6;
      7'd36: rom_code = 3'd7;
      7'd37: rom_code = 3'd1;
      7'd38: rom_code = 3'd5;
      7'd40: rom_code = 3'd3;
      7'd41: rom_code = 3'd2;
      7'd43: rom_code = 3'd5;
      7'd45: rom_code = 3'd1;
      7'd46: rom_code = 3'd5;
      7'd47: rom_code = 3'd2;
      7'd48: rom_code = 3'd7;
      7'd49: rom_code = 3'd5;
      7'd50: rom_code = 3'd1;
      7'd51: rom_code = 3'd2;
      7'd52: rom_code = 3'd6;
      7'd56: rom_code = 3'd5;
      7'd57: rom_code = 3'd3;
      7'd58: rom_code = 3'd2;
      7'd59: rom_code = 3'd7;
      7'd60: rom_code = 3'd2;
      7'd61: rom_code = 3'd7;
      7'd62: rom_code = 3'd7;
      7'd63: rom_code = 3'd1;
      7'd64: rom_code = 3'd6;
      7'd65: rom_code = 3'd7;
      7'd67: rom_code = 3'd7;
      7'd68: rom_code = 3'd3;
      7'd69: rom_code = 3'd2;
      7'd70: rom_code = 3'd2;
      7'd72: rom_code = 3'd6;
      7'd73: rom_code = 3'd1;
      7'd74: rom_code = 3'd5;
      7'd75: rom_code = 3'd2;
      7'd76: rom_code = 3'd7;
      7'd77: rom_code = 3'd2;
      7'd78: rom_code = 3'd1;
      7'd80: rom_code = 3'd2;
      7'd81: rom_code = 3'd5;
      7'd82: rom_code = 3'd7;
      7'd83: rom_code = 3'd1;
      7'd84: rom_code = 3'd7;
      7'd85: rom_code = 3'd5;
      7'd87: rom_code = 3'd2;
      7'd88: rom_code = 3'd7;
      7'd89: rom_code = 3'd2;
      7'd90: rom_code = 3'd2;
      7'd91: rom_code = 3'd3;
      7'd92: rom_code = 3'd1;
      7'd93: rom_code = 3'd1;
      7'd94: rom_code = 3'd6;
      7'd95: rom_code = 3'd6;
      default: rom_code = 3'd0;
    endcase
  end
  neat_pot3_nrn u_nrn (
    .mac_clk(mac_clk), .reset(reset), .rom_en(rom_en), .mac_en(mac_en),
    .rom_code(rom_code), .d_sign(d_sign), .d_mag(d_mag), .acc(acc)
  );
endmodule

(* keep_hierarchy *)
module neat_l2_nrn_27 (
  input  wire               mac_clk,
  input  wire               reset,
  input  wire               rom_en,
  input  wire               mac_en,
  input  wire [6:0]         rom_addr,
  input  wire               d_sign,
  input  wire [7:0]         d_mag,
  output wire signed [15:0] acc
);
  reg [2:0] rom_code;
  always @* begin
    case (rom_addr)
      7'd 0: rom_code = 3'd1;
      7'd 1: rom_code = 3'd6;
      7'd 3: rom_code = 3'd5;
      7'd 4: rom_code = 3'd2;
      7'd 5: rom_code = 3'd6;
      7'd 6: rom_code = 3'd1;
      7'd 7: rom_code = 3'd6;
      7'd 8: rom_code = 3'd5;
      7'd 9: rom_code = 3'd6;
      7'd10: rom_code = 3'd5;
      7'd11: rom_code = 3'd1;
      7'd12: rom_code = 3'd6;
      7'd14: rom_code = 3'd6;
      7'd15: rom_code = 3'd1;
      7'd16: rom_code = 3'd5;
      7'd18: rom_code = 3'd5;
      7'd20: rom_code = 3'd6;
      7'd21: rom_code = 3'd5;
      7'd23: rom_code = 3'd7;
      7'd24: rom_code = 3'd2;
      7'd25: rom_code = 3'd3;
      7'd26: rom_code = 3'd5;
      7'd27: rom_code = 3'd5;
      7'd28: rom_code = 3'd5;
      7'd29: rom_code = 3'd6;
      7'd30: rom_code = 3'd2;
      7'd32: rom_code = 3'd5;
      7'd33: rom_code = 3'd2;
      7'd35: rom_code = 3'd6;
      7'd37: rom_code = 3'd7;
      7'd38: rom_code = 3'd6;
      7'd39: rom_code = 3'd1;
      7'd40: rom_code = 3'd2;
      7'd41: rom_code = 3'd5;
      7'd42: rom_code = 3'd7;
      7'd43: rom_code = 3'd5;
      7'd44: rom_code = 3'd5;
      7'd46: rom_code = 3'd1;
      7'd47: rom_code = 3'd1;
      7'd48: rom_code = 3'd5;
      7'd49: rom_code = 3'd1;
      7'd50: rom_code = 3'd2;
      7'd51: rom_code = 3'd1;
      7'd52: rom_code = 3'd6;
      7'd53: rom_code = 3'd7;
      7'd54: rom_code = 3'd1;
      7'd55: rom_code = 3'd2;
      7'd56: rom_code = 3'd2;
      7'd57: rom_code = 3'd2;
      7'd58: rom_code = 3'd2;
      7'd59: rom_code = 3'd7;
      7'd61: rom_code = 3'd6;
      7'd62: rom_code = 3'd7;
      7'd63: rom_code = 3'd1;
      7'd64: rom_code = 3'd7;
      7'd65: rom_code = 3'd6;
      7'd66: rom_code = 3'd2;
      7'd67: rom_code = 3'd6;
      7'd71: rom_code = 3'd6;
      7'd72: rom_code = 3'd7;
      7'd73: rom_code = 3'd2;
      7'd74: rom_code = 3'd5;
      7'd75: rom_code = 3'd1;
      7'd76: rom_code = 3'd7;
      7'd79: rom_code = 3'd7;
      7'd80: rom_code = 3'd5;
      7'd81: rom_code = 3'd1;
      7'd82: rom_code = 3'd7;
      7'd84: rom_code = 3'd7;
      7'd85: rom_code = 3'd1;
      7'd87: rom_code = 3'd1;
      7'd88: rom_code = 3'd1;
      7'd89: rom_code = 3'd1;
      7'd90: rom_code = 3'd1;
      7'd91: rom_code = 3'd5;
      7'd92: rom_code = 3'd1;
      7'd93: rom_code = 3'd7;
      7'd94: rom_code = 3'd7;
      7'd95: rom_code = 3'd5;
      default: rom_code = 3'd0;
    endcase
  end
  neat_pot3_nrn u_nrn (
    .mac_clk(mac_clk), .reset(reset), .rom_en(rom_en), .mac_en(mac_en),
    .rom_code(rom_code), .d_sign(d_sign), .d_mag(d_mag), .acc(acc)
  );
endmodule

(* keep_hierarchy *)
module neat_l2_nrn_28 (
  input  wire               mac_clk,
  input  wire               reset,
  input  wire               rom_en,
  input  wire               mac_en,
  input  wire [6:0]         rom_addr,
  input  wire               d_sign,
  input  wire [7:0]         d_mag,
  output wire signed [15:0] acc
);
  reg [2:0] rom_code;
  always @* begin
    case (rom_addr)
      7'd 1: rom_code = 3'd2;
      7'd 2: rom_code = 3'd1;
      7'd 3: rom_code = 3'd5;
      7'd 4: rom_code = 3'd2;
      7'd 5: rom_code = 3'd7;
      7'd 6: rom_code = 3'd2;
      7'd 8: rom_code = 3'd6;
      7'd 9: rom_code = 3'd3;
      7'd10: rom_code = 3'd5;
      7'd11: rom_code = 3'd2;
      7'd12: rom_code = 3'd6;
      7'd13: rom_code = 3'd5;
      7'd14: rom_code = 3'd5;
      7'd15: rom_code = 3'd3;
      7'd16: rom_code = 3'd2;
      7'd17: rom_code = 3'd3;
      7'd18: rom_code = 3'd5;
      7'd19: rom_code = 3'd2;
      7'd20: rom_code = 3'd1;
      7'd21: rom_code = 3'd1;
      7'd22: rom_code = 3'd7;
      7'd23: rom_code = 3'd6;
      7'd24: rom_code = 3'd2;
      7'd25: rom_code = 3'd1;
      7'd26: rom_code = 3'd5;
      7'd27: rom_code = 3'd1;
      7'd28: rom_code = 3'd7;
      7'd29: rom_code = 3'd1;
      7'd30: rom_code = 3'd1;
      7'd31: rom_code = 3'd3;
      7'd32: rom_code = 3'd6;
      7'd33: rom_code = 3'd6;
      7'd34: rom_code = 3'd1;
      7'd35: rom_code = 3'd2;
      7'd36: rom_code = 3'd6;
      7'd37: rom_code = 3'd6;
      7'd38: rom_code = 3'd7;
      7'd39: rom_code = 3'd7;
      7'd40: rom_code = 3'd5;
      7'd41: rom_code = 3'd3;
      7'd42: rom_code = 3'd6;
      7'd43: rom_code = 3'd5;
      7'd44: rom_code = 3'd6;
      7'd45: rom_code = 3'd7;
      7'd46: rom_code = 3'd7;
      7'd48: rom_code = 3'd5;
      7'd49: rom_code = 3'd1;
      7'd50: rom_code = 3'd1;
      7'd51: rom_code = 3'd3;
      7'd53: rom_code = 3'd6;
      7'd55: rom_code = 3'd2;
      7'd59: rom_code = 3'd7;
      7'd60: rom_code = 3'd1;
      7'd61: rom_code = 3'd7;
      7'd62: rom_code = 3'd7;
      7'd63: rom_code = 3'd1;
      7'd64: rom_code = 3'd3;
      7'd66: rom_code = 3'd6;
      7'd67: rom_code = 3'd7;
      7'd68: rom_code = 3'd1;
      7'd69: rom_code = 3'd7;
      7'd71: rom_code = 3'd6;
      7'd72: rom_code = 3'd5;
      7'd75: rom_code = 3'd5;
      7'd76: rom_code = 3'd6;
      7'd77: rom_code = 3'd5;
      7'd79: rom_code = 3'd7;
      7'd81: rom_code = 3'd7;
      7'd82: rom_code = 3'd5;
      7'd83: rom_code = 3'd2;
      7'd84: rom_code = 3'd6;
      7'd85: rom_code = 3'd3;
      7'd87: rom_code = 3'd3;
      7'd88: rom_code = 3'd1;
      7'd91: rom_code = 3'd1;
      7'd93: rom_code = 3'd7;
      7'd94: rom_code = 3'd7;
      default: rom_code = 3'd0;
    endcase
  end
  neat_pot3_nrn u_nrn (
    .mac_clk(mac_clk), .reset(reset), .rom_en(rom_en), .mac_en(mac_en),
    .rom_code(rom_code), .d_sign(d_sign), .d_mag(d_mag), .acc(acc)
  );
endmodule

(* keep_hierarchy *)
module neat_l2_nrn_29 (
  input  wire               mac_clk,
  input  wire               reset,
  input  wire               rom_en,
  input  wire               mac_en,
  input  wire [6:0]         rom_addr,
  input  wire               d_sign,
  input  wire [7:0]         d_mag,
  output wire signed [15:0] acc
);
  reg [2:0] rom_code;
  always @* begin
    case (rom_addr)
      7'd 0: rom_code = 3'd2;
      7'd 1: rom_code = 3'd1;
      7'd 3: rom_code = 3'd1;
      7'd 5: rom_code = 3'd2;
      7'd 6: rom_code = 3'd7;
      7'd 7: rom_code = 3'd7;
      7'd 8: rom_code = 3'd5;
      7'd10: rom_code = 3'd1;
      7'd11: rom_code = 3'd5;
      7'd12: rom_code = 3'd1;
      7'd13: rom_code = 3'd2;
      7'd14: rom_code = 3'd3;
      7'd15: rom_code = 3'd1;
      7'd17: rom_code = 3'd5;
      7'd18: rom_code = 3'd1;
      7'd19: rom_code = 3'd5;
      7'd20: rom_code = 3'd1;
      7'd21: rom_code = 3'd2;
      7'd22: rom_code = 3'd6;
      7'd23: rom_code = 3'd7;
      7'd24: rom_code = 3'd7;
      7'd25: rom_code = 3'd6;
      7'd26: rom_code = 3'd1;
      7'd27: rom_code = 3'd1;
      7'd28: rom_code = 3'd6;
      7'd29: rom_code = 3'd1;
      7'd30: rom_code = 3'd6;
      7'd32: rom_code = 3'd5;
      7'd33: rom_code = 3'd5;
      7'd34: rom_code = 3'd2;
      7'd35: rom_code = 3'd7;
      7'd36: rom_code = 3'd5;
      7'd38: rom_code = 3'd2;
      7'd39: rom_code = 3'd1;
      7'd41: rom_code = 3'd1;
      7'd42: rom_code = 3'd2;
      7'd43: rom_code = 3'd2;
      7'd44: rom_code = 3'd3;
      7'd45: rom_code = 3'd2;
      7'd46: rom_code = 3'd5;
      7'd47: rom_code = 3'd1;
      7'd49: rom_code = 3'd2;
      7'd50: rom_code = 3'd2;
      7'd51: rom_code = 3'd6;
      7'd52: rom_code = 3'd1;
      7'd53: rom_code = 3'd1;
      7'd54: rom_code = 3'd5;
      7'd55: rom_code = 3'd6;
      7'd57: rom_code = 3'd1;
      7'd59: rom_code = 3'd6;
      7'd60: rom_code = 3'd6;
      7'd62: rom_code = 3'd7;
      7'd63: rom_code = 3'd5;
      7'd64: rom_code = 3'd5;
      7'd65: rom_code = 3'd3;
      7'd66: rom_code = 3'd6;
      7'd67: rom_code = 3'd6;
      7'd68: rom_code = 3'd6;
      7'd70: rom_code = 3'd5;
      7'd71: rom_code = 3'd7;
      7'd73: rom_code = 3'd2;
      7'd75: rom_code = 3'd3;
      7'd76: rom_code = 3'd5;
      7'd77: rom_code = 3'd5;
      7'd78: rom_code = 3'd2;
      7'd79: rom_code = 3'd5;
      7'd80: rom_code = 3'd1;
      7'd81: rom_code = 3'd2;
      7'd82: rom_code = 3'd7;
      7'd83: rom_code = 3'd2;
      7'd85: rom_code = 3'd6;
      7'd86: rom_code = 3'd1;
      7'd88: rom_code = 3'd5;
      7'd90: rom_code = 3'd1;
      7'd91: rom_code = 3'd2;
      7'd92: rom_code = 3'd2;
      7'd93: rom_code = 3'd1;
      7'd94: rom_code = 3'd2;
      7'd95: rom_code = 3'd1;
      default: rom_code = 3'd0;
    endcase
  end
  neat_pot3_nrn u_nrn (
    .mac_clk(mac_clk), .reset(reset), .rom_en(rom_en), .mac_en(mac_en),
    .rom_code(rom_code), .d_sign(d_sign), .d_mag(d_mag), .acc(acc)
  );
endmodule

(* keep_hierarchy *)
module neat_l2_nrn_30 (
  input  wire               mac_clk,
  input  wire               reset,
  input  wire               rom_en,
  input  wire               mac_en,
  input  wire [6:0]         rom_addr,
  input  wire               d_sign,
  input  wire [7:0]         d_mag,
  output wire signed [15:0] acc
);
  reg [2:0] rom_code;
  always @* begin
    case (rom_addr)
      7'd 0: rom_code = 3'd1;
      7'd 1: rom_code = 3'd6;
      7'd 2: rom_code = 3'd5;
      7'd 3: rom_code = 3'd7;
      7'd 4: rom_code = 3'd1;
      7'd 5: rom_code = 3'd6;
      7'd 6: rom_code = 3'd1;
      7'd 7: rom_code = 3'd7;
      7'd 8: rom_code = 3'd1;
      7'd 9: rom_code = 3'd2;
      7'd10: rom_code = 3'd6;
      7'd11: rom_code = 3'd3;
      7'd13: rom_code = 3'd7;
      7'd14: rom_code = 3'd7;
      7'd15: rom_code = 3'd1;
      7'd16: rom_code = 3'd7;
      7'd17: rom_code = 3'd5;
      7'd18: rom_code = 3'd3;
      7'd19: rom_code = 3'd1;
      7'd20: rom_code = 3'd2;
      7'd21: rom_code = 3'd5;
      7'd22: rom_code = 3'd1;
      7'd23: rom_code = 3'd6;
      7'd24: rom_code = 3'd3;
      7'd25: rom_code = 3'd2;
      7'd26: rom_code = 3'd6;
      7'd27: rom_code = 3'd5;
      7'd28: rom_code = 3'd7;
      7'd29: rom_code = 3'd1;
      7'd30: rom_code = 3'd2;
      7'd31: rom_code = 3'd1;
      7'd32: rom_code = 3'd5;
      7'd33: rom_code = 3'd2;
      7'd34: rom_code = 3'd2;
      7'd35: rom_code = 3'd7;
      7'd36: rom_code = 3'd5;
      7'd37: rom_code = 3'd5;
      7'd38: rom_code = 3'd5;
      7'd39: rom_code = 3'd2;
      7'd40: rom_code = 3'd2;
      7'd42: rom_code = 3'd1;
      7'd43: rom_code = 3'd7;
      7'd44: rom_code = 3'd6;
      7'd45: rom_code = 3'd7;
      7'd46: rom_code = 3'd3;
      7'd47: rom_code = 3'd7;
      7'd48: rom_code = 3'd6;
      7'd49: rom_code = 3'd1;
      7'd50: rom_code = 3'd5;
      7'd51: rom_code = 3'd7;
      7'd52: rom_code = 3'd7;
      7'd53: rom_code = 3'd7;
      7'd54: rom_code = 3'd3;
      7'd55: rom_code = 3'd5;
      7'd56: rom_code = 3'd5;
      7'd57: rom_code = 3'd1;
      7'd60: rom_code = 3'd3;
      7'd61: rom_code = 3'd7;
      7'd62: rom_code = 3'd7;
      7'd63: rom_code = 3'd2;
      7'd65: rom_code = 3'd6;
      7'd66: rom_code = 3'd2;
      7'd67: rom_code = 3'd7;
      7'd68: rom_code = 3'd2;
      7'd69: rom_code = 3'd2;
      7'd70: rom_code = 3'd7;
      7'd71: rom_code = 3'd2;
      7'd73: rom_code = 3'd3;
      7'd74: rom_code = 3'd5;
      7'd75: rom_code = 3'd2;
      7'd76: rom_code = 3'd5;
      7'd77: rom_code = 3'd5;
      7'd78: rom_code = 3'd7;
      7'd79: rom_code = 3'd6;
      7'd80: rom_code = 3'd1;
      7'd81: rom_code = 3'd5;
      7'd82: rom_code = 3'd7;
      7'd83: rom_code = 3'd5;
      7'd84: rom_code = 3'd7;
      7'd85: rom_code = 3'd1;
      7'd86: rom_code = 3'd5;
      7'd88: rom_code = 3'd5;
      7'd89: rom_code = 3'd1;
      7'd90: rom_code = 3'd1;
      7'd91: rom_code = 3'd6;
      7'd92: rom_code = 3'd6;
      7'd95: rom_code = 3'd7;
      default: rom_code = 3'd0;
    endcase
  end
  neat_pot3_nrn u_nrn (
    .mac_clk(mac_clk), .reset(reset), .rom_en(rom_en), .mac_en(mac_en),
    .rom_code(rom_code), .d_sign(d_sign), .d_mag(d_mag), .acc(acc)
  );
endmodule

(* keep_hierarchy *)
module neat_l2_nrn_31 (
  input  wire               mac_clk,
  input  wire               reset,
  input  wire               rom_en,
  input  wire               mac_en,
  input  wire [6:0]         rom_addr,
  input  wire               d_sign,
  input  wire [7:0]         d_mag,
  output wire signed [15:0] acc
);
  reg [2:0] rom_code;
  always @* begin
    case (rom_addr)
      7'd 0: rom_code = 3'd5;
      7'd 1: rom_code = 3'd7;
      7'd 3: rom_code = 3'd7;
      7'd 4: rom_code = 3'd6;
      7'd 5: rom_code = 3'd1;
      7'd 6: rom_code = 3'd7;
      7'd 7: rom_code = 3'd6;
      7'd 8: rom_code = 3'd7;
      7'd10: rom_code = 3'd6;
      7'd11: rom_code = 3'd2;
      7'd12: rom_code = 3'd1;
      7'd13: rom_code = 3'd5;
      7'd14: rom_code = 3'd2;
      7'd15: rom_code = 3'd2;
      7'd16: rom_code = 3'd1;
      7'd17: rom_code = 3'd2;
      7'd18: rom_code = 3'd2;
      7'd19: rom_code = 3'd7;
      7'd20: rom_code = 3'd1;
      7'd21: rom_code = 3'd7;
      7'd23: rom_code = 3'd7;
      7'd24: rom_code = 3'd2;
      7'd25: rom_code = 3'd7;
      7'd26: rom_code = 3'd7;
      7'd27: rom_code = 3'd6;
      7'd28: rom_code = 3'd5;
      7'd30: rom_code = 3'd2;
      7'd31: rom_code = 3'd1;
      7'd32: rom_code = 3'd2;
      7'd33: rom_code = 3'd6;
      7'd34: rom_code = 3'd2;
      7'd35: rom_code = 3'd1;
      7'd36: rom_code = 3'd7;
      7'd37: rom_code = 3'd1;
      7'd38: rom_code = 3'd2;
      7'd39: rom_code = 3'd5;
      7'd40: rom_code = 3'd3;
      7'd41: rom_code = 3'd2;
      7'd42: rom_code = 3'd5;
      7'd43: rom_code = 3'd2;
      7'd44: rom_code = 3'd1;
      7'd45: rom_code = 3'd6;
      7'd46: rom_code = 3'd7;
      7'd48: rom_code = 3'd7;
      7'd49: rom_code = 3'd6;
      7'd52: rom_code = 3'd7;
      7'd53: rom_code = 3'd1;
      7'd54: rom_code = 3'd7;
      7'd55: rom_code = 3'd6;
      7'd56: rom_code = 3'd7;
      7'd57: rom_code = 3'd2;
      7'd58: rom_code = 3'd7;
      7'd59: rom_code = 3'd7;
      7'd60: rom_code = 3'd2;
      7'd61: rom_code = 3'd1;
      7'd62: rom_code = 3'd7;
      7'd64: rom_code = 3'd1;
      7'd65: rom_code = 3'd7;
      7'd66: rom_code = 3'd7;
      7'd67: rom_code = 3'd7;
      7'd68: rom_code = 3'd2;
      7'd69: rom_code = 3'd2;
      7'd70: rom_code = 3'd2;
      7'd71: rom_code = 3'd7;
      7'd72: rom_code = 3'd2;
      7'd73: rom_code = 3'd6;
      7'd74: rom_code = 3'd5;
      7'd75: rom_code = 3'd6;
      7'd76: rom_code = 3'd5;
      7'd77: rom_code = 3'd7;
      7'd80: rom_code = 3'd2;
      7'd82: rom_code = 3'd7;
      7'd83: rom_code = 3'd1;
      7'd84: rom_code = 3'd1;
      7'd85: rom_code = 3'd2;
      7'd86: rom_code = 3'd1;
      7'd88: rom_code = 3'd6;
      7'd89: rom_code = 3'd1;
      7'd91: rom_code = 3'd6;
      7'd93: rom_code = 3'd2;
      7'd95: rom_code = 3'd2;
      default: rom_code = 3'd0;
    endcase
  end
  neat_pot3_nrn u_nrn (
    .mac_clk(mac_clk), .reset(reset), .rom_en(rom_en), .mac_en(mac_en),
    .rom_code(rom_code), .d_sign(d_sign), .d_mag(d_mag), .acc(acc)
  );
endmodule

(* keep_hierarchy *)
module neat_l2_nrn_32 (
  input  wire               mac_clk,
  input  wire               reset,
  input  wire               rom_en,
  input  wire               mac_en,
  input  wire [6:0]         rom_addr,
  input  wire               d_sign,
  input  wire [7:0]         d_mag,
  output wire signed [15:0] acc
);
  reg [2:0] rom_code;
  always @* begin
    case (rom_addr)
      7'd 1: rom_code = 3'd2;
      7'd 2: rom_code = 3'd5;
      7'd 3: rom_code = 3'd6;
      7'd 4: rom_code = 3'd7;
      7'd 5: rom_code = 3'd5;
      7'd 6: rom_code = 3'd2;
      7'd 7: rom_code = 3'd7;
      7'd 8: rom_code = 3'd6;
      7'd 9: rom_code = 3'd2;
      7'd10: rom_code = 3'd5;
      7'd11: rom_code = 3'd1;
      7'd12: rom_code = 3'd2;
      7'd13: rom_code = 3'd7;
      7'd15: rom_code = 3'd6;
      7'd16: rom_code = 3'd2;
      7'd17: rom_code = 3'd6;
      7'd18: rom_code = 3'd5;
      7'd19: rom_code = 3'd1;
      7'd20: rom_code = 3'd1;
      7'd21: rom_code = 3'd3;
      7'd22: rom_code = 3'd1;
      7'd24: rom_code = 3'd2;
      7'd25: rom_code = 3'd5;
      7'd26: rom_code = 3'd2;
      7'd27: rom_code = 3'd2;
      7'd28: rom_code = 3'd7;
      7'd29: rom_code = 3'd3;
      7'd30: rom_code = 3'd6;
      7'd31: rom_code = 3'd2;
      7'd32: rom_code = 3'd2;
      7'd33: rom_code = 3'd6;
      7'd34: rom_code = 3'd1;
      7'd35: rom_code = 3'd3;
      7'd36: rom_code = 3'd2;
      7'd37: rom_code = 3'd6;
      7'd38: rom_code = 3'd2;
      7'd39: rom_code = 3'd1;
      7'd40: rom_code = 3'd1;
      7'd41: rom_code = 3'd1;
      7'd42: rom_code = 3'd1;
      7'd43: rom_code = 3'd1;
      7'd44: rom_code = 3'd3;
      7'd45: rom_code = 3'd3;
      7'd46: rom_code = 3'd5;
      7'd48: rom_code = 3'd1;
      7'd49: rom_code = 3'd1;
      7'd51: rom_code = 3'd6;
      7'd52: rom_code = 3'd1;
      7'd53: rom_code = 3'd2;
      7'd54: rom_code = 3'd1;
      7'd55: rom_code = 3'd1;
      7'd56: rom_code = 3'd2;
      7'd57: rom_code = 3'd5;
      7'd58: rom_code = 3'd1;
      7'd59: rom_code = 3'd6;
      7'd60: rom_code = 3'd1;
      7'd61: rom_code = 3'd5;
      7'd62: rom_code = 3'd6;
      7'd64: rom_code = 3'd2;
      7'd65: rom_code = 3'd3;
      7'd66: rom_code = 3'd6;
      7'd67: rom_code = 3'd7;
      7'd68: rom_code = 3'd5;
      7'd69: rom_code = 3'd7;
      7'd71: rom_code = 3'd6;
      7'd72: rom_code = 3'd5;
      7'd73: rom_code = 3'd5;
      7'd74: rom_code = 3'd5;
      7'd75: rom_code = 3'd5;
      7'd76: rom_code = 3'd5;
      7'd78: rom_code = 3'd5;
      7'd79: rom_code = 3'd5;
      7'd80: rom_code = 3'd7;
      7'd81: rom_code = 3'd7;
      7'd82: rom_code = 3'd7;
      7'd83: rom_code = 3'd2;
      7'd85: rom_code = 3'd2;
      7'd87: rom_code = 3'd6;
      7'd89: rom_code = 3'd5;
      7'd90: rom_code = 3'd3;
      7'd91: rom_code = 3'd6;
      7'd92: rom_code = 3'd1;
      7'd93: rom_code = 3'd6;
      7'd94: rom_code = 3'd2;
      default: rom_code = 3'd0;
    endcase
  end
  neat_pot3_nrn u_nrn (
    .mac_clk(mac_clk), .reset(reset), .rom_en(rom_en), .mac_en(mac_en),
    .rom_code(rom_code), .d_sign(d_sign), .d_mag(d_mag), .acc(acc)
  );
endmodule

(* keep_hierarchy *)
module neat_l2_nrn_33 (
  input  wire               mac_clk,
  input  wire               reset,
  input  wire               rom_en,
  input  wire               mac_en,
  input  wire [6:0]         rom_addr,
  input  wire               d_sign,
  input  wire [7:0]         d_mag,
  output wire signed [15:0] acc
);
  reg [2:0] rom_code;
  always @* begin
    case (rom_addr)
      7'd 0: rom_code = 3'd2;
      7'd 1: rom_code = 3'd2;
      7'd 2: rom_code = 3'd7;
      7'd 3: rom_code = 3'd6;
      7'd 4: rom_code = 3'd6;
      7'd 5: rom_code = 3'd7;
      7'd 6: rom_code = 3'd1;
      7'd 7: rom_code = 3'd5;
      7'd 8: rom_code = 3'd6;
      7'd 9: rom_code = 3'd3;
      7'd10: rom_code = 3'd7;
      7'd11: rom_code = 3'd2;
      7'd12: rom_code = 3'd7;
      7'd13: rom_code = 3'd1;
      7'd15: rom_code = 3'd2;
      7'd16: rom_code = 3'd6;
      7'd17: rom_code = 3'd1;
      7'd18: rom_code = 3'd1;
      7'd19: rom_code = 3'd3;
      7'd20: rom_code = 3'd1;
      7'd22: rom_code = 3'd6;
      7'd23: rom_code = 3'd7;
      7'd24: rom_code = 3'd2;
      7'd25: rom_code = 3'd1;
      7'd26: rom_code = 3'd1;
      7'd27: rom_code = 3'd5;
      7'd28: rom_code = 3'd7;
      7'd29: rom_code = 3'd1;
      7'd30: rom_code = 3'd2;
      7'd31: rom_code = 3'd5;
      7'd33: rom_code = 3'd6;
      7'd35: rom_code = 3'd5;
      7'd36: rom_code = 3'd7;
      7'd37: rom_code = 3'd6;
      7'd38: rom_code = 3'd7;
      7'd40: rom_code = 3'd1;
      7'd41: rom_code = 3'd7;
      7'd42: rom_code = 3'd7;
      7'd43: rom_code = 3'd1;
      7'd45: rom_code = 3'd2;
      7'd46: rom_code = 3'd5;
      7'd48: rom_code = 3'd6;
      7'd49: rom_code = 3'd1;
      7'd51: rom_code = 3'd3;
      7'd53: rom_code = 3'd7;
      7'd55: rom_code = 3'd1;
      7'd56: rom_code = 3'd1;
      7'd57: rom_code = 3'd5;
      7'd58: rom_code = 3'd1;
      7'd59: rom_code = 3'd7;
      7'd60: rom_code = 3'd1;
      7'd61: rom_code = 3'd7;
      7'd62: rom_code = 3'd7;
      7'd63: rom_code = 3'd2;
      7'd64: rom_code = 3'd1;
      7'd65: rom_code = 3'd2;
      7'd66: rom_code = 3'd6;
      7'd67: rom_code = 3'd6;
      7'd68: rom_code = 3'd2;
      7'd69: rom_code = 3'd7;
      7'd70: rom_code = 3'd5;
      7'd71: rom_code = 3'd6;
      7'd72: rom_code = 3'd7;
      7'd74: rom_code = 3'd2;
      7'd76: rom_code = 3'd7;
      7'd77: rom_code = 3'd6;
      7'd78: rom_code = 3'd6;
      7'd79: rom_code = 3'd7;
      7'd80: rom_code = 3'd7;
      7'd81: rom_code = 3'd6;
      7'd82: rom_code = 3'd7;
      7'd83: rom_code = 3'd3;
      7'd84: rom_code = 3'd6;
      7'd85: rom_code = 3'd1;
      7'd87: rom_code = 3'd6;
      7'd89: rom_code = 3'd6;
      7'd90: rom_code = 3'd3;
      7'd92: rom_code = 3'd1;
      7'd93: rom_code = 3'd7;
      7'd94: rom_code = 3'd7;
      7'd95: rom_code = 3'd2;
      default: rom_code = 3'd0;
    endcase
  end
  neat_pot3_nrn u_nrn (
    .mac_clk(mac_clk), .reset(reset), .rom_en(rom_en), .mac_en(mac_en),
    .rom_code(rom_code), .d_sign(d_sign), .d_mag(d_mag), .acc(acc)
  );
endmodule

(* keep_hierarchy *)
module neat_l2_nrn_34 (
  input  wire               mac_clk,
  input  wire               reset,
  input  wire               rom_en,
  input  wire               mac_en,
  input  wire [6:0]         rom_addr,
  input  wire               d_sign,
  input  wire [7:0]         d_mag,
  output wire signed [15:0] acc
);
  reg [2:0] rom_code;
  always @* begin
    case (rom_addr)
      7'd 0: rom_code = 3'd1;
      7'd 1: rom_code = 3'd7;
      7'd 3: rom_code = 3'd7;
      7'd 5: rom_code = 3'd6;
      7'd 6: rom_code = 3'd1;
      7'd 7: rom_code = 3'd7;
      7'd 8: rom_code = 3'd6;
      7'd 9: rom_code = 3'd5;
      7'd10: rom_code = 3'd5;
      7'd11: rom_code = 3'd3;
      7'd12: rom_code = 3'd2;
      7'd13: rom_code = 3'd7;
      7'd14: rom_code = 3'd1;
      7'd15: rom_code = 3'd6;
      7'd16: rom_code = 3'd7;
      7'd17: rom_code = 3'd5;
      7'd18: rom_code = 3'd2;
      7'd19: rom_code = 3'd5;
      7'd21: rom_code = 3'd1;
      7'd23: rom_code = 3'd3;
      7'd24: rom_code = 3'd2;
      7'd26: rom_code = 3'd6;
      7'd27: rom_code = 3'd1;
      7'd28: rom_code = 3'd7;
      7'd29: rom_code = 3'd1;
      7'd31: rom_code = 3'd1;
      7'd33: rom_code = 3'd3;
      7'd35: rom_code = 3'd2;
      7'd36: rom_code = 3'd2;
      7'd37: rom_code = 3'd7;
      7'd38: rom_code = 3'd3;
      7'd39: rom_code = 3'd5;
      7'd40: rom_code = 3'd2;
      7'd41: rom_code = 3'd1;
      7'd42: rom_code = 3'd7;
      7'd43: rom_code = 3'd7;
      7'd44: rom_code = 3'd7;
      7'd45: rom_code = 3'd7;
      7'd46: rom_code = 3'd2;
      7'd47: rom_code = 3'd7;
      7'd48: rom_code = 3'd7;
      7'd49: rom_code = 3'd2;
      7'd51: rom_code = 3'd6;
      7'd52: rom_code = 3'd7;
      7'd53: rom_code = 3'd6;
      7'd54: rom_code = 3'd1;
      7'd55: rom_code = 3'd6;
      7'd56: rom_code = 3'd5;
      7'd57: rom_code = 3'd2;
      7'd58: rom_code = 3'd1;
      7'd59: rom_code = 3'd7;
      7'd60: rom_code = 3'd3;
      7'd61: rom_code = 3'd7;
      7'd62: rom_code = 3'd7;
      7'd63: rom_code = 3'd3;
      7'd64: rom_code = 3'd2;
      7'd65: rom_code = 3'd7;
      7'd66: rom_code = 3'd1;
      7'd67: rom_code = 3'd7;
      7'd68: rom_code = 3'd2;
      7'd70: rom_code = 3'd7;
      7'd71: rom_code = 3'd6;
      7'd72: rom_code = 3'd5;
      7'd73: rom_code = 3'd2;
      7'd74: rom_code = 3'd5;
      7'd75: rom_code = 3'd1;
      7'd78: rom_code = 3'd1;
      7'd79: rom_code = 3'd5;
      7'd80: rom_code = 3'd2;
      7'd81: rom_code = 3'd1;
      7'd82: rom_code = 3'd6;
      7'd84: rom_code = 3'd6;
      7'd85: rom_code = 3'd3;
      7'd86: rom_code = 3'd1;
      7'd87: rom_code = 3'd6;
      7'd88: rom_code = 3'd1;
      7'd89: rom_code = 3'd1;
      7'd90: rom_code = 3'd7;
      7'd91: rom_code = 3'd7;
      7'd92: rom_code = 3'd5;
      7'd93: rom_code = 3'd7;
      7'd95: rom_code = 3'd7;
      default: rom_code = 3'd0;
    endcase
  end
  neat_pot3_nrn u_nrn (
    .mac_clk(mac_clk), .reset(reset), .rom_en(rom_en), .mac_en(mac_en),
    .rom_code(rom_code), .d_sign(d_sign), .d_mag(d_mag), .acc(acc)
  );
endmodule

(* keep_hierarchy *)
module neat_l2_nrn_35 (
  input  wire               mac_clk,
  input  wire               reset,
  input  wire               rom_en,
  input  wire               mac_en,
  input  wire [6:0]         rom_addr,
  input  wire               d_sign,
  input  wire [7:0]         d_mag,
  output wire signed [15:0] acc
);
  reg [2:0] rom_code;
  always @* begin
    case (rom_addr)
      7'd 0: rom_code = 3'd2;
      7'd 1: rom_code = 3'd1;
      7'd 2: rom_code = 3'd1;
      7'd 5: rom_code = 3'd2;
      7'd 6: rom_code = 3'd3;
      7'd 7: rom_code = 3'd7;
      7'd 8: rom_code = 3'd2;
      7'd 9: rom_code = 3'd2;
      7'd10: rom_code = 3'd6;
      7'd14: rom_code = 3'd2;
      7'd15: rom_code = 3'd5;
      7'd16: rom_code = 3'd7;
      7'd17: rom_code = 3'd3;
      7'd18: rom_code = 3'd6;
      7'd19: rom_code = 3'd1;
      7'd20: rom_code = 3'd3;
      7'd21: rom_code = 3'd1;
      7'd22: rom_code = 3'd7;
      7'd23: rom_code = 3'd7;
      7'd24: rom_code = 3'd6;
      7'd26: rom_code = 3'd5;
      7'd27: rom_code = 3'd1;
      7'd29: rom_code = 3'd5;
      7'd30: rom_code = 3'd1;
      7'd31: rom_code = 3'd6;
      7'd32: rom_code = 3'd7;
      7'd34: rom_code = 3'd1;
      7'd35: rom_code = 3'd7;
      7'd36: rom_code = 3'd7;
      7'd38: rom_code = 3'd6;
      7'd39: rom_code = 3'd3;
      7'd40: rom_code = 3'd1;
      7'd41: rom_code = 3'd6;
      7'd42: rom_code = 3'd6;
      7'd43: rom_code = 3'd6;
      7'd44: rom_code = 3'd7;
      7'd45: rom_code = 3'd2;
      7'd46: rom_code = 3'd1;
      7'd47: rom_code = 3'd7;
      7'd48: rom_code = 3'd7;
      7'd50: rom_code = 3'd1;
      7'd51: rom_code = 3'd1;
      7'd52: rom_code = 3'd1;
      7'd53: rom_code = 3'd1;
      7'd55: rom_code = 3'd2;
      7'd56: rom_code = 3'd5;
      7'd58: rom_code = 3'd3;
      7'd59: rom_code = 3'd7;
      7'd60: rom_code = 3'd3;
      7'd61: rom_code = 3'd6;
      7'd62: rom_code = 3'd7;
      7'd63: rom_code = 3'd2;
      7'd64: rom_code = 3'd6;
      7'd65: rom_code = 3'd6;
      7'd67: rom_code = 3'd7;
      7'd68: rom_code = 3'd2;
      7'd69: rom_code = 3'd1;
      7'd70: rom_code = 3'd1;
      7'd71: rom_code = 3'd6;
      7'd72: rom_code = 3'd1;
      7'd73: rom_code = 3'd1;
      7'd74: rom_code = 3'd2;
      7'd75: rom_code = 3'd2;
      7'd76: rom_code = 3'd7;
      7'd77: rom_code = 3'd6;
      7'd78: rom_code = 3'd2;
      7'd79: rom_code = 3'd7;
      7'd80: rom_code = 3'd2;
      7'd81: rom_code = 3'd5;
      7'd82: rom_code = 3'd7;
      7'd83: rom_code = 3'd2;
      7'd84: rom_code = 3'd7;
      7'd85: rom_code = 3'd6;
      7'd86: rom_code = 3'd2;
      7'd88: rom_code = 3'd6;
      7'd89: rom_code = 3'd5;
      7'd90: rom_code = 3'd2;
      7'd91: rom_code = 3'd3;
      7'd92: rom_code = 3'd2;
      7'd93: rom_code = 3'd7;
      7'd94: rom_code = 3'd6;
      default: rom_code = 3'd0;
    endcase
  end
  neat_pot3_nrn u_nrn (
    .mac_clk(mac_clk), .reset(reset), .rom_en(rom_en), .mac_en(mac_en),
    .rom_code(rom_code), .d_sign(d_sign), .d_mag(d_mag), .acc(acc)
  );
endmodule

(* keep_hierarchy *)
module neat_l2_nrn_36 (
  input  wire               mac_clk,
  input  wire               reset,
  input  wire               rom_en,
  input  wire               mac_en,
  input  wire [6:0]         rom_addr,
  input  wire               d_sign,
  input  wire [7:0]         d_mag,
  output wire signed [15:0] acc
);
  reg [2:0] rom_code;
  always @* begin
    case (rom_addr)
      7'd 0: rom_code = 3'd7;
      7'd 1: rom_code = 3'd7;
      7'd 2: rom_code = 3'd3;
      7'd 3: rom_code = 3'd1;
      7'd 4: rom_code = 3'd2;
      7'd 5: rom_code = 3'd2;
      7'd 6: rom_code = 3'd2;
      7'd 7: rom_code = 3'd1;
      7'd 9: rom_code = 3'd5;
      7'd10: rom_code = 3'd6;
      7'd11: rom_code = 3'd2;
      7'd12: rom_code = 3'd7;
      7'd14: rom_code = 3'd7;
      7'd15: rom_code = 3'd1;
      7'd16: rom_code = 3'd6;
      7'd17: rom_code = 3'd1;
      7'd18: rom_code = 3'd6;
      7'd19: rom_code = 3'd6;
      7'd20: rom_code = 3'd7;
      7'd21: rom_code = 3'd1;
      7'd22: rom_code = 3'd7;
      7'd23: rom_code = 3'd7;
      7'd25: rom_code = 3'd1;
      7'd26: rom_code = 3'd6;
      7'd27: rom_code = 3'd3;
      7'd28: rom_code = 3'd6;
      7'd29: rom_code = 3'd3;
      7'd30: rom_code = 3'd2;
      7'd31: rom_code = 3'd1;
      7'd32: rom_code = 3'd7;
      7'd33: rom_code = 3'd3;
      7'd34: rom_code = 3'd5;
      7'd36: rom_code = 3'd5;
      7'd37: rom_code = 3'd6;
      7'd38: rom_code = 3'd1;
      7'd39: rom_code = 3'd5;
      7'd40: rom_code = 3'd2;
      7'd41: rom_code = 3'd3;
      7'd42: rom_code = 3'd7;
      7'd43: rom_code = 3'd6;
      7'd44: rom_code = 3'd5;
      7'd45: rom_code = 3'd3;
      7'd46: rom_code = 3'd5;
      7'd47: rom_code = 3'd2;
      7'd48: rom_code = 3'd7;
      7'd49: rom_code = 3'd1;
      7'd50: rom_code = 3'd5;
      7'd51: rom_code = 3'd1;
      7'd52: rom_code = 3'd7;
      7'd53: rom_code = 3'd7;
      7'd55: rom_code = 3'd5;
      7'd56: rom_code = 3'd5;
      7'd58: rom_code = 3'd1;
      7'd59: rom_code = 3'd7;
      7'd60: rom_code = 3'd2;
      7'd61: rom_code = 3'd6;
      7'd62: rom_code = 3'd7;
      7'd63: rom_code = 3'd2;
      7'd64: rom_code = 3'd5;
      7'd65: rom_code = 3'd5;
      7'd66: rom_code = 3'd3;
      7'd67: rom_code = 3'd7;
      7'd68: rom_code = 3'd2;
      7'd69: rom_code = 3'd5;
      7'd70: rom_code = 3'd1;
      7'd71: rom_code = 3'd6;
      7'd72: rom_code = 3'd7;
      7'd73: rom_code = 3'd1;
      7'd74: rom_code = 3'd7;
      7'd75: rom_code = 3'd1;
      7'd77: rom_code = 3'd2;
      7'd78: rom_code = 3'd5;
      7'd79: rom_code = 3'd5;
      7'd80: rom_code = 3'd3;
      7'd81: rom_code = 3'd7;
      7'd82: rom_code = 3'd7;
      7'd83: rom_code = 3'd6;
      7'd84: rom_code = 3'd6;
      7'd85: rom_code = 3'd5;
      7'd86: rom_code = 3'd1;
      7'd87: rom_code = 3'd3;
      7'd88: rom_code = 3'd5;
      7'd89: rom_code = 3'd3;
      7'd91: rom_code = 3'd2;
      7'd92: rom_code = 3'd3;
      7'd94: rom_code = 3'd6;
      7'd95: rom_code = 3'd5;
      default: rom_code = 3'd0;
    endcase
  end
  neat_pot3_nrn u_nrn (
    .mac_clk(mac_clk), .reset(reset), .rom_en(rom_en), .mac_en(mac_en),
    .rom_code(rom_code), .d_sign(d_sign), .d_mag(d_mag), .acc(acc)
  );
endmodule

(* keep_hierarchy *)
module neat_l2_nrn_37 (
  input  wire               mac_clk,
  input  wire               reset,
  input  wire               rom_en,
  input  wire               mac_en,
  input  wire [6:0]         rom_addr,
  input  wire               d_sign,
  input  wire [7:0]         d_mag,
  output wire signed [15:0] acc
);
  reg [2:0] rom_code;
  always @* begin
    case (rom_addr)
      7'd 1: rom_code = 3'd6;
      7'd 2: rom_code = 3'd1;
      7'd 3: rom_code = 3'd5;
      7'd 5: rom_code = 3'd6;
      7'd 6: rom_code = 3'd1;
      7'd 7: rom_code = 3'd1;
      7'd 8: rom_code = 3'd7;
      7'd 9: rom_code = 3'd2;
      7'd11: rom_code = 3'd2;
      7'd12: rom_code = 3'd2;
      7'd13: rom_code = 3'd6;
      7'd15: rom_code = 3'd6;
      7'd16: rom_code = 3'd7;
      7'd17: rom_code = 3'd1;
      7'd19: rom_code = 3'd1;
      7'd20: rom_code = 3'd1;
      7'd21: rom_code = 3'd1;
      7'd22: rom_code = 3'd2;
      7'd23: rom_code = 3'd5;
      7'd24: rom_code = 3'd2;
      7'd25: rom_code = 3'd7;
      7'd26: rom_code = 3'd7;
      7'd27: rom_code = 3'd7;
      7'd28: rom_code = 3'd7;
      7'd29: rom_code = 3'd2;
      7'd31: rom_code = 3'd2;
      7'd32: rom_code = 3'd6;
      7'd33: rom_code = 3'd6;
      7'd35: rom_code = 3'd3;
      7'd36: rom_code = 3'd5;
      7'd38: rom_code = 3'd2;
      7'd39: rom_code = 3'd6;
      7'd41: rom_code = 3'd2;
      7'd42: rom_code = 3'd7;
      7'd43: rom_code = 3'd5;
      7'd45: rom_code = 3'd6;
      7'd46: rom_code = 3'd1;
      7'd47: rom_code = 3'd6;
      7'd48: rom_code = 3'd5;
      7'd49: rom_code = 3'd6;
      7'd50: rom_code = 3'd1;
      7'd51: rom_code = 3'd3;
      7'd52: rom_code = 3'd7;
      7'd53: rom_code = 3'd5;
      7'd54: rom_code = 3'd7;
      7'd55: rom_code = 3'd6;
      7'd56: rom_code = 3'd5;
      7'd57: rom_code = 3'd5;
      7'd58: rom_code = 3'd7;
      7'd59: rom_code = 3'd6;
      7'd61: rom_code = 3'd7;
      7'd62: rom_code = 3'd7;
      7'd63: rom_code = 3'd3;
      7'd64: rom_code = 3'd3;
      7'd65: rom_code = 3'd6;
      7'd66: rom_code = 3'd5;
      7'd67: rom_code = 3'd7;
      7'd68: rom_code = 3'd2;
      7'd69: rom_code = 3'd7;
      7'd70: rom_code = 3'd7;
      7'd71: rom_code = 3'd3;
      7'd72: rom_code = 3'd6;
      7'd73: rom_code = 3'd6;
      7'd74: rom_code = 3'd2;
      7'd75: rom_code = 3'd5;
      7'd76: rom_code = 3'd7;
      7'd77: rom_code = 3'd5;
      7'd78: rom_code = 3'd6;
      7'd80: rom_code = 3'd3;
      7'd82: rom_code = 3'd7;
      7'd83: rom_code = 3'd5;
      7'd84: rom_code = 3'd3;
      7'd85: rom_code = 3'd1;
      7'd86: rom_code = 3'd7;
      7'd87: rom_code = 3'd5;
      7'd88: rom_code = 3'd6;
      7'd89: rom_code = 3'd1;
      7'd90: rom_code = 3'd6;
      7'd91: rom_code = 3'd5;
      7'd92: rom_code = 3'd1;
      7'd93: rom_code = 3'd2;
      7'd94: rom_code = 3'd7;
      7'd95: rom_code = 3'd7;
      default: rom_code = 3'd0;
    endcase
  end
  neat_pot3_nrn u_nrn (
    .mac_clk(mac_clk), .reset(reset), .rom_en(rom_en), .mac_en(mac_en),
    .rom_code(rom_code), .d_sign(d_sign), .d_mag(d_mag), .acc(acc)
  );
endmodule

(* keep_hierarchy *)
module neat_l2_nrn_38 (
  input  wire               mac_clk,
  input  wire               reset,
  input  wire               rom_en,
  input  wire               mac_en,
  input  wire [6:0]         rom_addr,
  input  wire               d_sign,
  input  wire [7:0]         d_mag,
  output wire signed [15:0] acc
);
  reg [2:0] rom_code;
  always @* begin
    case (rom_addr)
      7'd 0: rom_code = 3'd5;
      7'd 1: rom_code = 3'd1;
      7'd 2: rom_code = 3'd3;
      7'd 3: rom_code = 3'd2;
      7'd 4: rom_code = 3'd1;
      7'd 6: rom_code = 3'd6;
      7'd 7: rom_code = 3'd3;
      7'd 8: rom_code = 3'd5;
      7'd 9: rom_code = 3'd2;
      7'd10: rom_code = 3'd2;
      7'd11: rom_code = 3'd2;
      7'd12: rom_code = 3'd6;
      7'd13: rom_code = 3'd1;
      7'd14: rom_code = 3'd6;
      7'd15: rom_code = 3'd7;
      7'd16: rom_code = 3'd7;
      7'd17: rom_code = 3'd1;
      7'd18: rom_code = 3'd6;
      7'd19: rom_code = 3'd2;
      7'd20: rom_code = 3'd6;
      7'd21: rom_code = 3'd7;
      7'd22: rom_code = 3'd2;
      7'd24: rom_code = 3'd7;
      7'd26: rom_code = 3'd7;
      7'd27: rom_code = 3'd3;
      7'd28: rom_code = 3'd5;
      7'd29: rom_code = 3'd2;
      7'd30: rom_code = 3'd7;
      7'd31: rom_code = 3'd5;
      7'd32: rom_code = 3'd6;
      7'd33: rom_code = 3'd2;
      7'd34: rom_code = 3'd7;
      7'd37: rom_code = 3'd2;
      7'd38: rom_code = 3'd3;
      7'd39: rom_code = 3'd6;
      7'd41: rom_code = 3'd2;
      7'd42: rom_code = 3'd7;
      7'd43: rom_code = 3'd1;
      7'd44: rom_code = 3'd2;
      7'd45: rom_code = 3'd1;
      7'd46: rom_code = 3'd2;
      7'd47: rom_code = 3'd2;
      7'd48: rom_code = 3'd3;
      7'd49: rom_code = 3'd6;
      7'd50: rom_code = 3'd6;
      7'd51: rom_code = 3'd3;
      7'd52: rom_code = 3'd7;
      7'd53: rom_code = 3'd5;
      7'd54: rom_code = 3'd1;
      7'd57: rom_code = 3'd3;
      7'd58: rom_code = 3'd7;
      7'd61: rom_code = 3'd7;
      7'd62: rom_code = 3'd7;
      7'd63: rom_code = 3'd2;
      7'd64: rom_code = 3'd3;
      7'd66: rom_code = 3'd3;
      7'd67: rom_code = 3'd7;
      7'd68: rom_code = 3'd2;
      7'd69: rom_code = 3'd6;
      7'd70: rom_code = 3'd5;
      7'd71: rom_code = 3'd3;
      7'd72: rom_code = 3'd6;
      7'd73: rom_code = 3'd5;
      7'd74: rom_code = 3'd6;
      7'd75: rom_code = 3'd1;
      7'd76: rom_code = 3'd6;
      7'd77: rom_code = 3'd3;
      7'd78: rom_code = 3'd7;
      7'd80: rom_code = 3'd3;
      7'd82: rom_code = 3'd6;
      7'd83: rom_code = 3'd5;
      7'd84: rom_code = 3'd5;
      7'd86: rom_code = 3'd7;
      7'd87: rom_code = 3'd7;
      7'd88: rom_code = 3'd5;
      7'd90: rom_code = 3'd7;
      7'd91: rom_code = 3'd2;
      7'd92: rom_code = 3'd1;
      7'd93: rom_code = 3'd1;
      7'd94: rom_code = 3'd5;
      default: rom_code = 3'd0;
    endcase
  end
  neat_pot3_nrn u_nrn (
    .mac_clk(mac_clk), .reset(reset), .rom_en(rom_en), .mac_en(mac_en),
    .rom_code(rom_code), .d_sign(d_sign), .d_mag(d_mag), .acc(acc)
  );
endmodule

(* keep_hierarchy *)
module neat_l2_nrn_39 (
  input  wire               mac_clk,
  input  wire               reset,
  input  wire               rom_en,
  input  wire               mac_en,
  input  wire [6:0]         rom_addr,
  input  wire               d_sign,
  input  wire [7:0]         d_mag,
  output wire signed [15:0] acc
);
  reg [2:0] rom_code;
  always @* begin
    case (rom_addr)
      7'd 0: rom_code = 3'd1;
      7'd 1: rom_code = 3'd7;
      7'd 3: rom_code = 3'd1;
      7'd 4: rom_code = 3'd3;
      7'd 5: rom_code = 3'd7;
      7'd 6: rom_code = 3'd2;
      7'd 7: rom_code = 3'd5;
      7'd 9: rom_code = 3'd5;
      7'd10: rom_code = 3'd7;
      7'd11: rom_code = 3'd2;
      7'd12: rom_code = 3'd7;
      7'd14: rom_code = 3'd6;
      7'd15: rom_code = 3'd2;
      7'd16: rom_code = 3'd3;
      7'd17: rom_code = 3'd3;
      7'd18: rom_code = 3'd7;
      7'd19: rom_code = 3'd6;
      7'd20: rom_code = 3'd5;
      7'd21: rom_code = 3'd1;
      7'd22: rom_code = 3'd7;
      7'd23: rom_code = 3'd1;
      7'd24: rom_code = 3'd5;
      7'd25: rom_code = 3'd2;
      7'd26: rom_code = 3'd5;
      7'd27: rom_code = 3'd1;
      7'd28: rom_code = 3'd5;
      7'd29: rom_code = 3'd1;
      7'd30: rom_code = 3'd3;
      7'd31: rom_code = 3'd1;
      7'd32: rom_code = 3'd7;
      7'd33: rom_code = 3'd1;
      7'd34: rom_code = 3'd6;
      7'd35: rom_code = 3'd6;
      7'd36: rom_code = 3'd1;
      7'd37: rom_code = 3'd7;
      7'd38: rom_code = 3'd7;
      7'd39: rom_code = 3'd6;
      7'd41: rom_code = 3'd1;
      7'd42: rom_code = 3'd7;
      7'd43: rom_code = 3'd6;
      7'd44: rom_code = 3'd7;
      7'd45: rom_code = 3'd5;
      7'd47: rom_code = 3'd6;
      7'd48: rom_code = 3'd6;
      7'd49: rom_code = 3'd1;
      7'd50: rom_code = 3'd1;
      7'd51: rom_code = 3'd2;
      7'd52: rom_code = 3'd2;
      7'd57: rom_code = 3'd1;
      7'd59: rom_code = 3'd7;
      7'd60: rom_code = 3'd3;
      7'd62: rom_code = 3'd7;
      7'd63: rom_code = 3'd2;
      7'd64: rom_code = 3'd5;
      7'd65: rom_code = 3'd6;
      7'd66: rom_code = 3'd1;
      7'd67: rom_code = 3'd7;
      7'd68: rom_code = 3'd1;
      7'd69: rom_code = 3'd6;
      7'd70: rom_code = 3'd1;
      7'd71: rom_code = 3'd7;
      7'd72: rom_code = 3'd5;
      7'd73: rom_code = 3'd2;
      7'd75: rom_code = 3'd2;
      7'd76: rom_code = 3'd7;
      7'd77: rom_code = 3'd1;
      7'd79: rom_code = 3'd7;
      7'd81: rom_code = 3'd6;
      7'd82: rom_code = 3'd7;
      7'd83: rom_code = 3'd2;
      7'd84: rom_code = 3'd6;
      7'd85: rom_code = 3'd1;
      7'd86: rom_code = 3'd2;
      7'd87: rom_code = 3'd2;
      7'd88: rom_code = 3'd7;
      7'd89: rom_code = 3'd6;
      7'd90: rom_code = 3'd3;
      7'd91: rom_code = 3'd1;
      7'd92: rom_code = 3'd2;
      7'd93: rom_code = 3'd7;
      7'd94: rom_code = 3'd7;
      7'd95: rom_code = 3'd5;
      default: rom_code = 3'd0;
    endcase
  end
  neat_pot3_nrn u_nrn (
    .mac_clk(mac_clk), .reset(reset), .rom_en(rom_en), .mac_en(mac_en),
    .rom_code(rom_code), .d_sign(d_sign), .d_mag(d_mag), .acc(acc)
  );
endmodule

(* keep_hierarchy *)
module neat_l2_nrn_40 (
  input  wire               mac_clk,
  input  wire               reset,
  input  wire               rom_en,
  input  wire               mac_en,
  input  wire [6:0]         rom_addr,
  input  wire               d_sign,
  input  wire [7:0]         d_mag,
  output wire signed [15:0] acc
);
  reg [2:0] rom_code;
  always @* begin
    case (rom_addr)
      7'd 0: rom_code = 3'd7;
      7'd 1: rom_code = 3'd2;
      7'd 2: rom_code = 3'd1;
      7'd 3: rom_code = 3'd5;
      7'd 5: rom_code = 3'd2;
      7'd 6: rom_code = 3'd7;
      7'd 7: rom_code = 3'd6;
      7'd 9: rom_code = 3'd6;
      7'd10: rom_code = 3'd3;
      7'd11: rom_code = 3'd7;
      7'd12: rom_code = 3'd1;
      7'd13: rom_code = 3'd2;
      7'd14: rom_code = 3'd5;
      7'd15: rom_code = 3'd1;
      7'd16: rom_code = 3'd7;
      7'd17: rom_code = 3'd2;
      7'd18: rom_code = 3'd5;
      7'd19: rom_code = 3'd7;
      7'd20: rom_code = 3'd7;
      7'd21: rom_code = 3'd2;
      7'd22: rom_code = 3'd5;
      7'd23: rom_code = 3'd5;
      7'd25: rom_code = 3'd6;
      7'd26: rom_code = 3'd3;
      7'd28: rom_code = 3'd5;
      7'd31: rom_code = 3'd1;
      7'd32: rom_code = 3'd5;
      7'd33: rom_code = 3'd7;
      7'd34: rom_code = 3'd2;
      7'd35: rom_code = 3'd6;
      7'd36: rom_code = 3'd7;
      7'd37: rom_code = 3'd1;
      7'd39: rom_code = 3'd7;
      7'd42: rom_code = 3'd5;
      7'd43: rom_code = 3'd5;
      7'd44: rom_code = 3'd1;
      7'd45: rom_code = 3'd2;
      7'd46: rom_code = 3'd7;
      7'd47: rom_code = 3'd1;
      7'd50: rom_code = 3'd1;
      7'd51: rom_code = 3'd2;
      7'd53: rom_code = 3'd2;
      7'd54: rom_code = 3'd6;
      7'd55: rom_code = 3'd7;
      7'd56: rom_code = 3'd1;
      7'd57: rom_code = 3'd3;
      7'd58: rom_code = 3'd1;
      7'd59: rom_code = 3'd7;
      7'd60: rom_code = 3'd7;
      7'd61: rom_code = 3'd6;
      7'd62: rom_code = 3'd7;
      7'd64: rom_code = 3'd6;
      7'd65: rom_code = 3'd7;
      7'd66: rom_code = 3'd6;
      7'd67: rom_code = 3'd7;
      7'd68: rom_code = 3'd1;
      7'd70: rom_code = 3'd2;
      7'd71: rom_code = 3'd6;
      7'd72: rom_code = 3'd6;
      7'd73: rom_code = 3'd2;
      7'd74: rom_code = 3'd6;
      7'd75: rom_code = 3'd2;
      7'd76: rom_code = 3'd6;
      7'd77: rom_code = 3'd7;
      7'd80: rom_code = 3'd3;
      7'd81: rom_code = 3'd6;
      7'd82: rom_code = 3'd6;
      7'd83: rom_code = 3'd6;
      7'd84: rom_code = 3'd7;
      7'd85: rom_code = 3'd5;
      7'd86: rom_code = 3'd2;
      7'd87: rom_code = 3'd7;
      7'd88: rom_code = 3'd6;
      7'd89: rom_code = 3'd1;
      7'd90: rom_code = 3'd3;
      7'd92: rom_code = 3'd2;
      7'd94: rom_code = 3'd2;
      default: rom_code = 3'd0;
    endcase
  end
  neat_pot3_nrn u_nrn (
    .mac_clk(mac_clk), .reset(reset), .rom_en(rom_en), .mac_en(mac_en),
    .rom_code(rom_code), .d_sign(d_sign), .d_mag(d_mag), .acc(acc)
  );
endmodule

(* keep_hierarchy *)
module neat_l2_nrn_41 (
  input  wire               mac_clk,
  input  wire               reset,
  input  wire               rom_en,
  input  wire               mac_en,
  input  wire [6:0]         rom_addr,
  input  wire               d_sign,
  input  wire [7:0]         d_mag,
  output wire signed [15:0] acc
);
  reg [2:0] rom_code;
  always @* begin
    case (rom_addr)
      7'd 0: rom_code = 3'd7;
      7'd 1: rom_code = 3'd7;
      7'd 3: rom_code = 3'd2;
      7'd 5: rom_code = 3'd2;
      7'd 6: rom_code = 3'd6;
      7'd 7: rom_code = 3'd1;
      7'd 8: rom_code = 3'd2;
      7'd 9: rom_code = 3'd6;
      7'd10: rom_code = 3'd3;
      7'd12: rom_code = 3'd6;
      7'd13: rom_code = 3'd5;
      7'd15: rom_code = 3'd6;
      7'd16: rom_code = 3'd6;
      7'd17: rom_code = 3'd5;
      7'd19: rom_code = 3'd5;
      7'd20: rom_code = 3'd5;
      7'd21: rom_code = 3'd1;
      7'd22: rom_code = 3'd5;
      7'd23: rom_code = 3'd7;
      7'd25: rom_code = 3'd2;
      7'd26: rom_code = 3'd1;
      7'd27: rom_code = 3'd1;
      7'd28: rom_code = 3'd3;
      7'd30: rom_code = 3'd1;
      7'd31: rom_code = 3'd1;
      7'd32: rom_code = 3'd6;
      7'd34: rom_code = 3'd2;
      7'd37: rom_code = 3'd2;
      7'd38: rom_code = 3'd2;
      7'd39: rom_code = 3'd6;
      7'd41: rom_code = 3'd2;
      7'd42: rom_code = 3'd7;
      7'd43: rom_code = 3'd3;
      7'd45: rom_code = 3'd2;
      7'd46: rom_code = 3'd7;
      7'd47: rom_code = 3'd3;
      7'd48: rom_code = 3'd7;
      7'd49: rom_code = 3'd2;
      7'd50: rom_code = 3'd6;
      7'd51: rom_code = 3'd2;
      7'd53: rom_code = 3'd6;
      7'd54: rom_code = 3'd7;
      7'd55: rom_code = 3'd1;
      7'd56: rom_code = 3'd2;
      7'd57: rom_code = 3'd2;
      7'd58: rom_code = 3'd6;
      7'd59: rom_code = 3'd5;
      7'd61: rom_code = 3'd3;
      7'd62: rom_code = 3'd7;
      7'd63: rom_code = 3'd2;
      7'd64: rom_code = 3'd5;
      7'd65: rom_code = 3'd2;
      7'd67: rom_code = 3'd7;
      7'd68: rom_code = 3'd1;
      7'd69: rom_code = 3'd6;
      7'd70: rom_code = 3'd1;
      7'd71: rom_code = 3'd6;
      7'd72: rom_code = 3'd7;
      7'd73: rom_code = 3'd6;
      7'd74: rom_code = 3'd5;
      7'd75: rom_code = 3'd1;
      7'd76: rom_code = 3'd1;
      7'd77: rom_code = 3'd6;
      7'd78: rom_code = 3'd6;
      7'd79: rom_code = 3'd2;
      7'd80: rom_code = 3'd5;
      7'd81: rom_code = 3'd7;
      7'd82: rom_code = 3'd2;
      7'd83: rom_code = 3'd1;
      7'd84: rom_code = 3'd7;
      7'd85: rom_code = 3'd7;
      7'd86: rom_code = 3'd7;
      7'd87: rom_code = 3'd2;
      7'd88: rom_code = 3'd7;
      7'd91: rom_code = 3'd1;
      7'd92: rom_code = 3'd2;
      7'd93: rom_code = 3'd1;
      7'd94: rom_code = 3'd2;
      7'd95: rom_code = 3'd2;
      default: rom_code = 3'd0;
    endcase
  end
  neat_pot3_nrn u_nrn (
    .mac_clk(mac_clk), .reset(reset), .rom_en(rom_en), .mac_en(mac_en),
    .rom_code(rom_code), .d_sign(d_sign), .d_mag(d_mag), .acc(acc)
  );
endmodule

(* keep_hierarchy *)
module neat_l2_nrn_42 (
  input  wire               mac_clk,
  input  wire               reset,
  input  wire               rom_en,
  input  wire               mac_en,
  input  wire [6:0]         rom_addr,
  input  wire               d_sign,
  input  wire [7:0]         d_mag,
  output wire signed [15:0] acc
);
  reg [2:0] rom_code;
  always @* begin
    case (rom_addr)
      7'd 0: rom_code = 3'd6;
      7'd 1: rom_code = 3'd2;
      7'd 2: rom_code = 3'd5;
      7'd 3: rom_code = 3'd5;
      7'd 5: rom_code = 3'd6;
      7'd 6: rom_code = 3'd5;
      7'd 7: rom_code = 3'd5;
      7'd 8: rom_code = 3'd6;
      7'd 9: rom_code = 3'd5;
      7'd10: rom_code = 3'd7;
      7'd11: rom_code = 3'd5;
      7'd12: rom_code = 3'd7;
      7'd13: rom_code = 3'd5;
      7'd14: rom_code = 3'd2;
      7'd15: rom_code = 3'd3;
      7'd16: rom_code = 3'd1;
      7'd17: rom_code = 3'd1;
      7'd18: rom_code = 3'd3;
      7'd19: rom_code = 3'd3;
      7'd20: rom_code = 3'd1;
      7'd23: rom_code = 3'd6;
      7'd24: rom_code = 3'd6;
      7'd25: rom_code = 3'd5;
      7'd26: rom_code = 3'd1;
      7'd27: rom_code = 3'd7;
      7'd28: rom_code = 3'd7;
      7'd29: rom_code = 3'd2;
      7'd30: rom_code = 3'd1;
      7'd31: rom_code = 3'd7;
      7'd32: rom_code = 3'd1;
      7'd33: rom_code = 3'd5;
      7'd34: rom_code = 3'd1;
      7'd35: rom_code = 3'd5;
      7'd36: rom_code = 3'd7;
      7'd37: rom_code = 3'd2;
      7'd38: rom_code = 3'd1;
      7'd39: rom_code = 3'd1;
      7'd41: rom_code = 3'd7;
      7'd42: rom_code = 3'd7;
      7'd43: rom_code = 3'd2;
      7'd44: rom_code = 3'd2;
      7'd45: rom_code = 3'd2;
      7'd46: rom_code = 3'd6;
      7'd47: rom_code = 3'd6;
      7'd48: rom_code = 3'd3;
      7'd49: rom_code = 3'd1;
      7'd50: rom_code = 3'd5;
      7'd51: rom_code = 3'd1;
      7'd52: rom_code = 3'd7;
      7'd53: rom_code = 3'd1;
      7'd54: rom_code = 3'd2;
      7'd56: rom_code = 3'd1;
      7'd57: rom_code = 3'd2;
      7'd58: rom_code = 3'd1;
      7'd60: rom_code = 3'd7;
      7'd61: rom_code = 3'd7;
      7'd62: rom_code = 3'd5;
      7'd63: rom_code = 3'd7;
      7'd66: rom_code = 3'd6;
      7'd67: rom_code = 3'd6;
      7'd68: rom_code = 3'd3;
      7'd69: rom_code = 3'd7;
      7'd70: rom_code = 3'd5;
      7'd71: rom_code = 3'd3;
      7'd72: rom_code = 3'd5;
      7'd74: rom_code = 3'd2;
      7'd75: rom_code = 3'd1;
      7'd76: rom_code = 3'd7;
      7'd77: rom_code = 3'd7;
      7'd78: rom_code = 3'd6;
      7'd80: rom_code = 3'd1;
      7'd81: rom_code = 3'd5;
      7'd82: rom_code = 3'd7;
      7'd83: rom_code = 3'd5;
      7'd84: rom_code = 3'd7;
      7'd86: rom_code = 3'd6;
      7'd87: rom_code = 3'd7;
      7'd88: rom_code = 3'd6;
      7'd89: rom_code = 3'd5;
      7'd90: rom_code = 3'd1;
      7'd91: rom_code = 3'd5;
      7'd92: rom_code = 3'd2;
      7'd93: rom_code = 3'd1;
      7'd94: rom_code = 3'd7;
      7'd95: rom_code = 3'd1;
      default: rom_code = 3'd0;
    endcase
  end
  neat_pot3_nrn u_nrn (
    .mac_clk(mac_clk), .reset(reset), .rom_en(rom_en), .mac_en(mac_en),
    .rom_code(rom_code), .d_sign(d_sign), .d_mag(d_mag), .acc(acc)
  );
endmodule

(* keep_hierarchy *)
module neat_l2_nrn_43 (
  input  wire               mac_clk,
  input  wire               reset,
  input  wire               rom_en,
  input  wire               mac_en,
  input  wire [6:0]         rom_addr,
  input  wire               d_sign,
  input  wire [7:0]         d_mag,
  output wire signed [15:0] acc
);
  reg [2:0] rom_code;
  always @* begin
    case (rom_addr)
      7'd 1: rom_code = 3'd6;
      7'd 2: rom_code = 3'd5;
      7'd 3: rom_code = 3'd5;
      7'd 4: rom_code = 3'd2;
      7'd 5: rom_code = 3'd7;
      7'd 6: rom_code = 3'd2;
      7'd 7: rom_code = 3'd7;
      7'd 8: rom_code = 3'd6;
      7'd11: rom_code = 3'd2;
      7'd13: rom_code = 3'd2;
      7'd14: rom_code = 3'd2;
      7'd16: rom_code = 3'd5;
      7'd17: rom_code = 3'd6;
      7'd19: rom_code = 3'd2;
      7'd20: rom_code = 3'd7;
      7'd21: rom_code = 3'd6;
      7'd23: rom_code = 3'd7;
      7'd24: rom_code = 3'd3;
      7'd25: rom_code = 3'd2;
      7'd26: rom_code = 3'd7;
      7'd28: rom_code = 3'd6;
      7'd29: rom_code = 3'd7;
      7'd30: rom_code = 3'd2;
      7'd32: rom_code = 3'd2;
      7'd33: rom_code = 3'd2;
      7'd34: rom_code = 3'd6;
      7'd35: rom_code = 3'd5;
      7'd36: rom_code = 3'd3;
      7'd37: rom_code = 3'd6;
      7'd38: rom_code = 3'd5;
      7'd39: rom_code = 3'd5;
      7'd40: rom_code = 3'd2;
      7'd42: rom_code = 3'd2;
      7'd43: rom_code = 3'd7;
      7'd44: rom_code = 3'd2;
      7'd45: rom_code = 3'd5;
      7'd46: rom_code = 3'd6;
      7'd47: rom_code = 3'd2;
      7'd48: rom_code = 3'd6;
      7'd49: rom_code = 3'd5;
      7'd50: rom_code = 3'd5;
      7'd51: rom_code = 3'd6;
      7'd52: rom_code = 3'd1;
      7'd53: rom_code = 3'd7;
      7'd56: rom_code = 3'd3;
      7'd57: rom_code = 3'd2;
      7'd58: rom_code = 3'd6;
      7'd59: rom_code = 3'd6;
      7'd60: rom_code = 3'd2;
      7'd61: rom_code = 3'd6;
      7'd62: rom_code = 3'd7;
      7'd63: rom_code = 3'd3;
      7'd64: rom_code = 3'd5;
      7'd66: rom_code = 3'd2;
      7'd67: rom_code = 3'd7;
      7'd68: rom_code = 3'd6;
      7'd69: rom_code = 3'd6;
      7'd70: rom_code = 3'd5;
      7'd71: rom_code = 3'd7;
      7'd72: rom_code = 3'd7;
      7'd73: rom_code = 3'd1;
      7'd74: rom_code = 3'd2;
      7'd75: rom_code = 3'd2;
      7'd76: rom_code = 3'd6;
      7'd79: rom_code = 3'd6;
      7'd81: rom_code = 3'd2;
      7'd82: rom_code = 3'd2;
      7'd83: rom_code = 3'd6;
      7'd84: rom_code = 3'd1;
      7'd85: rom_code = 3'd1;
      7'd86: rom_code = 3'd7;
      7'd87: rom_code = 3'd5;
      7'd88: rom_code = 3'd2;
      7'd89: rom_code = 3'd3;
      7'd90: rom_code = 3'd1;
      7'd91: rom_code = 3'd6;
      7'd92: rom_code = 3'd6;
      7'd93: rom_code = 3'd6;
      7'd94: rom_code = 3'd6;
      7'd95: rom_code = 3'd7;
      default: rom_code = 3'd0;
    endcase
  end
  neat_pot3_nrn u_nrn (
    .mac_clk(mac_clk), .reset(reset), .rom_en(rom_en), .mac_en(mac_en),
    .rom_code(rom_code), .d_sign(d_sign), .d_mag(d_mag), .acc(acc)
  );
endmodule

(* keep_hierarchy *)
module neat_l2_nrn_44 (
  input  wire               mac_clk,
  input  wire               reset,
  input  wire               rom_en,
  input  wire               mac_en,
  input  wire [6:0]         rom_addr,
  input  wire               d_sign,
  input  wire [7:0]         d_mag,
  output wire signed [15:0] acc
);
  reg [2:0] rom_code;
  always @* begin
    case (rom_addr)
      7'd 0: rom_code = 3'd7;
      7'd 1: rom_code = 3'd2;
      7'd 2: rom_code = 3'd7;
      7'd 3: rom_code = 3'd6;
      7'd 5: rom_code = 3'd7;
      7'd 6: rom_code = 3'd6;
      7'd 7: rom_code = 3'd6;
      7'd 8: rom_code = 3'd7;
      7'd 9: rom_code = 3'd1;
      7'd10: rom_code = 3'd1;
      7'd11: rom_code = 3'd5;
      7'd12: rom_code = 3'd7;
      7'd13: rom_code = 3'd7;
      7'd14: rom_code = 3'd7;
      7'd15: rom_code = 3'd5;
      7'd16: rom_code = 3'd1;
      7'd17: rom_code = 3'd2;
      7'd18: rom_code = 3'd3;
      7'd19: rom_code = 3'd3;
      7'd21: rom_code = 3'd2;
      7'd22: rom_code = 3'd6;
      7'd24: rom_code = 3'd7;
      7'd25: rom_code = 3'd1;
      7'd26: rom_code = 3'd2;
      7'd27: rom_code = 3'd7;
      7'd28: rom_code = 3'd7;
      7'd29: rom_code = 3'd3;
      7'd30: rom_code = 3'd6;
      7'd31: rom_code = 3'd7;
      7'd32: rom_code = 3'd6;
      7'd33: rom_code = 3'd7;
      7'd34: rom_code = 3'd7;
      7'd35: rom_code = 3'd6;
      7'd36: rom_code = 3'd7;
      7'd37: rom_code = 3'd3;
      7'd38: rom_code = 3'd6;
      7'd39: rom_code = 3'd6;
      7'd40: rom_code = 3'd5;
      7'd41: rom_code = 3'd7;
      7'd42: rom_code = 3'd7;
      7'd43: rom_code = 3'd2;
      7'd44: rom_code = 3'd2;
      7'd46: rom_code = 3'd7;
      7'd47: rom_code = 3'd5;
      7'd48: rom_code = 3'd3;
      7'd49: rom_code = 3'd3;
      7'd50: rom_code = 3'd7;
      7'd51: rom_code = 3'd2;
      7'd52: rom_code = 3'd7;
      7'd53: rom_code = 3'd5;
      7'd55: rom_code = 3'd1;
      7'd56: rom_code = 3'd3;
      7'd57: rom_code = 3'd2;
      7'd59: rom_code = 3'd1;
      7'd60: rom_code = 3'd7;
      7'd61: rom_code = 3'd7;
      7'd62: rom_code = 3'd6;
      7'd63: rom_code = 3'd6;
      7'd64: rom_code = 3'd5;
      7'd65: rom_code = 3'd5;
      7'd66: rom_code = 3'd7;
      7'd67: rom_code = 3'd7;
      7'd68: rom_code = 3'd2;
      7'd69: rom_code = 3'd7;
      7'd71: rom_code = 3'd3;
      7'd72: rom_code = 3'd7;
      7'd73: rom_code = 3'd1;
      7'd74: rom_code = 3'd1;
      7'd75: rom_code = 3'd1;
      7'd76: rom_code = 3'd6;
      7'd77: rom_code = 3'd6;
      7'd78: rom_code = 3'd7;
      7'd79: rom_code = 3'd2;
      7'd80: rom_code = 3'd3;
      7'd82: rom_code = 3'd7;
      7'd83: rom_code = 3'd5;
      7'd84: rom_code = 3'd7;
      7'd85: rom_code = 3'd3;
      7'd86: rom_code = 3'd7;
      7'd87: rom_code = 3'd7;
      7'd88: rom_code = 3'd5;
      7'd89: rom_code = 3'd2;
      7'd90: rom_code = 3'd1;
      7'd91: rom_code = 3'd7;
      7'd92: rom_code = 3'd2;
      7'd93: rom_code = 3'd2;
      7'd94: rom_code = 3'd6;
      default: rom_code = 3'd0;
    endcase
  end
  neat_pot3_nrn u_nrn (
    .mac_clk(mac_clk), .reset(reset), .rom_en(rom_en), .mac_en(mac_en),
    .rom_code(rom_code), .d_sign(d_sign), .d_mag(d_mag), .acc(acc)
  );
endmodule

(* keep_hierarchy *)
module neat_l2_nrn_45 (
  input  wire               mac_clk,
  input  wire               reset,
  input  wire               rom_en,
  input  wire               mac_en,
  input  wire [6:0]         rom_addr,
  input  wire               d_sign,
  input  wire [7:0]         d_mag,
  output wire signed [15:0] acc
);
  reg [2:0] rom_code;
  always @* begin
    case (rom_addr)
      7'd 0: rom_code = 3'd5;
      7'd 1: rom_code = 3'd7;
      7'd 2: rom_code = 3'd1;
      7'd 3: rom_code = 3'd5;
      7'd 4: rom_code = 3'd6;
      7'd 5: rom_code = 3'd7;
      7'd 6: rom_code = 3'd5;
      7'd 7: rom_code = 3'd6;
      7'd 8: rom_code = 3'd6;
      7'd 9: rom_code = 3'd1;
      7'd10: rom_code = 3'd5;
      7'd11: rom_code = 3'd2;
      7'd12: rom_code = 3'd2;
      7'd13: rom_code = 3'd1;
      7'd14: rom_code = 3'd3;
      7'd15: rom_code = 3'd6;
      7'd16: rom_code = 3'd7;
      7'd17: rom_code = 3'd7;
      7'd18: rom_code = 3'd3;
      7'd19: rom_code = 3'd1;
      7'd20: rom_code = 3'd2;
      7'd21: rom_code = 3'd1;
      7'd22: rom_code = 3'd5;
      7'd23: rom_code = 3'd7;
      7'd24: rom_code = 3'd3;
      7'd26: rom_code = 3'd6;
      7'd27: rom_code = 3'd1;
      7'd28: rom_code = 3'd7;
      7'd29: rom_code = 3'd1;
      7'd30: rom_code = 3'd2;
      7'd31: rom_code = 3'd2;
      7'd32: rom_code = 3'd5;
      7'd33: rom_code = 3'd2;
      7'd34: rom_code = 3'd5;
      7'd35: rom_code = 3'd3;
      7'd36: rom_code = 3'd2;
      7'd37: rom_code = 3'd6;
      7'd38: rom_code = 3'd2;
      7'd39: rom_code = 3'd6;
      7'd40: rom_code = 3'd2;
      7'd41: rom_code = 3'd2;
      7'd42: rom_code = 3'd1;
      7'd43: rom_code = 3'd7;
      7'd44: rom_code = 3'd7;
      7'd45: rom_code = 3'd7;
      7'd46: rom_code = 3'd6;
      7'd47: rom_code = 3'd7;
      7'd48: rom_code = 3'd7;
      7'd49: rom_code = 3'd1;
      7'd50: rom_code = 3'd1;
      7'd51: rom_code = 3'd7;
      7'd54: rom_code = 3'd1;
      7'd55: rom_code = 3'd6;
      7'd56: rom_code = 3'd6;
      7'd58: rom_code = 3'd6;
      7'd59: rom_code = 3'd6;
      7'd60: rom_code = 3'd3;
      7'd61: rom_code = 3'd2;
      7'd62: rom_code = 3'd7;
      7'd63: rom_code = 3'd1;
      7'd64: rom_code = 3'd2;
      7'd65: rom_code = 3'd6;
      7'd66: rom_code = 3'd2;
      7'd67: rom_code = 3'd7;
      7'd68: rom_code = 3'd1;
      7'd69: rom_code = 3'd5;
      7'd70: rom_code = 3'd7;
      7'd71: rom_code = 3'd7;
      7'd72: rom_code = 3'd5;
      7'd76: rom_code = 3'd1;
      7'd78: rom_code = 3'd6;
      7'd79: rom_code = 3'd7;
      7'd80: rom_code = 3'd1;
      7'd81: rom_code = 3'd2;
      7'd82: rom_code = 3'd6;
      7'd83: rom_code = 3'd6;
      7'd85: rom_code = 3'd3;
      7'd86: rom_code = 3'd5;
      7'd87: rom_code = 3'd5;
      7'd88: rom_code = 3'd1;
      7'd91: rom_code = 3'd5;
      7'd93: rom_code = 3'd5;
      7'd94: rom_code = 3'd1;
      7'd95: rom_code = 3'd7;
      default: rom_code = 3'd0;
    endcase
  end
  neat_pot3_nrn u_nrn (
    .mac_clk(mac_clk), .reset(reset), .rom_en(rom_en), .mac_en(mac_en),
    .rom_code(rom_code), .d_sign(d_sign), .d_mag(d_mag), .acc(acc)
  );
endmodule

(* keep_hierarchy *)
module neat_l2_nrn_46 (
  input  wire               mac_clk,
  input  wire               reset,
  input  wire               rom_en,
  input  wire               mac_en,
  input  wire [6:0]         rom_addr,
  input  wire               d_sign,
  input  wire [7:0]         d_mag,
  output wire signed [15:0] acc
);
  reg [2:0] rom_code;
  always @* begin
    case (rom_addr)
      7'd 0: rom_code = 3'd6;
      7'd 1: rom_code = 3'd6;
      7'd 2: rom_code = 3'd2;
      7'd 3: rom_code = 3'd7;
      7'd 4: rom_code = 3'd6;
      7'd 5: rom_code = 3'd2;
      7'd 9: rom_code = 3'd2;
      7'd10: rom_code = 3'd7;
      7'd11: rom_code = 3'd2;
      7'd12: rom_code = 3'd5;
      7'd13: rom_code = 3'd1;
      7'd14: rom_code = 3'd2;
      7'd15: rom_code = 3'd2;
      7'd17: rom_code = 3'd2;
      7'd18: rom_code = 3'd1;
      7'd19: rom_code = 3'd6;
      7'd20: rom_code = 3'd1;
      7'd21: rom_code = 3'd5;
      7'd22: rom_code = 3'd1;
      7'd23: rom_code = 3'd7;
      7'd25: rom_code = 3'd6;
      7'd26: rom_code = 3'd6;
      7'd27: rom_code = 3'd2;
      7'd28: rom_code = 3'd5;
      7'd29: rom_code = 3'd3;
      7'd32: rom_code = 3'd5;
      7'd33: rom_code = 3'd7;
      7'd34: rom_code = 3'd3;
      7'd35: rom_code = 3'd1;
      7'd36: rom_code = 3'd7;
      7'd38: rom_code = 3'd1;
      7'd39: rom_code = 3'd7;
      7'd40: rom_code = 3'd1;
      7'd41: rom_code = 3'd2;
      7'd42: rom_code = 3'd6;
      7'd43: rom_code = 3'd1;
      7'd44: rom_code = 3'd5;
      7'd45: rom_code = 3'd6;
      7'd46: rom_code = 3'd5;
      7'd47: rom_code = 3'd5;
      7'd48: rom_code = 3'd7;
      7'd49: rom_code = 3'd6;
      7'd50: rom_code = 3'd2;
      7'd51: rom_code = 3'd2;
      7'd52: rom_code = 3'd6;
      7'd53: rom_code = 3'd1;
      7'd54: rom_code = 3'd7;
      7'd55: rom_code = 3'd1;
      7'd56: rom_code = 3'd7;
      7'd57: rom_code = 3'd6;
      7'd58: rom_code = 3'd6;
      7'd59: rom_code = 3'd5;
      7'd60: rom_code = 3'd2;
      7'd61: rom_code = 3'd7;
      7'd62: rom_code = 3'd7;
      7'd63: rom_code = 3'd6;
      7'd64: rom_code = 3'd1;
      7'd65: rom_code = 3'd1;
      7'd66: rom_code = 3'd5;
      7'd67: rom_code = 3'd7;
      7'd68: rom_code = 3'd3;
      7'd69: rom_code = 3'd3;
      7'd71: rom_code = 3'd1;
      7'd72: rom_code = 3'd5;
      7'd74: rom_code = 3'd6;
      7'd75: rom_code = 3'd6;
      7'd76: rom_code = 3'd6;
      7'd78: rom_code = 3'd2;
      7'd79: rom_code = 3'd1;
      7'd81: rom_code = 3'd5;
      7'd82: rom_code = 3'd7;
      7'd83: rom_code = 3'd2;
      7'd84: rom_code = 3'd6;
      7'd85: rom_code = 3'd2;
      7'd86: rom_code = 3'd7;
      7'd87: rom_code = 3'd2;
      7'd88: rom_code = 3'd7;
      7'd89: rom_code = 3'd5;
      7'd90: rom_code = 3'd5;
      7'd91: rom_code = 3'd5;
      7'd93: rom_code = 3'd2;
      7'd94: rom_code = 3'd6;
      default: rom_code = 3'd0;
    endcase
  end
  neat_pot3_nrn u_nrn (
    .mac_clk(mac_clk), .reset(reset), .rom_en(rom_en), .mac_en(mac_en),
    .rom_code(rom_code), .d_sign(d_sign), .d_mag(d_mag), .acc(acc)
  );
endmodule

(* keep_hierarchy *)
module neat_l2_nrn_47 (
  input  wire               mac_clk,
  input  wire               reset,
  input  wire               rom_en,
  input  wire               mac_en,
  input  wire [6:0]         rom_addr,
  input  wire               d_sign,
  input  wire [7:0]         d_mag,
  output wire signed [15:0] acc
);
  reg [2:0] rom_code;
  always @* begin
    case (rom_addr)
      7'd 0: rom_code = 3'd6;
      7'd 1: rom_code = 3'd7;
      7'd 2: rom_code = 3'd1;
      7'd 3: rom_code = 3'd6;
      7'd 7: rom_code = 3'd5;
      7'd12: rom_code = 3'd7;
      7'd13: rom_code = 3'd2;
      7'd14: rom_code = 3'd6;
      7'd16: rom_code = 3'd6;
      7'd17: rom_code = 3'd1;
      7'd18: rom_code = 3'd2;
      7'd20: rom_code = 3'd1;
      7'd21: rom_code = 3'd7;
      7'd22: rom_code = 3'd7;
      7'd26: rom_code = 3'd5;
      7'd27: rom_code = 3'd5;
      7'd29: rom_code = 3'd1;
      7'd30: rom_code = 3'd5;
      7'd31: rom_code = 3'd6;
      7'd32: rom_code = 3'd1;
      7'd33: rom_code = 3'd1;
      7'd34: rom_code = 3'd1;
      7'd35: rom_code = 3'd7;
      7'd37: rom_code = 3'd6;
      7'd39: rom_code = 3'd2;
      7'd40: rom_code = 3'd2;
      7'd41: rom_code = 3'd6;
      7'd42: rom_code = 3'd7;
      7'd43: rom_code = 3'd5;
      7'd44: rom_code = 3'd5;
      7'd45: rom_code = 3'd1;
      7'd46: rom_code = 3'd6;
      7'd47: rom_code = 3'd1;
      7'd48: rom_code = 3'd6;
      7'd49: rom_code = 3'd2;
      7'd50: rom_code = 3'd1;
      7'd51: rom_code = 3'd1;
      7'd52: rom_code = 3'd6;
      7'd53: rom_code = 3'd7;
      7'd54: rom_code = 3'd1;
      7'd55: rom_code = 3'd2;
      7'd57: rom_code = 3'd3;
      7'd58: rom_code = 3'd2;
      7'd59: rom_code = 3'd7;
      7'd61: rom_code = 3'd7;
      7'd62: rom_code = 3'd7;
      7'd63: rom_code = 3'd1;
      7'd64: rom_code = 3'd6;
      7'd65: rom_code = 3'd6;
      7'd66: rom_code = 3'd2;
      7'd67: rom_code = 3'd7;
      7'd68: rom_code = 3'd1;
      7'd69: rom_code = 3'd6;
      7'd71: rom_code = 3'd7;
      7'd72: rom_code = 3'd7;
      7'd73: rom_code = 3'd2;
      7'd75: rom_code = 3'd3;
      7'd76: rom_code = 3'd7;
      7'd77: rom_code = 3'd5;
      7'd78: rom_code = 3'd1;
      7'd79: rom_code = 3'd7;
      7'd80: rom_code = 3'd5;
      7'd81: rom_code = 3'd5;
      7'd82: rom_code = 3'd7;
      7'd83: rom_code = 3'd5;
      7'd84: rom_code = 3'd6;
      7'd85: rom_code = 3'd5;
      7'd86: rom_code = 3'd5;
      7'd87: rom_code = 3'd6;
      7'd88: rom_code = 3'd5;
      7'd89: rom_code = 3'd2;
      7'd90: rom_code = 3'd2;
      7'd91: rom_code = 3'd2;
      7'd92: rom_code = 3'd2;
      7'd93: rom_code = 3'd7;
      7'd94: rom_code = 3'd5;
      7'd95: rom_code = 3'd6;
      default: rom_code = 3'd0;
    endcase
  end
  neat_pot3_nrn u_nrn (
    .mac_clk(mac_clk), .reset(reset), .rom_en(rom_en), .mac_en(mac_en),
    .rom_code(rom_code), .d_sign(d_sign), .d_mag(d_mag), .acc(acc)
  );
endmodule

module neat_trunk_l1 (
  input  wire              mac_clk,
  input  wire              reset,
  input  wire              rom_en,
  input  wire              mac_en,
  input  wire [6:0]        rom_addr,
  input  wire              d_sign,
  input  wire [7:0]        d_mag,
  output wire [96*16-1:0]  acc_flat
);
  neat_l1_nrn_0 u_n0 (.mac_clk(mac_clk), .reset(reset), .rom_en(rom_en), .mac_en(mac_en), .rom_addr(rom_addr), .d_sign(d_sign), .d_mag(d_mag), .acc(acc_flat[15:0]));
  neat_l1_nrn_1 u_n1 (.mac_clk(mac_clk), .reset(reset), .rom_en(rom_en), .mac_en(mac_en), .rom_addr(rom_addr), .d_sign(d_sign), .d_mag(d_mag), .acc(acc_flat[31:16]));
  neat_l1_nrn_2 u_n2 (.mac_clk(mac_clk), .reset(reset), .rom_en(rom_en), .mac_en(mac_en), .rom_addr(rom_addr), .d_sign(d_sign), .d_mag(d_mag), .acc(acc_flat[47:32]));
  neat_l1_nrn_3 u_n3 (.mac_clk(mac_clk), .reset(reset), .rom_en(rom_en), .mac_en(mac_en), .rom_addr(rom_addr), .d_sign(d_sign), .d_mag(d_mag), .acc(acc_flat[63:48]));
  neat_l1_nrn_4 u_n4 (.mac_clk(mac_clk), .reset(reset), .rom_en(rom_en), .mac_en(mac_en), .rom_addr(rom_addr), .d_sign(d_sign), .d_mag(d_mag), .acc(acc_flat[79:64]));
  neat_l1_nrn_5 u_n5 (.mac_clk(mac_clk), .reset(reset), .rom_en(rom_en), .mac_en(mac_en), .rom_addr(rom_addr), .d_sign(d_sign), .d_mag(d_mag), .acc(acc_flat[95:80]));
  neat_l1_nrn_6 u_n6 (.mac_clk(mac_clk), .reset(reset), .rom_en(rom_en), .mac_en(mac_en), .rom_addr(rom_addr), .d_sign(d_sign), .d_mag(d_mag), .acc(acc_flat[111:96]));
  neat_l1_nrn_7 u_n7 (.mac_clk(mac_clk), .reset(reset), .rom_en(rom_en), .mac_en(mac_en), .rom_addr(rom_addr), .d_sign(d_sign), .d_mag(d_mag), .acc(acc_flat[127:112]));
  neat_l1_nrn_8 u_n8 (.mac_clk(mac_clk), .reset(reset), .rom_en(rom_en), .mac_en(mac_en), .rom_addr(rom_addr), .d_sign(d_sign), .d_mag(d_mag), .acc(acc_flat[143:128]));
  neat_l1_nrn_9 u_n9 (.mac_clk(mac_clk), .reset(reset), .rom_en(rom_en), .mac_en(mac_en), .rom_addr(rom_addr), .d_sign(d_sign), .d_mag(d_mag), .acc(acc_flat[159:144]));
  neat_l1_nrn_10 u_n10 (.mac_clk(mac_clk), .reset(reset), .rom_en(rom_en), .mac_en(mac_en), .rom_addr(rom_addr), .d_sign(d_sign), .d_mag(d_mag), .acc(acc_flat[175:160]));
  neat_l1_nrn_11 u_n11 (.mac_clk(mac_clk), .reset(reset), .rom_en(rom_en), .mac_en(mac_en), .rom_addr(rom_addr), .d_sign(d_sign), .d_mag(d_mag), .acc(acc_flat[191:176]));
  neat_l1_nrn_12 u_n12 (.mac_clk(mac_clk), .reset(reset), .rom_en(rom_en), .mac_en(mac_en), .rom_addr(rom_addr), .d_sign(d_sign), .d_mag(d_mag), .acc(acc_flat[207:192]));
  neat_l1_nrn_13 u_n13 (.mac_clk(mac_clk), .reset(reset), .rom_en(rom_en), .mac_en(mac_en), .rom_addr(rom_addr), .d_sign(d_sign), .d_mag(d_mag), .acc(acc_flat[223:208]));
  neat_l1_nrn_14 u_n14 (.mac_clk(mac_clk), .reset(reset), .rom_en(rom_en), .mac_en(mac_en), .rom_addr(rom_addr), .d_sign(d_sign), .d_mag(d_mag), .acc(acc_flat[239:224]));
  neat_l1_nrn_15 u_n15 (.mac_clk(mac_clk), .reset(reset), .rom_en(rom_en), .mac_en(mac_en), .rom_addr(rom_addr), .d_sign(d_sign), .d_mag(d_mag), .acc(acc_flat[255:240]));
  neat_l1_nrn_16 u_n16 (.mac_clk(mac_clk), .reset(reset), .rom_en(rom_en), .mac_en(mac_en), .rom_addr(rom_addr), .d_sign(d_sign), .d_mag(d_mag), .acc(acc_flat[271:256]));
  neat_l1_nrn_17 u_n17 (.mac_clk(mac_clk), .reset(reset), .rom_en(rom_en), .mac_en(mac_en), .rom_addr(rom_addr), .d_sign(d_sign), .d_mag(d_mag), .acc(acc_flat[287:272]));
  neat_l1_nrn_18 u_n18 (.mac_clk(mac_clk), .reset(reset), .rom_en(rom_en), .mac_en(mac_en), .rom_addr(rom_addr), .d_sign(d_sign), .d_mag(d_mag), .acc(acc_flat[303:288]));
  neat_l1_nrn_19 u_n19 (.mac_clk(mac_clk), .reset(reset), .rom_en(rom_en), .mac_en(mac_en), .rom_addr(rom_addr), .d_sign(d_sign), .d_mag(d_mag), .acc(acc_flat[319:304]));
  neat_l1_nrn_20 u_n20 (.mac_clk(mac_clk), .reset(reset), .rom_en(rom_en), .mac_en(mac_en), .rom_addr(rom_addr), .d_sign(d_sign), .d_mag(d_mag), .acc(acc_flat[335:320]));
  neat_l1_nrn_21 u_n21 (.mac_clk(mac_clk), .reset(reset), .rom_en(rom_en), .mac_en(mac_en), .rom_addr(rom_addr), .d_sign(d_sign), .d_mag(d_mag), .acc(acc_flat[351:336]));
  neat_l1_nrn_22 u_n22 (.mac_clk(mac_clk), .reset(reset), .rom_en(rom_en), .mac_en(mac_en), .rom_addr(rom_addr), .d_sign(d_sign), .d_mag(d_mag), .acc(acc_flat[367:352]));
  neat_l1_nrn_23 u_n23 (.mac_clk(mac_clk), .reset(reset), .rom_en(rom_en), .mac_en(mac_en), .rom_addr(rom_addr), .d_sign(d_sign), .d_mag(d_mag), .acc(acc_flat[383:368]));
  neat_l1_nrn_24 u_n24 (.mac_clk(mac_clk), .reset(reset), .rom_en(rom_en), .mac_en(mac_en), .rom_addr(rom_addr), .d_sign(d_sign), .d_mag(d_mag), .acc(acc_flat[399:384]));
  neat_l1_nrn_25 u_n25 (.mac_clk(mac_clk), .reset(reset), .rom_en(rom_en), .mac_en(mac_en), .rom_addr(rom_addr), .d_sign(d_sign), .d_mag(d_mag), .acc(acc_flat[415:400]));
  neat_l1_nrn_26 u_n26 (.mac_clk(mac_clk), .reset(reset), .rom_en(rom_en), .mac_en(mac_en), .rom_addr(rom_addr), .d_sign(d_sign), .d_mag(d_mag), .acc(acc_flat[431:416]));
  neat_l1_nrn_27 u_n27 (.mac_clk(mac_clk), .reset(reset), .rom_en(rom_en), .mac_en(mac_en), .rom_addr(rom_addr), .d_sign(d_sign), .d_mag(d_mag), .acc(acc_flat[447:432]));
  neat_l1_nrn_28 u_n28 (.mac_clk(mac_clk), .reset(reset), .rom_en(rom_en), .mac_en(mac_en), .rom_addr(rom_addr), .d_sign(d_sign), .d_mag(d_mag), .acc(acc_flat[463:448]));
  neat_l1_nrn_29 u_n29 (.mac_clk(mac_clk), .reset(reset), .rom_en(rom_en), .mac_en(mac_en), .rom_addr(rom_addr), .d_sign(d_sign), .d_mag(d_mag), .acc(acc_flat[479:464]));
  neat_l1_nrn_30 u_n30 (.mac_clk(mac_clk), .reset(reset), .rom_en(rom_en), .mac_en(mac_en), .rom_addr(rom_addr), .d_sign(d_sign), .d_mag(d_mag), .acc(acc_flat[495:480]));
  neat_l1_nrn_31 u_n31 (.mac_clk(mac_clk), .reset(reset), .rom_en(rom_en), .mac_en(mac_en), .rom_addr(rom_addr), .d_sign(d_sign), .d_mag(d_mag), .acc(acc_flat[511:496]));
  neat_l1_nrn_32 u_n32 (.mac_clk(mac_clk), .reset(reset), .rom_en(rom_en), .mac_en(mac_en), .rom_addr(rom_addr), .d_sign(d_sign), .d_mag(d_mag), .acc(acc_flat[527:512]));
  neat_l1_nrn_33 u_n33 (.mac_clk(mac_clk), .reset(reset), .rom_en(rom_en), .mac_en(mac_en), .rom_addr(rom_addr), .d_sign(d_sign), .d_mag(d_mag), .acc(acc_flat[543:528]));
  neat_l1_nrn_34 u_n34 (.mac_clk(mac_clk), .reset(reset), .rom_en(rom_en), .mac_en(mac_en), .rom_addr(rom_addr), .d_sign(d_sign), .d_mag(d_mag), .acc(acc_flat[559:544]));
  neat_l1_nrn_35 u_n35 (.mac_clk(mac_clk), .reset(reset), .rom_en(rom_en), .mac_en(mac_en), .rom_addr(rom_addr), .d_sign(d_sign), .d_mag(d_mag), .acc(acc_flat[575:560]));
  neat_l1_nrn_36 u_n36 (.mac_clk(mac_clk), .reset(reset), .rom_en(rom_en), .mac_en(mac_en), .rom_addr(rom_addr), .d_sign(d_sign), .d_mag(d_mag), .acc(acc_flat[591:576]));
  neat_l1_nrn_37 u_n37 (.mac_clk(mac_clk), .reset(reset), .rom_en(rom_en), .mac_en(mac_en), .rom_addr(rom_addr), .d_sign(d_sign), .d_mag(d_mag), .acc(acc_flat[607:592]));
  neat_l1_nrn_38 u_n38 (.mac_clk(mac_clk), .reset(reset), .rom_en(rom_en), .mac_en(mac_en), .rom_addr(rom_addr), .d_sign(d_sign), .d_mag(d_mag), .acc(acc_flat[623:608]));
  neat_l1_nrn_39 u_n39 (.mac_clk(mac_clk), .reset(reset), .rom_en(rom_en), .mac_en(mac_en), .rom_addr(rom_addr), .d_sign(d_sign), .d_mag(d_mag), .acc(acc_flat[639:624]));
  neat_l1_nrn_40 u_n40 (.mac_clk(mac_clk), .reset(reset), .rom_en(rom_en), .mac_en(mac_en), .rom_addr(rom_addr), .d_sign(d_sign), .d_mag(d_mag), .acc(acc_flat[655:640]));
  neat_l1_nrn_41 u_n41 (.mac_clk(mac_clk), .reset(reset), .rom_en(rom_en), .mac_en(mac_en), .rom_addr(rom_addr), .d_sign(d_sign), .d_mag(d_mag), .acc(acc_flat[671:656]));
  neat_l1_nrn_42 u_n42 (.mac_clk(mac_clk), .reset(reset), .rom_en(rom_en), .mac_en(mac_en), .rom_addr(rom_addr), .d_sign(d_sign), .d_mag(d_mag), .acc(acc_flat[687:672]));
  neat_l1_nrn_43 u_n43 (.mac_clk(mac_clk), .reset(reset), .rom_en(rom_en), .mac_en(mac_en), .rom_addr(rom_addr), .d_sign(d_sign), .d_mag(d_mag), .acc(acc_flat[703:688]));
  neat_l1_nrn_44 u_n44 (.mac_clk(mac_clk), .reset(reset), .rom_en(rom_en), .mac_en(mac_en), .rom_addr(rom_addr), .d_sign(d_sign), .d_mag(d_mag), .acc(acc_flat[719:704]));
  neat_l1_nrn_45 u_n45 (.mac_clk(mac_clk), .reset(reset), .rom_en(rom_en), .mac_en(mac_en), .rom_addr(rom_addr), .d_sign(d_sign), .d_mag(d_mag), .acc(acc_flat[735:720]));
  neat_l1_nrn_46 u_n46 (.mac_clk(mac_clk), .reset(reset), .rom_en(rom_en), .mac_en(mac_en), .rom_addr(rom_addr), .d_sign(d_sign), .d_mag(d_mag), .acc(acc_flat[751:736]));
  neat_l1_nrn_47 u_n47 (.mac_clk(mac_clk), .reset(reset), .rom_en(rom_en), .mac_en(mac_en), .rom_addr(rom_addr), .d_sign(d_sign), .d_mag(d_mag), .acc(acc_flat[767:752]));
  neat_l1_nrn_48 u_n48 (.mac_clk(mac_clk), .reset(reset), .rom_en(rom_en), .mac_en(mac_en), .rom_addr(rom_addr), .d_sign(d_sign), .d_mag(d_mag), .acc(acc_flat[783:768]));
  neat_l1_nrn_49 u_n49 (.mac_clk(mac_clk), .reset(reset), .rom_en(rom_en), .mac_en(mac_en), .rom_addr(rom_addr), .d_sign(d_sign), .d_mag(d_mag), .acc(acc_flat[799:784]));
  neat_l1_nrn_50 u_n50 (.mac_clk(mac_clk), .reset(reset), .rom_en(rom_en), .mac_en(mac_en), .rom_addr(rom_addr), .d_sign(d_sign), .d_mag(d_mag), .acc(acc_flat[815:800]));
  neat_l1_nrn_51 u_n51 (.mac_clk(mac_clk), .reset(reset), .rom_en(rom_en), .mac_en(mac_en), .rom_addr(rom_addr), .d_sign(d_sign), .d_mag(d_mag), .acc(acc_flat[831:816]));
  neat_l1_nrn_52 u_n52 (.mac_clk(mac_clk), .reset(reset), .rom_en(rom_en), .mac_en(mac_en), .rom_addr(rom_addr), .d_sign(d_sign), .d_mag(d_mag), .acc(acc_flat[847:832]));
  neat_l1_nrn_53 u_n53 (.mac_clk(mac_clk), .reset(reset), .rom_en(rom_en), .mac_en(mac_en), .rom_addr(rom_addr), .d_sign(d_sign), .d_mag(d_mag), .acc(acc_flat[863:848]));
  neat_l1_nrn_54 u_n54 (.mac_clk(mac_clk), .reset(reset), .rom_en(rom_en), .mac_en(mac_en), .rom_addr(rom_addr), .d_sign(d_sign), .d_mag(d_mag), .acc(acc_flat[879:864]));
  neat_l1_nrn_55 u_n55 (.mac_clk(mac_clk), .reset(reset), .rom_en(rom_en), .mac_en(mac_en), .rom_addr(rom_addr), .d_sign(d_sign), .d_mag(d_mag), .acc(acc_flat[895:880]));
  neat_l1_nrn_56 u_n56 (.mac_clk(mac_clk), .reset(reset), .rom_en(rom_en), .mac_en(mac_en), .rom_addr(rom_addr), .d_sign(d_sign), .d_mag(d_mag), .acc(acc_flat[911:896]));
  neat_l1_nrn_57 u_n57 (.mac_clk(mac_clk), .reset(reset), .rom_en(rom_en), .mac_en(mac_en), .rom_addr(rom_addr), .d_sign(d_sign), .d_mag(d_mag), .acc(acc_flat[927:912]));
  neat_l1_nrn_58 u_n58 (.mac_clk(mac_clk), .reset(reset), .rom_en(rom_en), .mac_en(mac_en), .rom_addr(rom_addr), .d_sign(d_sign), .d_mag(d_mag), .acc(acc_flat[943:928]));
  neat_l1_nrn_59 u_n59 (.mac_clk(mac_clk), .reset(reset), .rom_en(rom_en), .mac_en(mac_en), .rom_addr(rom_addr), .d_sign(d_sign), .d_mag(d_mag), .acc(acc_flat[959:944]));
  neat_l1_nrn_60 u_n60 (.mac_clk(mac_clk), .reset(reset), .rom_en(rom_en), .mac_en(mac_en), .rom_addr(rom_addr), .d_sign(d_sign), .d_mag(d_mag), .acc(acc_flat[975:960]));
  neat_l1_nrn_61 u_n61 (.mac_clk(mac_clk), .reset(reset), .rom_en(rom_en), .mac_en(mac_en), .rom_addr(rom_addr), .d_sign(d_sign), .d_mag(d_mag), .acc(acc_flat[991:976]));
  neat_l1_nrn_62 u_n62 (.mac_clk(mac_clk), .reset(reset), .rom_en(rom_en), .mac_en(mac_en), .rom_addr(rom_addr), .d_sign(d_sign), .d_mag(d_mag), .acc(acc_flat[1007:992]));
  neat_l1_nrn_63 u_n63 (.mac_clk(mac_clk), .reset(reset), .rom_en(rom_en), .mac_en(mac_en), .rom_addr(rom_addr), .d_sign(d_sign), .d_mag(d_mag), .acc(acc_flat[1023:1008]));
  neat_l1_nrn_64 u_n64 (.mac_clk(mac_clk), .reset(reset), .rom_en(rom_en), .mac_en(mac_en), .rom_addr(rom_addr), .d_sign(d_sign), .d_mag(d_mag), .acc(acc_flat[1039:1024]));
  neat_l1_nrn_65 u_n65 (.mac_clk(mac_clk), .reset(reset), .rom_en(rom_en), .mac_en(mac_en), .rom_addr(rom_addr), .d_sign(d_sign), .d_mag(d_mag), .acc(acc_flat[1055:1040]));
  neat_l1_nrn_66 u_n66 (.mac_clk(mac_clk), .reset(reset), .rom_en(rom_en), .mac_en(mac_en), .rom_addr(rom_addr), .d_sign(d_sign), .d_mag(d_mag), .acc(acc_flat[1071:1056]));
  neat_l1_nrn_67 u_n67 (.mac_clk(mac_clk), .reset(reset), .rom_en(rom_en), .mac_en(mac_en), .rom_addr(rom_addr), .d_sign(d_sign), .d_mag(d_mag), .acc(acc_flat[1087:1072]));
  neat_l1_nrn_68 u_n68 (.mac_clk(mac_clk), .reset(reset), .rom_en(rom_en), .mac_en(mac_en), .rom_addr(rom_addr), .d_sign(d_sign), .d_mag(d_mag), .acc(acc_flat[1103:1088]));
  neat_l1_nrn_69 u_n69 (.mac_clk(mac_clk), .reset(reset), .rom_en(rom_en), .mac_en(mac_en), .rom_addr(rom_addr), .d_sign(d_sign), .d_mag(d_mag), .acc(acc_flat[1119:1104]));
  neat_l1_nrn_70 u_n70 (.mac_clk(mac_clk), .reset(reset), .rom_en(rom_en), .mac_en(mac_en), .rom_addr(rom_addr), .d_sign(d_sign), .d_mag(d_mag), .acc(acc_flat[1135:1120]));
  neat_l1_nrn_71 u_n71 (.mac_clk(mac_clk), .reset(reset), .rom_en(rom_en), .mac_en(mac_en), .rom_addr(rom_addr), .d_sign(d_sign), .d_mag(d_mag), .acc(acc_flat[1151:1136]));
  neat_l1_nrn_72 u_n72 (.mac_clk(mac_clk), .reset(reset), .rom_en(rom_en), .mac_en(mac_en), .rom_addr(rom_addr), .d_sign(d_sign), .d_mag(d_mag), .acc(acc_flat[1167:1152]));
  neat_l1_nrn_73 u_n73 (.mac_clk(mac_clk), .reset(reset), .rom_en(rom_en), .mac_en(mac_en), .rom_addr(rom_addr), .d_sign(d_sign), .d_mag(d_mag), .acc(acc_flat[1183:1168]));
  neat_l1_nrn_74 u_n74 (.mac_clk(mac_clk), .reset(reset), .rom_en(rom_en), .mac_en(mac_en), .rom_addr(rom_addr), .d_sign(d_sign), .d_mag(d_mag), .acc(acc_flat[1199:1184]));
  neat_l1_nrn_75 u_n75 (.mac_clk(mac_clk), .reset(reset), .rom_en(rom_en), .mac_en(mac_en), .rom_addr(rom_addr), .d_sign(d_sign), .d_mag(d_mag), .acc(acc_flat[1215:1200]));
  neat_l1_nrn_76 u_n76 (.mac_clk(mac_clk), .reset(reset), .rom_en(rom_en), .mac_en(mac_en), .rom_addr(rom_addr), .d_sign(d_sign), .d_mag(d_mag), .acc(acc_flat[1231:1216]));
  neat_l1_nrn_77 u_n77 (.mac_clk(mac_clk), .reset(reset), .rom_en(rom_en), .mac_en(mac_en), .rom_addr(rom_addr), .d_sign(d_sign), .d_mag(d_mag), .acc(acc_flat[1247:1232]));
  neat_l1_nrn_78 u_n78 (.mac_clk(mac_clk), .reset(reset), .rom_en(rom_en), .mac_en(mac_en), .rom_addr(rom_addr), .d_sign(d_sign), .d_mag(d_mag), .acc(acc_flat[1263:1248]));
  neat_l1_nrn_79 u_n79 (.mac_clk(mac_clk), .reset(reset), .rom_en(rom_en), .mac_en(mac_en), .rom_addr(rom_addr), .d_sign(d_sign), .d_mag(d_mag), .acc(acc_flat[1279:1264]));
  neat_l1_nrn_80 u_n80 (.mac_clk(mac_clk), .reset(reset), .rom_en(rom_en), .mac_en(mac_en), .rom_addr(rom_addr), .d_sign(d_sign), .d_mag(d_mag), .acc(acc_flat[1295:1280]));
  neat_l1_nrn_81 u_n81 (.mac_clk(mac_clk), .reset(reset), .rom_en(rom_en), .mac_en(mac_en), .rom_addr(rom_addr), .d_sign(d_sign), .d_mag(d_mag), .acc(acc_flat[1311:1296]));
  neat_l1_nrn_82 u_n82 (.mac_clk(mac_clk), .reset(reset), .rom_en(rom_en), .mac_en(mac_en), .rom_addr(rom_addr), .d_sign(d_sign), .d_mag(d_mag), .acc(acc_flat[1327:1312]));
  neat_l1_nrn_83 u_n83 (.mac_clk(mac_clk), .reset(reset), .rom_en(rom_en), .mac_en(mac_en), .rom_addr(rom_addr), .d_sign(d_sign), .d_mag(d_mag), .acc(acc_flat[1343:1328]));
  neat_l1_nrn_84 u_n84 (.mac_clk(mac_clk), .reset(reset), .rom_en(rom_en), .mac_en(mac_en), .rom_addr(rom_addr), .d_sign(d_sign), .d_mag(d_mag), .acc(acc_flat[1359:1344]));
  neat_l1_nrn_85 u_n85 (.mac_clk(mac_clk), .reset(reset), .rom_en(rom_en), .mac_en(mac_en), .rom_addr(rom_addr), .d_sign(d_sign), .d_mag(d_mag), .acc(acc_flat[1375:1360]));
  neat_l1_nrn_86 u_n86 (.mac_clk(mac_clk), .reset(reset), .rom_en(rom_en), .mac_en(mac_en), .rom_addr(rom_addr), .d_sign(d_sign), .d_mag(d_mag), .acc(acc_flat[1391:1376]));
  neat_l1_nrn_87 u_n87 (.mac_clk(mac_clk), .reset(reset), .rom_en(rom_en), .mac_en(mac_en), .rom_addr(rom_addr), .d_sign(d_sign), .d_mag(d_mag), .acc(acc_flat[1407:1392]));
  neat_l1_nrn_88 u_n88 (.mac_clk(mac_clk), .reset(reset), .rom_en(rom_en), .mac_en(mac_en), .rom_addr(rom_addr), .d_sign(d_sign), .d_mag(d_mag), .acc(acc_flat[1423:1408]));
  neat_l1_nrn_89 u_n89 (.mac_clk(mac_clk), .reset(reset), .rom_en(rom_en), .mac_en(mac_en), .rom_addr(rom_addr), .d_sign(d_sign), .d_mag(d_mag), .acc(acc_flat[1439:1424]));
  neat_l1_nrn_90 u_n90 (.mac_clk(mac_clk), .reset(reset), .rom_en(rom_en), .mac_en(mac_en), .rom_addr(rom_addr), .d_sign(d_sign), .d_mag(d_mag), .acc(acc_flat[1455:1440]));
  neat_l1_nrn_91 u_n91 (.mac_clk(mac_clk), .reset(reset), .rom_en(rom_en), .mac_en(mac_en), .rom_addr(rom_addr), .d_sign(d_sign), .d_mag(d_mag), .acc(acc_flat[1471:1456]));
  neat_l1_nrn_92 u_n92 (.mac_clk(mac_clk), .reset(reset), .rom_en(rom_en), .mac_en(mac_en), .rom_addr(rom_addr), .d_sign(d_sign), .d_mag(d_mag), .acc(acc_flat[1487:1472]));
  neat_l1_nrn_93 u_n93 (.mac_clk(mac_clk), .reset(reset), .rom_en(rom_en), .mac_en(mac_en), .rom_addr(rom_addr), .d_sign(d_sign), .d_mag(d_mag), .acc(acc_flat[1503:1488]));
  neat_l1_nrn_94 u_n94 (.mac_clk(mac_clk), .reset(reset), .rom_en(rom_en), .mac_en(mac_en), .rom_addr(rom_addr), .d_sign(d_sign), .d_mag(d_mag), .acc(acc_flat[1519:1504]));
  neat_l1_nrn_95 u_n95 (.mac_clk(mac_clk), .reset(reset), .rom_en(rom_en), .mac_en(mac_en), .rom_addr(rom_addr), .d_sign(d_sign), .d_mag(d_mag), .acc(acc_flat[1535:1520]));
endmodule

module neat_trunk_l2 (
  input  wire              mac_clk,
  input  wire              reset,
  input  wire              rom_en,
  input  wire              mac_en,
  input  wire [6:0]        rom_addr,
  input  wire              d_sign,
  input  wire [7:0]        d_mag,
  output wire [48*16-1:0]  acc_flat
);
  neat_l2_nrn_0 u_n0 (.mac_clk(mac_clk), .reset(reset), .rom_en(rom_en), .mac_en(mac_en), .rom_addr(rom_addr), .d_sign(d_sign), .d_mag(d_mag), .acc(acc_flat[15:0]));
  neat_l2_nrn_1 u_n1 (.mac_clk(mac_clk), .reset(reset), .rom_en(rom_en), .mac_en(mac_en), .rom_addr(rom_addr), .d_sign(d_sign), .d_mag(d_mag), .acc(acc_flat[31:16]));
  neat_l2_nrn_2 u_n2 (.mac_clk(mac_clk), .reset(reset), .rom_en(rom_en), .mac_en(mac_en), .rom_addr(rom_addr), .d_sign(d_sign), .d_mag(d_mag), .acc(acc_flat[47:32]));
  neat_l2_nrn_3 u_n3 (.mac_clk(mac_clk), .reset(reset), .rom_en(rom_en), .mac_en(mac_en), .rom_addr(rom_addr), .d_sign(d_sign), .d_mag(d_mag), .acc(acc_flat[63:48]));
  neat_l2_nrn_4 u_n4 (.mac_clk(mac_clk), .reset(reset), .rom_en(rom_en), .mac_en(mac_en), .rom_addr(rom_addr), .d_sign(d_sign), .d_mag(d_mag), .acc(acc_flat[79:64]));
  neat_l2_nrn_5 u_n5 (.mac_clk(mac_clk), .reset(reset), .rom_en(rom_en), .mac_en(mac_en), .rom_addr(rom_addr), .d_sign(d_sign), .d_mag(d_mag), .acc(acc_flat[95:80]));
  neat_l2_nrn_6 u_n6 (.mac_clk(mac_clk), .reset(reset), .rom_en(rom_en), .mac_en(mac_en), .rom_addr(rom_addr), .d_sign(d_sign), .d_mag(d_mag), .acc(acc_flat[111:96]));
  neat_l2_nrn_7 u_n7 (.mac_clk(mac_clk), .reset(reset), .rom_en(rom_en), .mac_en(mac_en), .rom_addr(rom_addr), .d_sign(d_sign), .d_mag(d_mag), .acc(acc_flat[127:112]));
  neat_l2_nrn_8 u_n8 (.mac_clk(mac_clk), .reset(reset), .rom_en(rom_en), .mac_en(mac_en), .rom_addr(rom_addr), .d_sign(d_sign), .d_mag(d_mag), .acc(acc_flat[143:128]));
  neat_l2_nrn_9 u_n9 (.mac_clk(mac_clk), .reset(reset), .rom_en(rom_en), .mac_en(mac_en), .rom_addr(rom_addr), .d_sign(d_sign), .d_mag(d_mag), .acc(acc_flat[159:144]));
  neat_l2_nrn_10 u_n10 (.mac_clk(mac_clk), .reset(reset), .rom_en(rom_en), .mac_en(mac_en), .rom_addr(rom_addr), .d_sign(d_sign), .d_mag(d_mag), .acc(acc_flat[175:160]));
  neat_l2_nrn_11 u_n11 (.mac_clk(mac_clk), .reset(reset), .rom_en(rom_en), .mac_en(mac_en), .rom_addr(rom_addr), .d_sign(d_sign), .d_mag(d_mag), .acc(acc_flat[191:176]));
  neat_l2_nrn_12 u_n12 (.mac_clk(mac_clk), .reset(reset), .rom_en(rom_en), .mac_en(mac_en), .rom_addr(rom_addr), .d_sign(d_sign), .d_mag(d_mag), .acc(acc_flat[207:192]));
  neat_l2_nrn_13 u_n13 (.mac_clk(mac_clk), .reset(reset), .rom_en(rom_en), .mac_en(mac_en), .rom_addr(rom_addr), .d_sign(d_sign), .d_mag(d_mag), .acc(acc_flat[223:208]));
  neat_l2_nrn_14 u_n14 (.mac_clk(mac_clk), .reset(reset), .rom_en(rom_en), .mac_en(mac_en), .rom_addr(rom_addr), .d_sign(d_sign), .d_mag(d_mag), .acc(acc_flat[239:224]));
  neat_l2_nrn_15 u_n15 (.mac_clk(mac_clk), .reset(reset), .rom_en(rom_en), .mac_en(mac_en), .rom_addr(rom_addr), .d_sign(d_sign), .d_mag(d_mag), .acc(acc_flat[255:240]));
  neat_l2_nrn_16 u_n16 (.mac_clk(mac_clk), .reset(reset), .rom_en(rom_en), .mac_en(mac_en), .rom_addr(rom_addr), .d_sign(d_sign), .d_mag(d_mag), .acc(acc_flat[271:256]));
  neat_l2_nrn_17 u_n17 (.mac_clk(mac_clk), .reset(reset), .rom_en(rom_en), .mac_en(mac_en), .rom_addr(rom_addr), .d_sign(d_sign), .d_mag(d_mag), .acc(acc_flat[287:272]));
  neat_l2_nrn_18 u_n18 (.mac_clk(mac_clk), .reset(reset), .rom_en(rom_en), .mac_en(mac_en), .rom_addr(rom_addr), .d_sign(d_sign), .d_mag(d_mag), .acc(acc_flat[303:288]));
  neat_l2_nrn_19 u_n19 (.mac_clk(mac_clk), .reset(reset), .rom_en(rom_en), .mac_en(mac_en), .rom_addr(rom_addr), .d_sign(d_sign), .d_mag(d_mag), .acc(acc_flat[319:304]));
  neat_l2_nrn_20 u_n20 (.mac_clk(mac_clk), .reset(reset), .rom_en(rom_en), .mac_en(mac_en), .rom_addr(rom_addr), .d_sign(d_sign), .d_mag(d_mag), .acc(acc_flat[335:320]));
  neat_l2_nrn_21 u_n21 (.mac_clk(mac_clk), .reset(reset), .rom_en(rom_en), .mac_en(mac_en), .rom_addr(rom_addr), .d_sign(d_sign), .d_mag(d_mag), .acc(acc_flat[351:336]));
  neat_l2_nrn_22 u_n22 (.mac_clk(mac_clk), .reset(reset), .rom_en(rom_en), .mac_en(mac_en), .rom_addr(rom_addr), .d_sign(d_sign), .d_mag(d_mag), .acc(acc_flat[367:352]));
  neat_l2_nrn_23 u_n23 (.mac_clk(mac_clk), .reset(reset), .rom_en(rom_en), .mac_en(mac_en), .rom_addr(rom_addr), .d_sign(d_sign), .d_mag(d_mag), .acc(acc_flat[383:368]));
  neat_l2_nrn_24 u_n24 (.mac_clk(mac_clk), .reset(reset), .rom_en(rom_en), .mac_en(mac_en), .rom_addr(rom_addr), .d_sign(d_sign), .d_mag(d_mag), .acc(acc_flat[399:384]));
  neat_l2_nrn_25 u_n25 (.mac_clk(mac_clk), .reset(reset), .rom_en(rom_en), .mac_en(mac_en), .rom_addr(rom_addr), .d_sign(d_sign), .d_mag(d_mag), .acc(acc_flat[415:400]));
  neat_l2_nrn_26 u_n26 (.mac_clk(mac_clk), .reset(reset), .rom_en(rom_en), .mac_en(mac_en), .rom_addr(rom_addr), .d_sign(d_sign), .d_mag(d_mag), .acc(acc_flat[431:416]));
  neat_l2_nrn_27 u_n27 (.mac_clk(mac_clk), .reset(reset), .rom_en(rom_en), .mac_en(mac_en), .rom_addr(rom_addr), .d_sign(d_sign), .d_mag(d_mag), .acc(acc_flat[447:432]));
  neat_l2_nrn_28 u_n28 (.mac_clk(mac_clk), .reset(reset), .rom_en(rom_en), .mac_en(mac_en), .rom_addr(rom_addr), .d_sign(d_sign), .d_mag(d_mag), .acc(acc_flat[463:448]));
  neat_l2_nrn_29 u_n29 (.mac_clk(mac_clk), .reset(reset), .rom_en(rom_en), .mac_en(mac_en), .rom_addr(rom_addr), .d_sign(d_sign), .d_mag(d_mag), .acc(acc_flat[479:464]));
  neat_l2_nrn_30 u_n30 (.mac_clk(mac_clk), .reset(reset), .rom_en(rom_en), .mac_en(mac_en), .rom_addr(rom_addr), .d_sign(d_sign), .d_mag(d_mag), .acc(acc_flat[495:480]));
  neat_l2_nrn_31 u_n31 (.mac_clk(mac_clk), .reset(reset), .rom_en(rom_en), .mac_en(mac_en), .rom_addr(rom_addr), .d_sign(d_sign), .d_mag(d_mag), .acc(acc_flat[511:496]));
  neat_l2_nrn_32 u_n32 (.mac_clk(mac_clk), .reset(reset), .rom_en(rom_en), .mac_en(mac_en), .rom_addr(rom_addr), .d_sign(d_sign), .d_mag(d_mag), .acc(acc_flat[527:512]));
  neat_l2_nrn_33 u_n33 (.mac_clk(mac_clk), .reset(reset), .rom_en(rom_en), .mac_en(mac_en), .rom_addr(rom_addr), .d_sign(d_sign), .d_mag(d_mag), .acc(acc_flat[543:528]));
  neat_l2_nrn_34 u_n34 (.mac_clk(mac_clk), .reset(reset), .rom_en(rom_en), .mac_en(mac_en), .rom_addr(rom_addr), .d_sign(d_sign), .d_mag(d_mag), .acc(acc_flat[559:544]));
  neat_l2_nrn_35 u_n35 (.mac_clk(mac_clk), .reset(reset), .rom_en(rom_en), .mac_en(mac_en), .rom_addr(rom_addr), .d_sign(d_sign), .d_mag(d_mag), .acc(acc_flat[575:560]));
  neat_l2_nrn_36 u_n36 (.mac_clk(mac_clk), .reset(reset), .rom_en(rom_en), .mac_en(mac_en), .rom_addr(rom_addr), .d_sign(d_sign), .d_mag(d_mag), .acc(acc_flat[591:576]));
  neat_l2_nrn_37 u_n37 (.mac_clk(mac_clk), .reset(reset), .rom_en(rom_en), .mac_en(mac_en), .rom_addr(rom_addr), .d_sign(d_sign), .d_mag(d_mag), .acc(acc_flat[607:592]));
  neat_l2_nrn_38 u_n38 (.mac_clk(mac_clk), .reset(reset), .rom_en(rom_en), .mac_en(mac_en), .rom_addr(rom_addr), .d_sign(d_sign), .d_mag(d_mag), .acc(acc_flat[623:608]));
  neat_l2_nrn_39 u_n39 (.mac_clk(mac_clk), .reset(reset), .rom_en(rom_en), .mac_en(mac_en), .rom_addr(rom_addr), .d_sign(d_sign), .d_mag(d_mag), .acc(acc_flat[639:624]));
  neat_l2_nrn_40 u_n40 (.mac_clk(mac_clk), .reset(reset), .rom_en(rom_en), .mac_en(mac_en), .rom_addr(rom_addr), .d_sign(d_sign), .d_mag(d_mag), .acc(acc_flat[655:640]));
  neat_l2_nrn_41 u_n41 (.mac_clk(mac_clk), .reset(reset), .rom_en(rom_en), .mac_en(mac_en), .rom_addr(rom_addr), .d_sign(d_sign), .d_mag(d_mag), .acc(acc_flat[671:656]));
  neat_l2_nrn_42 u_n42 (.mac_clk(mac_clk), .reset(reset), .rom_en(rom_en), .mac_en(mac_en), .rom_addr(rom_addr), .d_sign(d_sign), .d_mag(d_mag), .acc(acc_flat[687:672]));
  neat_l2_nrn_43 u_n43 (.mac_clk(mac_clk), .reset(reset), .rom_en(rom_en), .mac_en(mac_en), .rom_addr(rom_addr), .d_sign(d_sign), .d_mag(d_mag), .acc(acc_flat[703:688]));
  neat_l2_nrn_44 u_n44 (.mac_clk(mac_clk), .reset(reset), .rom_en(rom_en), .mac_en(mac_en), .rom_addr(rom_addr), .d_sign(d_sign), .d_mag(d_mag), .acc(acc_flat[719:704]));
  neat_l2_nrn_45 u_n45 (.mac_clk(mac_clk), .reset(reset), .rom_en(rom_en), .mac_en(mac_en), .rom_addr(rom_addr), .d_sign(d_sign), .d_mag(d_mag), .acc(acc_flat[735:720]));
  neat_l2_nrn_46 u_n46 (.mac_clk(mac_clk), .reset(reset), .rom_en(rom_en), .mac_en(mac_en), .rom_addr(rom_addr), .d_sign(d_sign), .d_mag(d_mag), .acc(acc_flat[751:736]));
  neat_l2_nrn_47 u_n47 (.mac_clk(mac_clk), .reset(reset), .rom_en(rom_en), .mac_en(mac_en), .rom_addr(rom_addr), .d_sign(d_sign), .d_mag(d_mag), .acc(acc_flat[767:752]));
endmodule
