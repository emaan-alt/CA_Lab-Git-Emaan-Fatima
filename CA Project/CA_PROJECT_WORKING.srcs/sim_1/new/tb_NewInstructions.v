`timescale 1ns/1ps
module tb_NewInstructions;
    reg clk = 0;
    reg rst = 1;
    reg btn = 0;
    reg [15:0] sw = 0;
    wire [15:0] led;

    TopLevelProcessor #(.PROGRAM(2), .SIM(1)) dut(
        .clk(clk), .rst(rst), .btn(btn), .sw(sw), .led(led)
    );

    always #5 clk = ~clk;

    initial begin
        #3000 rst = 0;
        #30000;
        $display("lui: x1   = %h (expected 12345000)", dut.rf.regs[1]);
        $display("blt: x5   = %0d (expected 1)", dut.rf.regs[5]);
        $display("bge: x6   = %0d (expected 1)", dut.rf.regs[6]);
        $display("skip: x7  = %0d (expected 0)", dut.rf.regs[7]);
        $display("LEDs      = %h (expected 00aa)", led);
        $finish;
    end
endmodule