`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 11/22/2026 03:59:53 PM
// Design Name: 
// Module Name: flopr_sim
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


module flopr_sim();

logic        clk, reset;
logic [31:0] d, q;

flopr #(32) dut(clk, reset, d, q);

always #5 clk = ~clk;

task check(input [31:0] got, exp, input string name);
    if (got !== exp) $display("FAIL %s: got %h, expected %h", name, got, exp);
    else             $display("PASS %s: %h", name, got);
endtask

initial begin
    clk = 0; reset = 0; d = 32'h0;

    // Async reset: q clears immediately, no clock edge needed
    #2 reset = 1;
    #1 check(q, 32'h0, "async reset clears q");

    // Reset overrides d across a clock edge
    d = 32'hFFFFFFFF;
    @(posedge clk); #1;
    check(q, 32'h0, "reset overrides d");

    // Release reset away from the clock edge
    @(negedge clk); reset = 0;

    // q captures d on the rising edge
    d = 32'hDEADBEEF;
    #1 check(q, 32'h0, "q holds before the edge");
    @(posedge clk); #1;
    check(q, 32'hDEADBEEF, "q captures d on posedge");

    // d changes mid-cycle: q must not follow until the next edge
    @(negedge clk); d = 32'h12345678;
    #1 check(q, 32'hDEADBEEF, "q ignores d between edges");
    @(posedge clk); #1;
    check(q, 32'h12345678, "q captures new d");

    // Async reset in the middle of a cycle
    @(negedge clk); reset = 1;
    #1 check(q, 32'h0, "mid-cycle async reset");
    @(negedge clk); reset = 0; d = 32'hCAFEF00D;
    @(posedge clk); #1;
    check(q, 32'hCAFEF00D, "resumes after reset");

    #10;
    $finish;
end

endmodule
