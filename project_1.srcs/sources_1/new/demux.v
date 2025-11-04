`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 11/04/2025 10:13:55 AM
// Design Name: 
// Module Name: demux
// Project Name: 
// Target Devices: 
// Tool Versions: 
// Description: 
// 
// Dependencies: 
// 
// Revision:
// Revision 0.01 - File Created
// Additional Comments:
// 
//////////////////////////////////////////////////////////////////////////////////


module demux (
    input      [31:0] in,     // single 32-bit input
    input      [ 4:0] sel,    // 5-bit select line (0–31)
    output reg [31:0] out0,
    output reg [31:0] out1,
    output reg [31:0] out2,
    output reg [31:0] out3,
    output reg [31:0] out4,
    output reg [31:0] out5,
    output reg [31:0] out6,
    output reg [31:0] out7,
    output reg [31:0] out8,
    output reg [31:0] out9,
    output reg [31:0] out10,
    output reg [31:0] out11,
    output reg [31:0] out12,
    output reg [31:0] out13,
    output reg [31:0] out14,
    output reg [31:0] out15,
    output reg [31:0] out16,
    output reg [31:0] out17,
    output reg [31:0] out18,
    output reg [31:0] out19,
    output reg [31:0] out20,
    output reg [31:0] out21,
    output reg [31:0] out22,
    output reg [31:0] out23,
    output reg [31:0] out24,
    output reg [31:0] out25,
    output reg [31:0] out26,
    output reg [31:0] out27,
    output reg [31:0] out28,
    output reg [31:0] out29,
    output reg [31:0] out30,
    output reg [31:0] out31
);
  always @(*) begin


    // Route input to the selected output
    case (sel)
      5'd0: out0 = in;
      5'd1: out1 = in;
      5'd2: out2 = in;
      5'd3: out3 = in;
      5'd4: out4 = in;
      5'd5: out5 = in;
      5'd6: out6 = in;
      5'd7: out7 = in;
      5'd8: out8 = in;
      5'd9: out9 = in;
      5'd10: out10 = in;
      5'd11: out11 = in;
      5'd12: out12 = in;
      5'd13: out13 = in;
      5'd14: out14 = in;
      5'd15: out15 = in;
      5'd16: out16 = in;
      5'd17: out17 = in;
      5'd18: out18 = in;
      5'd19: out19 = in;
      5'd20: out20 = in;
      5'd21: out21 = in;
      5'd22: out22 = in;
      5'd23: out23 = in;
      5'd24: out24 = in;
      5'd25: out25 = in;
      5'd26: out26 = in;
      5'd27: out27 = in;
      5'd28: out28 = in;
      5'd29: out29 = in;
      5'd30: out30 = in;
      5'd31: out31 = in;
      default: ;
    endcase
  end
endmodule

