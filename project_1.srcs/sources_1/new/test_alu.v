`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 11/02/2025 07:42:02 PM
// Design Name: 
// Module Name: test_alu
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


module test_alu ();
  // Parameters
  parameter REG_LENGTH = 32;
  parameter NUMBER_OF_REGISTERS = 32;

  // DUT signals
  reg [REG_LENGTH-1:0] instruction;
  reg [REG_LENGTH-1:0] in_reges[0:NUMBER_OF_REGISTERS-1];
  wire [REG_LENGTH-1:0] out_reges[0:NUMBER_OF_REGISTERS-1];

  // Instantiate DUT
  //  master_ALU #(
  //    .REG_LENGTH(REG_LENGTH),
  //    .NUMBER_OF_REGISTERS(NUMBER_OF_REGISTERS)
  //  ) dut (
  //    .instruction(instruction),
  //    .in_reges(in_reges),
  //    .out_reges(out_reges)
  //  );

  // Stimulus
  initial begin
    // Initialize registers
    for (integer i = 0; i < NUMBER_OF_REGISTERS; i = i + 1) begin
      in_reges[i] = i + 1;  // simple values: R0=1, R1=2, R2=3, etc.
    end

    $display("Time | Instruction | Operation | Result");

    instruction = 32'b0000000_00001_00000_000_00000_0110011;
    #20;
    $display("%0t | ADD  | out[0]=%0d", $time, out_reges[0]);

    instruction = 32'b0100000_00011_00010_000_00001_0110011;
    #20;
    $display("%0t | SUB  | out[1]=%0d", $time, out_reges[1]);

    instruction = 32'b0000000_00101_00100_100_00010_0110011;
    #20;
    $display("%0t | XOR  | out[2]=%0h", $time, out_reges[2]);

    instruction = 32'b0000000_00111_00110_110_00011_0110011;
    #20;
    $display("%0t | OR   | out[3]=%0h", $time, out_reges[3]);

    instruction = 32'b0000000_01001_01000_111_00100_0110011;
    #20;
    $display("%0t | AND  | out[4]=%0h", $time, out_reges[4]);

    instruction = 32'b0000000_01011_01010_001_00101_0110011;
    #20;
    $display("%0t | SLL  | out[5]=%0h", $time, out_reges[5]);

    instruction = 32'b0000000_01101_01100_101_00110_0110011;
    #20;
    $display("%0t | SRL  | out[6]=%0h", $time, out_reges[6]);

    instruction = 32'b0100000_01111_01110_101_00111_0110011;
    #20;
    $display("%0t | SRA  | out[7]=%0h", $time, out_reges[7]);

    instruction = 32'b0000000_10001_10000_010_01000_0110011;
    #20;
    $display("%0t | SLT  | out[8]=%0d", $time, out_reges[8]);

    instruction = 32'b0000000_10011_10010_011_01001_0110011;
    #20;
    $display("%0t | SLTU | out[9]=%0d", $time, out_reges[9]);

    $stop;
  end

endmodule
