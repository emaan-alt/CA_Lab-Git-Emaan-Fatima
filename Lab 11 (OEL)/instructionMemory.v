module instructionMemory #(
    parameter OPERAND_LENGTH = 31,
    parameter DELAY_SHIFT = 21
)(
    input [OPERAND_LENGTH:0] instAddress,
    output reg [31:0] instruction
);
    reg [7:0] memory [0:255];
    integer i;

    initial begin
        for (i = 0; i < 256; i = i + 1) memory[i] = 0;
        {memory[3], memory[2], memory[1], memory[0]} = 32'h1FC00113;
        {memory[7], memory[6], memory[5], memory[4]} = 32'h20000413;
        {memory[11], memory[10], memory[9], memory[8]} = 32'h30000493;
        {memory[15], memory[14], memory[13], memory[12]} = 32'h00042023;
        {memory[19], memory[18], memory[17], memory[16]} = 32'h0004A503;
        {memory[23], memory[22], memory[21], memory[20]} = 32'hFE050EE3;
        {memory[27], memory[26], memory[25], memory[24]} = 32'h00A42023;
        {memory[31], memory[30], memory[29], memory[28]} = 32'h014000EF;
        {memory[35], memory[34], memory[33], memory[32]} = 32'h00042023;
        {memory[39], memory[38], memory[37], memory[36]} = 32'h0004A283;
        {memory[43], memory[42], memory[41], memory[40]} = 32'hFE029EE3;
        {memory[47], memory[46], memory[45], memory[44]} = 32'hFE5FF06F;
        {memory[51], memory[50], memory[49], memory[48]} = 32'hFF810113;
        {memory[55], memory[54], memory[53], memory[52]} = 32'h00112223;
        {memory[59], memory[58], memory[57], memory[56]} = 32'h01212023;
        {memory[63], memory[62], memory[61], memory[60]} = 32'h00050933;
        {memory[67], memory[66], memory[65], memory[64]} = 32'h01242023;
        {memory[71], memory[70], memory[69], memory[68]} = 32'h00100293;
        {memory[75], memory[74], memory[73], memory[72]} = 32'h00000313 | (DELAY_SHIFT << 20);
        {memory[79], memory[78], memory[77], memory[76]} = 32'h006292B3;
        {memory[83], memory[82], memory[81], memory[80]} = 32'h0044A383;
        {memory[87], memory[86], memory[85], memory[84]} = 32'h00039A63;
        {memory[91], memory[90], memory[89], memory[88]} = 32'hFFF28293;
        {memory[95], memory[94], memory[93], memory[92]} = 32'hFE029AE3;
        {memory[99], memory[98], memory[97], memory[96]} = 32'hFFF90913;
        {memory[103], memory[102], memory[101], memory[100]} = 32'hFC091EE3;
        {memory[107], memory[106], memory[105], memory[104]} = 32'h00042023;
        {memory[111], memory[110], memory[109], memory[108]} = 32'h00012903;
        {memory[115], memory[114], memory[113], memory[112]} = 32'h00412083;
        {memory[119], memory[118], memory[117], memory[116]} = 32'h00810113;
        {memory[123], memory[122], memory[121], memory[120]} = 32'h00008067;
    end

    always @(*)
        instruction = {memory[instAddress[7:0] + 3], memory[instAddress[7:0] + 2],
                       memory[instAddress[7:0] + 1], memory[instAddress[7:0]]};
endmodule