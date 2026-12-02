`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 12/02/2026 04:43:32 PM
// Design Name: 
// Module Name: comparator_sim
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

module ComparatorTestBench;
    parameter N = 8;
    logic [N-1:0] a, b;
    logic         eq, neq, lt, lte, gt, gte;

    comparator #(.N(N)) dut (a, b, eq, neq, lt, lte, gt, gte);

    initial begin
        // Test 1: A < B
        a = 8'd10; b = 8'd20; #10;
        assert ({eq, neq, lt, lte, gt, gte} === 6'b011100) 
            else $error("Comparator Test 1 (A < B) Failed");

        // Test 2: A == B
        a = 8'd25; b = 8'd25; #10;
        assert ({eq, neq, lt, lte, gt, gte} === 6'b100101) 
            else $error("Comparator Test 2 (A == B) Failed");

        // Test 3: A > B
        a = 8'd100; b = 8'd50; #10;
        assert ({eq, neq, lt, lte, gt, gte} === 6'b010011) 
            else $error("Comparator Test 3 (A > B) Failed");

        // Test 4: Boundary check (0 vs 255)
        a = 8'd0; b = 8'd255; #10;
        assert ({eq, neq, lt, lte, gt, gte} === 6'b011100) 
            else $error("Comparator Test 4 (Boundary) Failed");

        $finish;
    end
endmodule
