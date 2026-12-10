module TopLevelProcessor #(
    parameter DELAY_SHIFT = 21
)(
    input clk,
    input rst,
    input btn,
    input [15:0] sw,
    output [15:0] led
);
    reg [2:0] divCount = 0;
    reg cpuClk = 0;

    always @(posedge clk) begin
        if (divCount == 4) begin
            divCount <= 0;
            cpuClk <= ~cpuClk;
        end else
            divCount <= divCount + 1;
    end

    wire [31:0] PC, PCPlus4, BranchTarget, PCNext1, PCNext;
    wire [31:0] instruction, imm;
    wire [31:0] readData1, readData2, ALUInB, ALUResult, memData, aluOrMem, writeData;
    wire RegWrite, MemRead, MemWrite, ALUSrc, MemtoReg, Branch, Jump, Jalr, Zero;
    wire [1:0] ALUOp;
    wire [3:0] ALUCtrl;

    wire branchTaken = Branch && ((instruction[14:12] == 3'b000) ? Zero : !Zero);
    wire PCSrc = branchTaken || Jump;

    ProgramCounter pc(
        .clk(cpuClk), .rst(rst), .PCNext(PCNext), .PC(PC)
    );

    pcAdder add4(
        .PC(PC), .PCPlus4(PCPlus4)
    );

    instructionMemory #(.DELAY_SHIFT(DELAY_SHIFT)) imem(
        .instAddress(PC), .instruction(instruction)
    );

    MainControl ctrl(
        .opcode(instruction[6:0]), .RegWrite(RegWrite), .ALUOp(ALUOp),
        .MemRead(MemRead), .MemWrite(MemWrite), .ALUSrc(ALUSrc),
        .MemtoReg(MemtoReg), .Branch(Branch), .Jump(Jump), .Jalr(Jalr)
    );

    RegisterFile rf(
        .clk(cpuClk), .rst(rst), .WriteEnable(RegWrite),
        .rs1(instruction[19:15]), .rs2(instruction[24:20]), .rd(instruction[11:7]),
        .WriteData(writeData), .readData1(readData1), .readData2(readData2)
    );

    immGen ig(
        .instruction(instruction), .imm(imm)
    );

    ALUControl aluctrl(
        .ALUOp(ALUOp), .funct3(instruction[14:12]), .funct7(instruction[31:25]),
        .ALUControl(ALUCtrl)
    );

    mux2 aluSrcMux(
        .in0(readData2), .in1(imm), .sel(ALUSrc), .out(ALUInB)
    );

    ALU alu(
        .A(readData1), .B(ALUInB), .ALUControl(ALUCtrl),
        .ALUResult(ALUResult), .Zero(Zero)
    );

    AddressDecoder mem(
        .clk(cpuClk), .rst(rst), .address(ALUResult),
        .readEnable(MemRead), .writeEnable(MemWrite), .writeData(readData2),
        .switches(sw), .btns({15'b0, btn}), .readData(memData), .leds(led)
    );

    mux2 memToRegMux(
        .in0(ALUResult), .in1(memData), .sel(MemtoReg), .out(aluOrMem)
    );

    mux2 linkMux(
        .in0(aluOrMem), .in1(PCPlus4), .sel(Jump || Jalr), .out(writeData)
    );

    branchAdder badd(
        .PC(PC), .imm(imm), .BranchTarget(BranchTarget)
    );

    mux2 pcSrcMux(
        .in0(PCPlus4), .in1(BranchTarget), .sel(PCSrc), .out(PCNext1)
    );

    mux2 jalrMux(
        .in0(PCNext1), .in1({ALUResult[31:1], 1'b0}), .sel(Jalr), .out(PCNext)
    );
endmodule