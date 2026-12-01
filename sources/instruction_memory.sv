`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 11/22/2026 03:52:45 PM
// Design Name: 
// Module Name: instruction_memory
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


module imem(input logic [5:0] a, output logic [31:0] rd);
    logic [31:0] RAM[63:0];
    initial begin
        foreach (RAM[i]) RAM[i] = 32'h00000000; //prevents simulation errors
        $readmemh("memfile.mem", RAM);
    end
    assign rd = RAM[a]; // word aligned when PC is sliced 
    //assign rd = RAM[a[31:2]];  - if we want to accept full PC instruction (would need to change a)
endmodule
