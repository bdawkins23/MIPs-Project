`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 11/17/2026 01:51:10 PM
// Design Name: 
// Module Name: regfile_sim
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


module regfile_sim();

logic        clk, we3;
logic [4:0]  ra1, ra2, wa3;
logic [31:0] wd3;
logic [31:0] rd1, rd2;

regfile dut(clk, we3, ra1, ra2, wa3, wd3, rd1, rd2);

always #5 clk = ~clk;

task check(input [31:0] got, exp, input string name);
    if (got !== exp)
        $display("FAIL %s: got %h, expected %h", name, got, exp);
    else
        $display("PASS %s: %h", name, got);
endtask

initial begin
    clk = 0; we3 = 0;
    ra1 = 0; ra2 = 0; wa3 = 0; wd3 = 0;
    #20;

    // Write ABCDEF10 to $1
    we3 = 1; wa3 = 5'd1; wd3 = 32'hABCDEF10;
    #10;

    // Write 12345678 to $2
    wa3 = 5'd2; wd3 = 32'h12345678;
    #10;

    // Read both ports at once: $1 on port 1, $2 on port 2
    we3 = 0; ra1 = 5'd1; ra2 = 5'd2;
    #1;
    check(rd1, 32'hABCDEF10, "rd1 reads $1");
    check(rd2, 32'h12345678, "rd2 reads $2");
    #9;

    // Both ports reading the same register
    ra1 = 5'd2; ra2 = 5'd2;
    #1;
    check(rd1, 32'h12345678, "rd1 reads $2");
    check(rd2, 32'h12345678, "rd2 reads $2");
    #9;

    // Try to write $0: must be ignored
    we3 = 1; wa3 = 5'd0; wd3 = 32'hFFFFFFFF;
    #10;
    we3 = 0; ra1 = 5'd0; ra2 = 5'd0;
    #1;
    check(rd1, 32'h0, "$0 on port 1 stays 0");
    check(rd2, 32'h0, "$0 on port 2 stays 0");
    #9;

    // Write with we3 = 0: must be ignored ($1 keeps ABCDEF10)
    we3 = 0; wa3 = 5'd1; wd3 = 32'hDEADBEEF;
    #10;
    ra1 = 5'd1;
    #1;
    check(rd1, 32'hABCDEF10, "write ignored when we3=0");
    #9;

    // Overwrite $1 with we3 = 1
    we3 = 1; wa3 = 5'd1; wd3 = 32'h0000CAFE;
    #10;
    we3 = 0; ra1 = 5'd1;
    #1;
    check(rd1, 32'h0000CAFE, "overwrite $1");
    #9;

    // Highest register
    we3 = 1; wa3 = 5'd31; wd3 = 32'h31313131;
    #10;
    we3 = 0; ra2 = 5'd31;
    #1;
    check(rd2, 32'h31313131, "write/read $31");

    #20;
    $finish;
end

endmodule
