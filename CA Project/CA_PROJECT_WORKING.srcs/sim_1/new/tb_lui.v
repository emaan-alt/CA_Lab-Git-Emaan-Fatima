`timescale 1ns/1ps
module tb_lui;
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
        if (!rst && dut.instruction[6:0] == 7'b0110111)
            $display("%0d ns  PC=%h  lui x%0d, 0x%h  ->  imm=%h  ALUResult=%h", $time, dut.PC, dut.instruction[11:7], dut.instruction[31:12], dut.imm, dut.ALUResult);

    initial begin
        #3000 rst = 0;
        #30000 $finish;
    end
endmodule