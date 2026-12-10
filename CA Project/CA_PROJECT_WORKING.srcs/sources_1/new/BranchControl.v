module BranchControl(
    input Branch,
    input Jump,
    input [2:0] funct3,
    input Zero,
    output PCSrc
);
    reg take;

    always @(*) begin
        case (funct3)
            3'b000: take = Zero;
            3'b001: take = !Zero;
            3'b100: take = !Zero;
            3'b101: take = Zero;
            default: take = 0;
        endcase
    end

    assign PCSrc = Jump || (Branch && take);
endmodule