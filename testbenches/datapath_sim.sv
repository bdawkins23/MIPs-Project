`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 11/17/2026 02:03:43 PM
// Design Name: 
// Module Name: datapath_sim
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


module datapath_sim();

logic        clk, reset;
logic        memtoreg, pcsrc, alusrc, regdst, regwrite, jump;
logic [2:0]  alucontrol;
logic        zero;
logic [31:0] pc, instr, aluout, writedata, readdata;

datapath dut(clk, reset, memtoreg, pcsrc, alusrc, regdst, regwrite, jump,
             alucontrol, zero, pc, instr, aluout, writedata, readdata);

always #5 clk = ~clk;

task check(input [31:0] got, exp, input string name);
    if (got !== exp) $display("FAIL %s: got %h, expected %h", name, got, exp);
    else             $display("PASS %s: %h", name, got);
endtask

task drive(input [31:0] i, input mt, ps, as, rd, rw, j, input [2:0] ac);
    begin
        instr = i; memtoreg = mt; pcsrc = ps; alusrc = as;
        regdst = rd; regwrite = rw; jump = j; alucontrol = ac;
        #1;
    end
endtask

initial begin
    clk = 0; reset = 1; readdata = 32'h0;
    drive(32'h0, 0, 0, 0, 0, 0, 0, 3'b010);
    @(negedge clk);                 // 10 ns, still in reset
    @(negedge clk);                 // 20 ns
    reset = 0;
    check(pc, 32'h0, "pc after reset");

    // ADDI $1,$0,5  (captured at the 25 ns edge)
    drive(32'h20010005, 0,0,1,0,1,0, 3'b010);
    check(aluout, 32'd5, "ADDI $1 aluout");
    @(negedge clk);
    check(dut.rf.rf[1], 32'd5, "$1 = 5");
    check(pc, 32'd4, "pc = 4");

    // ADDI $2,$0,3
    drive(32'h20020003, 0,0,1,0,1,0, 3'b010);
    @(negedge clk);
    check(dut.rf.rf[2], 32'd3, "$2 = 3");

    // ADD $3,$1,$2
    drive(32'h00221820, 0,0,0,1,1,0, 3'b010);
    check(aluout, 32'd8, "ADD aluout");
    @(negedge clk);
    check(dut.rf.rf[3], 32'd8, "$3 = 8");

    // SUB $4,$1,$2
    drive(32'h00222022, 0,0,0,1,1,0, 3'b110);
    check(aluout, 32'd2, "SUB aluout");
    @(negedge clk);
    check(dut.rf.rf[4], 32'd2, "$4 = 2");

    // LW $5,0($0), memory returns CAFE
    readdata = 32'h0000CAFE;
    drive(32'h8C050000, 1,0,1,0,1,0, 3'b010);
    @(negedge clk);
    check(dut.rf.rf[5], 32'h0000CAFE, "LW $5 = CAFE");

    // SW $1,4($2): address = 3+4 = 7, store data = $1
    drive(32'hAC410004, 0,0,1,0,0,0, 3'b010);
    check(aluout,    32'd7, "SW address");
    check(writedata, 32'd5, "SW store data");
    @(negedge clk);
    check(pc, 32'd24, "pc = 24 after 6 instrs");

    // BEQ $1,$1,+2 (taken): target = (24+4) + 8 = 36
    drive(32'h10210002, 0,1,0,0,0,0, 3'b110);
    check(zero, 32'd1, "BEQ zero flag");
    @(negedge clk);
    check(pc, 32'd36, "BEQ taken pc = 36");

    // J 0x10: target = {pc+4[31:28], 0x10, 00} = 0x40
    drive(32'h08000010, 0,0,0,0,0,1, 3'b010);
    @(negedge clk);
    check(pc, 32'h40, "J pc = 0x40");

    #20;
    $finish;
end

endmodule
