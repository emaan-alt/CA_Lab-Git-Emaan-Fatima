`timescale 1ns/1ps
module tb_Fibonacci;
    reg clk = 0;
    reg rst = 1;
    reg btn = 0;
    reg [15:0] sw = 7;
    wire [15:0] led;

    TopLevelProcessor #(.PROGRAM(1), .SIM(1)) dut(
        .clk(clk), .rst(rst), .btn(btn), .sw(sw), .led(led)
    );

    always #5 clk = ~clk;

    always @(posedge dut.cpuClk)
        if (dut.MemWrite && dut.ALUResult == 512)
            $display("%0d ns: LEDs = %0d, sp = %0d", $time, dut.readData2, dut.rf.regs[2]);

    initial begin
        #3000 rst = 0;
        #1300000 $finish;
    end
endmodule