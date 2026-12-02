`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 12/02/2026 04:46:41 PM
// Design Name: 
// Module Name: pcplusfour_sim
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

module PCPlusFourTestBench;
    parameter N = 32;
    logic [N-1:0] pc;
    logic [N-1:0] pcNext;

    // Positional instantiation with dut instance name
    PCPlusFour #(.N(N)) dut (pc, pcNext);

    initial begin
        // Test 1: Reset / Starting address (0x0000_0000 + 4 = 0x0000_0004)
        pc = 32'h0000_0000; #10;
        assert (pcNext === 32'h0000_0004) else $error("PCPlusFour Test 1 (Zero) Failed");

        // Test 2: Sequential instruction step (0x0000_0004 + 4 = 0x0000_0008)
        pc = 32'h0000_0004; #10;
        assert (pcNext === 32'h0000_0008) else $error("PCPlusFour Test 2 (Step) Failed");

        // Test 3: Standard MIPS/RISC-V text segment address (0x0040_001C + 4 = 0x0040_0020)
        pc = 32'h0040_001C; #10;
        assert (pcNext === 32'h0040_0020) else $error("PCPlusFour Test 3 (Text Segment) Failed");

        // Test 4: Larger arbitrary address (0x1234_5678 + 4 = 0x1234_567C)
        pc = 32'h1234_5678; #10;
        assert (pcNext === 32'h1234_567C) else $error("PCPlusFour Test 4 (Arbitrary) Failed");

        // Test 5: Overflow wrap-around at max 32-bit address (0xFFFF_FFFC + 4 = 0x0000_0000)
        pc = 32'hFFFF_FFFC; #10;
        assert (pcNext === 32'h0000_0000) else $error("PCPlusFour Test 5 (Wrap-around) Failed");

        $finish;
    end
endmodule
