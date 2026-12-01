`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 11/22/2026 04:07:27 PM
// Design Name: 
// Module Name: signnext_sim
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


module signext_sim();

logic [15:0] a;
logic [31:0] y;

signext dut(a, y);

task check(input [15:0] in, input [31:0] exp, input string name);
    begin
        a = in;
        #10;
        if (y !== exp) $display("FAIL %s: got %h, expected %h", name, y, exp);
        else           $display("PASS %s: %h", name, y);
    end
endtask

initial begin
    check(16'h0000, 32'h00000000, "zero");
    check(16'h0005, 32'h00000005, "small positive");
    check(16'h7FFF, 32'h00007FFF, "max positive");
    check(16'h8000, 32'hFFFF8000, "min negative");
    check(16'hFFF7, 32'hFFFFFFF7, "-9 (from addi $7,$3,-9)");
    check(16'hFFFF, 32'hFFFFFFFF, "-1");
    check(16'h0004, 32'h00000004, "lw/sw offset 4");

    #10;
    $finish;
end

endmodule
