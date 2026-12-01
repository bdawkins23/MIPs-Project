`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 11/22/2026 04:10:57 PM
// Design Name: 
// Module Name: pcplus4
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


module pcplus4 #(parameter N = 32) (
    input  logic [N-1:0] pc,
    output logic [N-1:0] pcNext
);

    logic unusedCout; // Captures the cout bit 

    // Instantiate the existing adder module with positional port mapping
    adder #(.N(N)) addFourInst (
        pc,             // a
        N'(4),          // b (sized to N bits, equivalent to 32'd4 when N = 32)
        1'b0,           // cin
        pcNext,        // s
        unusedCout     // cout
    );

endmodule
