`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 12/02/2026 04:45:12 PM
// Design Name: 
// Module Name: multiplier_sim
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

module MultiplierTestBench;
    parameter N = 8;
    logic [N-1:0]   a, b;
    logic [2N-1:0] y;

    // Positional instantiation with dut instance name
    multiplier #(.N(N)) dut (a, b, y);

    initial begin
        // Test 1: Multiply by zero (0  15 = 0)
        a = 8'd0; b = 8'd15; #10;
        assert (y === 16'd0) else $error("Multiplier Test 1 (Zero) Failed");

        // Test 2: Multiply by one (42 * 1 = 42)
        a = 8'd42; b = 8'd1; #10;
        assert (y === 16'd42) else $error("Multiplier Test 2 (Identity) Failed");

        // Test 3: Standard multiplication (15 * 10 = 150 / 16'h0096)
        a = 8'd15; b = 8'd10; #10;
        assert (y === 16'd150) else $error("Multiplier Test 3 (Standard) Failed");

        // Test 4: Result exceeding 8 bits (20 * 20 = 400 / 16'h0190)
        a = 8'd20; b = 8'd20; #10;
        assert (y === 16'd400) else $error("Multiplier Test 4 (>8-bit result) Failed");

        // Test 5: Maximum 8-bit values (255 * 255 = 65025 / 16'hFE01)
        a = 8'hFF; b = 8'hFF; #10;
        assert (y === 16'hFE01) else $error("Multiplier Test 5 (Max values) Failed");

        $finish;
    end
endmodule
