module branchAdder(
    input [31:0] PC,
    input [31:0] imm,
    output [31:0] BranchTarget
);
    assign BranchTarget = PC + (imm << 1);
endmodule