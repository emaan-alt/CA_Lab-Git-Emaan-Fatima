module ProgramCounter(
    input clk,
    input rst,
    input [31:0] PCNext,
    output reg [31:0] PC
);
    always @(posedge clk)
        if (rst) PC <= 0;
        else PC <= PCNext;
endmodule