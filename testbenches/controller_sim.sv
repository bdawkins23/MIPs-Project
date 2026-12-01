`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 11/17/2026 02:25:46 PM
// Design Name: 
// Module Name: controller_sim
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


module controller_sim();

logic [5:0] op, funct;
logic       zero;
logic       memtoreg, memwrite, pcsrc, alusrc, regdst, regwrite, jump;
logic [2:0] alucontrol;

controller dut(op, funct, zero, memtoreg, memwrite, pcsrc, alusrc,
               regdst, regwrite, jump, alucontrol);

// {regwrite, regdst, alusrc, memwrite, memtoreg, jump, pcsrc, alucontrol}
wire [9:0] got = {regwrite, regdst, alusrc, memwrite, memtoreg,
                  jump, pcsrc, alucontrol};

task test(input [5:0] o, f, input z, input [9:0] exp, input string name);
    begin
        op = o; funct = f; zero = z;
        #10;
        if (got !== exp) $display("FAIL %s: got %b, expected %b", name, got, exp);
        else             $display("PASS %s: %b", name, got);
    end
endtask

initial begin
    // R-type: funct selects the ALU operation
    test(6'b000000, 6'b100000, 0, 10'b1100000_010, "ADD");
    test(6'b000000, 6'b100010, 0, 10'b1100000_110, "SUB");
    test(6'b000000, 6'b100100, 0, 10'b1100000_000, "AND");
    test(6'b000000, 6'b100101, 0, 10'b1100000_001, "OR");
    test(6'b000000, 6'b101010, 0, 10'b1100000_111, "SLT");

    // I-type: funct is ignored (random value on purpose)
    test(6'b100011, 6'b111111, 0, 10'b1010100_010, "LW");
    test(6'b101011, 6'b111111, 0, 10'b0011000_010, "SW");
    test(6'b001000, 6'b111111, 0, 10'b1010000_010, "ADDI");

    // BEQ: pcsrc only when zero = 1
    test(6'b000100, 6'b111111, 0, 10'b0000000_110, "BEQ not taken");
    test(6'b000100, 6'b111111, 1, 10'b0000001_110, "BEQ taken");

    // zero = 1 on a non-branch must not set pcsrc
    test(6'b100011, 6'b111111, 1, 10'b1010100_010, "LW with zero=1, pcsrc stays 0");

    // Jump
    test(6'b000010, 6'b111111, 0, 10'b0000010_010, "J");

    #10;
    $finish;
end

endmodule