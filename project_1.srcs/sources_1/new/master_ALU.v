`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 11/02/2025 07:58:01 PM
// Design Name: 
// Module Name: master_ALU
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


module master_ALU #(
    // the word length of a single input register
    parameter REG_LENGTH = 32,
    // the total number of registers there are 
    NUMBER_OF_REGISTERS = 32
) (
    input [REG_LENGTH-1:0] instruction,
    input [REG_LENGTH-1:0] in_reges[0:NUMBER_OF_REGISTERS-1],
    output reg [REG_LENGTH-1:0] out_reges[0:NUMBER_OF_REGISTERS-1]
);

  // Breaking the instructions in different sections so I can work on them

  wire [6:0] opcode = instruction[6:0];
  wire [4:0] rd = instruction[11:7];
  wire [2:0] funct3 = instruction[14:12];
  wire [4:0] rs1 = instruction[19:15];
  wire [4:0] rs2 = instruction[24:20];
  wire [6:0] funct7 = instruction[31:25];

  wire [REG_LENGTH-1:0] op1 = in_reges[rs1];
  wire [REG_LENGTH-1:0] op2 = in_reges[rs2];

  reg [31:0] result;
  always @(*) begin
    case ({
      funct7, funct3
    })
      {7'b0000000, 3'b000}: result = op1 + op2;                                // ADD
        {7'b0100000, 3'b000}: result = op1 - op2;                                // SUB
        {7'b0000000, 3'b111}: result = op1 & op2;                                // AND
        {7'b0000000, 3'b110}: result = op1 | op2;                                // OR
        {7'b0000000, 3'b100}: result = op1 ^ op2;                                // XOR
        {7'b0000000, 3'b001}: result = op1 << op2[4:0];                          // SLL (Shift Left Logical)
        {7'b0000000, 3'b101}: result = op1 >> op2[4:0];                          // SRL (Shift Right Logical)
        {7'b0100000, 3'b101}: result = $signed(op1) >>> op2[4:0];                // SRA (Shift Right Arithmetic)
        {7'b0000000, 3'b010}: result = ($signed(op1) < $signed(op2)) ? 1 : 0;    // SLT (Set Less Than - signed)
        {7'b0000000, 3'b011}: result = (op1 < op2) ? 1 : 0;                      // SLTU (Set Less Than Unsigned)
        default: result = 32'b0;
    endcase
    out_reges[rd] = result;
  end

endmodule
