module immGen(
    input [31:0] instruction,
    output reg [31:0] imm
);
    always @(*) begin
        case (instruction[6:0])
            7'b0010011, 7'b0000011, 7'b1100111:
                imm = {{20{instruction[31]}}, instruction[31:20]};
            7'b0100011:
                imm = {{20{instruction[31]}}, instruction[31:25], instruction[11:7]};
            7'b1100011:
                imm = {{20{instruction[31]}}, instruction[31], instruction[7], instruction[30:25], instruction[11:8]};
            7'b1101111:
                imm = {{12{instruction[31]}}, instruction[31], instruction[19:12], instruction[20], instruction[30:21]};
            default:
                imm = 0;
        endcase
    end
endmodule