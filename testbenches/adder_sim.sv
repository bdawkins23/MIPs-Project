`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 12/02/2026 04:40:35 PM
// Design Name: 
// Module Name: adder_sim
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

module AdderTestBench;
    logic [31:0] a;
    logic [31:0] b;
    logic [31:0] y;

    // Instantiate the Design Under Test (DUT)
    adder dut (
        .a(a),
        .b(b),
        .y(y)
    );

    int errors = 0;

    task automatic apply_and_check(
        input logic [31:0] in_a,
        input logic [31:0] in_b
    );
        logic [31:0] expected;
        begin
            a = in_a;
            b = in_b;
            #1; // Allow combinational propagation to settle

            expected = a + b;
            if (y !== expected) begin
                $error("Mismatch at t=%0t: a=%0h b=%0h | got y=%0h, expected=%0h",
                       $time, a, b, y, expected);
                errors++;
            end
        end
    endtask

    initial begin
        // Directed & corner-case stimulus
        apply_and_check(32'h0000_0000, 32'h0000_0000);
        apply_and_check(32'h0000_0000, 32'hFFFF_FFFF);
        apply_and_check(32'hFFFF_FFFF, 32'h0000_0001); // 32-bit wrap-around / overflow
        apply_and_check(32'h7FFF_FFFF, 32'h0000_0001); // Signed max to min boundary
        apply_and_check(32'h1234_5678, 32'h8765_4321);
        apply_and_check(32'hA5A5_A5A5, 32'h5A5A_5A5A);

        // Random stimulus
        repeat (50) begin
            apply_and_check($urandom(), $urandom());
        end

        #5;
        if (errors == 0)
            $display("TEST PASSED: All checks succeeded for adder.");
        else
            $display("TEST FAILED: %0d error(s) detected.", errors);

        $finish;
    end
endmodule
