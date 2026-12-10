`timescale 1ns/1ps
module tb_bge;
    reg clk = 0;
    reg rst = 1;
    reg btn = 0;
    reg [15:0] sw = 0;
    wire [15:0] led;

    TopLevelProcessor #(.PROGRAM(2), .SIM(1)) dut(
        .clk(clk), .rst(rst), .btn(btn), .sw(sw), .led(led)
    );

    always #5 clk = ~clk;

    always @(negedge dut.cpuClk)
        if (!rst && dut.instruction[6:0] == 7'b1100011 && dut.instruction[14:12] == 3'b101)
            $display("%0d ns  PC=%h  bge  A=%0d  B=%0d  SLT=%0d  taken=%0d  nextPC=%h", $time, dut.PC, $signed(dut.readData1), $signed(dut.readData2), dut.ALUResult, dut.PCSrc, dut.PCNext);

    initial begin
        #3000 rst = 0;
        #30000 $finish;
    end
endmodule