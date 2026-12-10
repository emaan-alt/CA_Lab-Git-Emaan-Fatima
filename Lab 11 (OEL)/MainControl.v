module MainControl(
    input [6:0] opcode,
    output reg RegWrite,
    output reg [1:0] ALUOp,
    output reg MemRead,
    output reg MemWrite,
    output reg ALUSrc,
    output reg MemtoReg,
    output reg Branch,
    output reg Jump,
    output reg Jalr
);
    always @(*) begin
        RegWrite = 0; ALUOp = 2'b00; MemRead = 0; MemWrite = 0;
        ALUSrc = 0; MemtoReg = 0; Branch = 0; Jump = 0; Jalr = 0;
        case (opcode)
            7'b0110011: begin RegWrite = 1; ALUOp = 2'b10; end
            7'b0010011: begin RegWrite = 1; ALUSrc = 1; end
            7'b0000011: begin RegWrite = 1; ALUSrc = 1; MemRead = 1; MemtoReg = 1; end
            7'b0100011: begin ALUSrc = 1; MemWrite = 1; end
            7'b1100011: begin Branch = 1; ALUOp = 2'b01; end
            7'b1101111: begin RegWrite = 1; Jump = 1; end
            7'b1100111: begin RegWrite = 1; ALUSrc = 1; Jalr = 1; end
        endcase
    end
endmodule