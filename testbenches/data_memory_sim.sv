`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 10/30/2026 12:26:07 PM
// Design Name: 
// Module Name: data_memory_sim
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


module data_memory_sim();

logic clk, we;
logic [31:0] a, wd;
logic [31:0] rd;

data_memory dut(clk, we, a, wd, rd);

always #5 clk = ~clk;

initial begin
    clk = 0;
    we = 0;
    a = 32'h0;
    wd = 32'h0;
    #20;

    // Write DEADBEEF to word address 0 (RAM[0])
    we = 1; a = 32'h0; wd = 32'hABCDEF10;
    #10;

    // Write 12345678 to word address 4 (RAM[1])
    a = 32'h4; wd = 32'h12345678;
    #10;

    // Disable write, test word alignment (address 7 maps to RAM[1] via a[31:2])
    we = 0; a = 32'h7; 
    #10;

    // Read back word address 0
    a = 32'h0;
    #10;

    // Read back word address 4
    a = 32'h4;
    #10;

    // Attempt write with we = 0 (should be ignored)
    we = 0; a = 32'h8; wd = 32'hFEDCBA98;
    #10;

    // Read word address 8 (should be uninitialized / 0)
    a = 32'h8;
    #10;

    #20;
    $finish;
end

endmodule
