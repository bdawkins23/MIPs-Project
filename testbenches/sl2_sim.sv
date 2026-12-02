`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 12/02/2026 04:48:01 PM
// Design Name: 
// Module Name: sl2_sim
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

module sl2TestBench;
    logic [31:0] a;
    logic [31:0] y;

    // Instantiate the Design Under Test (DUT)
    sl2 dut (
        .a(a),
        .y(y)
    );

    int errors = 0;

    task automatic apply_and_check(
        input logic [31:0] in_a
    );
        logic [31:0] expected;
        begin
            a = in_a;
            #1; // Allow combinational propagation to settle

            expected = {a[29:0], 2'b00};
            if (y !== expected) begin
                $error("Mismatch at t=%0t: a=%0h | got y=%0h, expected=%0h",
                       $time, a, y, expected);
                errors++;
            end
        end
    endtask

    initial begin
        // Directed & corner-case stimulus
        apply_and_check(32'h0000_0000);
        apply_and_check(32'hFFFF_FFFF);
        apply_and_check(32'h0000_0001); // LSB shifts into bit 2, lower 2 bits become 00
        apply_and_check(32'h8000_0000); // MSB (bit 31) is dropped on shift left by 2
        apply_and_check(32'hC000_0000); // Top 2 bits dropped
        apply_and_check(32'h1234_5678);

        // Random stimulus
        repeat (50) begin
            apply_and_check($urandom());
        end

        #5;
        if (errors == 0)
            $display("TEST PASSED: All checks succeeded for sl2.");
        else
            $display("TEST FAILED: %0d error(s) detected.", errors);

        $finish;
    end
endmodule
