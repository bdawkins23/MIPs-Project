`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 11/23/2026 10:05:18 AM
// Design Name: 
// Module Name: alu_sim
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


module alu_sim();

logic [31:0] a, b, result;
logic [2:0]  alucontrol;
logic        zero;

alu dut(a, b, alucontrol, result, zero);

task test(input [31:0] ia, ib, input [2:0] ctl, input [31:0] exp, input string name);
    begin
        a = ia; b = ib; alucontrol = ctl;
        #10;
        if (result !== exp)
            $display("FAIL %s: result %h, expected %h", name, result, exp);
        else if (zero !== (exp == 32'h0))
            $display("FAIL %s: zero flag %b, expected %b", name, zero, (exp == 32'h0));
        else
            $display("PASS %s: %h (zero=%b)", name, result, zero);
    end
endtask

initial begin
    // AND / OR (ANDI, ORI)
    test(32'hF0F0F0F0, 32'hFF00FF00, 3'b000, 32'hF000F000, "AND");
    test(32'hF0F0F0F0, 32'hFF00FF00, 3'b001, 32'hFFF0FFF0, "OR");

    // Add (ADD, ADDI, LW, SW)
    test(32'd5,        32'd3,        3'b010, 32'd8,        "ADD");
    test(32'hFFFFFFFF, 32'd1,        3'b010, 32'h0,        "ADD wraps to 0");

    // Subtract (SUB, SUBI, BEQ, BNE)
    test(32'd5,        32'd3,        3'b110, 32'd2,        "SUB 5-3");
    test(32'd3,        32'd5,        3'b110, 32'hFFFFFFFE, "SUB 3-5 (negative)");
    test(32'd5,        32'd5,        3'b110, 32'h0,        "SUB equal, zero=1");

    // Unused/extra encodings
    test(32'hF0F0F0F0, 32'hFF00FF00, 3'b011, 32'h0,        "011 unused -> 0");
    test(32'hF0F0F0F0, 32'hFF00FF00, 3'b100, 32'h00F000F0, "A AND ~B");
    test(32'hF0F0F0F0, 32'hFF00FF00, 3'b101, 32'hF0FFF0FF, "A OR ~B");

    // SLT
    test(32'd3,        32'd5,        3'b111, 32'd1,        "SLT 3<5");
    test(32'd5,        32'd3,        3'b111, 32'd0,        "SLT 5<3");
    test(32'd5,        32'd5,        3'b111, 32'd0,        "SLT equal");
    test(32'hFFFFFFFF, 32'd1,        3'b111, 32'd1,        "SLT -1<1");

    // Non-zero result must clear the zero flag
    test(32'd1,        32'd0,        3'b001, 32'd1,        "zero=0 on nonzero");

    #10;
    $finish;
end

endmodule