`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 11/22/2026 03:51:23 PM
// Design Name: 
// Module Name: alu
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

module alu(input  logic [31:0] a, b,
           input  logic [2:0]  alucontrol,
           output logic [31:0] result,
           output logic        zero);

  logic [31:0] condinvb, sum;

  assign condinvb = alucontrol[2] ? ~b : b;
  assign sum      = a + condinvb + alucontrol[2];

  always_comb begin
    case (alucontrol)
      3'b000:  result = a & b;
      3'b001:  result = a | b;
      3'b010:  result = sum;                  // A + B
      3'b011:  result = 32'b0;                // Not used (defaults to 0)
      3'b100:  result = a & ~b;               // A AND ~B
      3'b101:  result = a | ~b;               // A OR ~B
      3'b110:  result = sum;                  // A - B (via ~b + 1)
      3'b111:  result = {31'b0, sum[31]};     // SLT (sign bit of A - B)
      default: result = 32'b0;
    endcase
  end

  assign zero = (result == 32'b0);
endmodule