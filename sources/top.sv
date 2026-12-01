`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 11/22/2026 04:14:27 PM
// Design Name: 
// Module Name: top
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


module top(input logic clk, reset,
    output logic [31:0] writedata, dataadr,
    output logic memwrite);
        logic [31:0] pc, instr, readdata;
        // instantiate processor and memories
        mips mips(clk, reset, pc, instr, memwrite, dataadr,
        writedata, readdata);
        imem imem(pc[7:2], instr);
        dmem dmem(clk, memwrite, dataadr, writedata, readdata);
endmodule
