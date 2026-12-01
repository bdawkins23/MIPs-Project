`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 11/17/2026 02:10:55 PM
// Design Name: 
// Module Name: aludec_sim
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


module aludec_sim();

logic [5:0] funct;
logic [1:0] aluop;
logic [2:0] alucontrol;

aludec dut(funct, aluop, alucontrol);

task check(input [2:0] got, exp, input string name);
    if (got !== exp) $display("FAIL %s: got %b, expected %b", name, got, exp);
    else             $display("PASS %s: %b", name, got);
endtask

initial begin
    funct = 6'b000000; aluop = 2'b00;
    #10;

    // aluop 00: add, funct ignored
    check(alucontrol, 3'b010, "aluop 00 -> add");
    funct = 6'b100010; #10;
    check(alucontrol, 3'b010, "aluop 00 ignores funct");

    // aluop 01: subtract, funct ignored
    aluop = 2'b01; funct = 6'b100000; #10;
    check(alucontrol, 3'b110, "aluop 01 -> sub");

    // aluop 10: R-type, decode funct
    aluop = 2'b10;
    funct = 6'b100000; #10; check(alucontrol, 3'b010, "ADD");
    funct = 6'b100010; #10; check(alucontrol, 3'b110, "SUB");
    funct = 6'b100100; #10; check(alucontrol, 3'b000, "AND");
    funct = 6'b100101; #10; check(alucontrol, 3'b001, "OR");
    funct = 6'b101010; #10; check(alucontrol, 3'b111, "SLT");

    // aluop 11 also falls to the funct case (default branch)
    aluop = 2'b11; funct = 6'b100100; #10;
    check(alucontrol, 3'b000, "aluop 11 decodes funct");

    // illegal funct: expect X
    aluop = 2'b10; funct = 6'b111111; #10;
    check(alucontrol, 3'bxxx, "illegal funct -> xxx");

    #10;
    $finish;
end

endmodule