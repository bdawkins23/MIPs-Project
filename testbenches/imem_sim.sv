`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 12/02/2026 04:44:22 PM
// Design Name: 
// Module Name: imem_sim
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

module InstructionMemoryTestBench;

    logic [5:0]  a;
    logic [31:0] rd;

    InstructionMemory dut (a, rd);

    initial begin
        integer file;
        file = $fopen("memfile.dat", "w");
        $fdisplay(file, "20010005");
        $fdisplay(file, "2002000a");
        $fdisplay(file, "00220820");
        $fdisplay(file, "00000000");
        $fclose(file);

        a = '0;
        #10;

        for (int i = 0; i < 4; i++) begin
            a = i[5:0];
            #10;
        end

        a = 6'd5;
        #10;

        a = 6'd63;
        #10;

        #50;
        $finish;
    end
    //display values in simulation for easier reading
    initial begin
        $monitor("Time = %0t ns | a = 0%0h | rd = 0x%0h", $time, a, rd);
    end

endmodule
