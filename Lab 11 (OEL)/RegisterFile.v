module RegisterFile(
    input clk,
    input rst,
    input WriteEnable,
    input [4:0] rs1,
    input [4:0] rs2,
    input [4:0] rd,
    input [31:0] WriteData,
    output [31:0] readData1,
    output [31:0] readData2
);
    reg [31:0] regs [0:31];
    integer i;

    always @(posedge clk) begin
        if (rst)
            for (i = 0; i < 32; i = i + 1) regs[i] <= 0;
        else if (WriteEnable && rd != 0)
            regs[rd] <= WriteData;
    end

    assign readData1 = (rs1 == 0) ? 0 : regs[rs1];
    assign readData2 = (rs2 == 0) ? 0 : regs[rs2];
endmodule