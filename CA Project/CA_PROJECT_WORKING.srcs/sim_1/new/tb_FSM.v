`timescale 1ns/1ps
module tb_FSM;
    reg clk = 0;
    reg rst = 1;
    reg btn = 0;
    reg [15:0] sw = 0;
    wire [15:0] led;

    TopLevelProcessor #(.PROGRAM(0), .SIM(1)) dut(
        .clk(clk), .rst(rst), .btn(btn), .sw(sw), .led(led)
    );

    always #5 clk = ~clk;

    always @(led) $display("%0d ns: LEDs = %0d", $time, led);

    initial begin
        #3000   rst = 0;
        #20000  sw = 3;
        #40000  sw = 0;
        #140000 sw = 9;
        #50000  btn = 1;
        sw = 0;
        #20000  btn = 0;
        #50000  $finish;
    end
endmodule