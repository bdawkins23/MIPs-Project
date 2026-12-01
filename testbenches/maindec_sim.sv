`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 11/17/2026 02:13:35 PM
// Design Name: 
// Module Name: maindec_sim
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


module maindec_sim();

logic [5:0] op;
logic       memtoreg, memwrite, branch, alusrc, regdst, regwrite, jump;
logic [1:0] aluop;

maindec dut(op, memtoreg, memwrite, branch, alusrc,
            regdst, regwrite, jump, aluop);

// pack outputs in the same order as the controls word
wire [8:0] got = {regwrite, regdst, alusrc, branch, memwrite,
                  memtoreg, jump, aluop};

task check(input [8:0] exp, input string name);
    if (got !== exp) $display("FAIL %s: got %b, expected %b", name, got, exp);
    else             $display("PASS %s: %b", name, got);
endtask

initial begin
    op = 6'b000000; #10; check(9'b110000010, "R-type");
    op = 6'b100011; #10; check(9'b101001000, "LW");
    op = 6'b101011; #10; check(9'b001010000, "SW");
    op = 6'b000100; #10; check(9'b000100001, "BEQ");
    op = 6'b001000; #10; check(9'b101000000, "ADDI");
    op = 6'b000010; #10; check(9'b000000100, "J");

    // illegal opcode: expect all X
    op = 6'b111111; #10; check(9'bxxxxxxxxx, "illegal op -> x");

    #10;
    $finish;
end

endmodule