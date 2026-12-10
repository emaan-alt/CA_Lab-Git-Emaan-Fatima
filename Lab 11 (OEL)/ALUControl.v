module ALUControl(
    input [1:0] ALUOp,
    input [2:0] funct3,
    input [6:0] funct7,
    output reg [3:0] ALUControl
);
    always @(*) begin
        case (ALUOp)
            2'b00: ALUControl = 4'b0010;
            2'b01: ALUControl = 4'b0110;
            default:
                case (funct3)
                    3'b000: ALUControl = funct7[5] ? 4'b0110 : 4'b0010;
                    3'b001: ALUControl = 4'b0100;
                    3'b100: ALUControl = 4'b0011;
                    3'b101: ALUControl = 4'b0101;
                    3'b110: ALUControl = 4'b0001;
                    3'b111: ALUControl = 4'b0000;
                    default: ALUControl = 4'b0010;
                endcase
        endcase
    end
endmodule