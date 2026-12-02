`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 12/02/2026 04:47:19 PM
// Design Name: 
// Module Name: subtractor_sim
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

module SubtractorTestBench;
    parameter N = 8;
    logic [N-1:0] a, b;
    logic [N-1:0] y;

    subtractor #(.N(N)) dut (a, b, y);

    initial begin
        // Test 1: Standard subtraction (a > b)
        a = 8'd50; b = 8'd20; #10;
        assert (y === 8'd30) else $error("Subtractor Test 1 Failed");

        // Test 2: Equal values (result = 0)
        a = 8'd45; b = 8'd45; #10;
        assert (y === 8'd0) else $error("Subtractor Test 2 Failed");

        // Test 3: Subtracting zero
        a = 8'd100; b = 8'd0; #10;
        assert (y === 8'd100) else $error("Subtractor Test 3 Failed");

        // Test 4: Underflow wrap-around (0 - 1 = 255 / 8'hFF)
        a = 8'd0; b = 8'd1; #10;
        assert (y === 8'hFF) else $error("Subtractor Test 4 Failed");

        $finish;
    end
endmodule
