`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 12/02/2026 04:45:54 PM
// Design Name: 
// Module Name: mux_sim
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

module MuxTestBench;
    localparam int WIDTH = 8;

    logic [WIDTH-1:0] d0;
    logic [WIDTH-1:0] d1;
    logic             s;
    logic [WIDTH-1:0] y;

    // Instantiate the Design Under Test (DUT)
    mux2 #(.WIDTH(WIDTH)) dut (
        .d0(d0),
        .d1(d1),
        .s(s),
        .y(y)
    );

    int errors = 0;

    task automatic apply_and_check(
        input logic [WIDTH-1:0] in_d0,
        input logic [WIDTH-1:0] in_d1,
        input logic             in_s
    );
        logic [WIDTH-1:0] expected;
        begin
            d0 = in_d0;
            d1 = in_d1;
            s  = in_s;
            #1; // Allow combinational propagation to settle

            expected = s ? d1 : d0;
            if (y !== expected) begin
                $error("Mismatch at t=%0t: d0=%0h d1=%0h s=%0b | got y=%0h, expected=%0h",
                       $time, d0, d1, s, y, expected);
                errors++;
            end
        end
    endtask

    initial begin
        // Directed & corner-case stimulus
        apply_and_check(8'h00, 8'hFF, 1'b0);
        apply_and_check(8'h00, 8'hFF, 1'b1);
        apply_and_check(8'hAA, 8'h55, 1'b0);
        apply_and_check(8'hAA, 8'h55, 1'b1);
        apply_and_check(8'h12, 8'h34, 1'b0);
        apply_and_check(8'h12, 8'h34, 1'b1);

        // Random stimulus
        repeat (50) begin
            apply_and_check($urandom(), $urandom(), $urandom_range(0, 1));
        end

        #5;
        if (errors == 0)
            $display("TEST PASSED: All checks succeeded for WIDTH=%0d.", WIDTH);
        else
            $display("TEST FAILED: %0d error(s) detected.", errors);

        $finish;
    end
endmodule
