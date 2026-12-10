`timescale 1ns / 1ps
module instructionMemory #(
    parameter OPERAND_LENGTH = 31,
    parameter PROGRAM = 0,
    parameter SIM = 0
)(
    input [OPERAND_LENGTH:0] instAddress,
    output reg [31:0] instruction
);
    reg [7:0] memory [0:255];
    integer i;

    localparam SHIFT = SIM ? 2 : 18;
    localparam UPPER = SIM ? 0 : 200;

    initial begin
        for (i = 0; i < 256; i = i + 1) memory[i] = 0;

        if (PROGRAM == 0) begin
            {memory[3], memory[2], memory[1], memory[0]} = 32'h1FC00113;
            {memory[7], memory[6], memory[5], memory[4]} = 32'h20000413;
            {memory[11], memory[10], memory[9], memory[8]} = 32'h30000493;
            {memory[15], memory[14], memory[13], memory[12]} = 32'h00042023;
            {memory[19], memory[18], memory[17], memory[16]} = 32'h0004A503;
            {memory[23], memory[22], memory[21], memory[20]} = 32'hFE050EE3;
            {memory[27], memory[26], memory[25], memory[24]} = 32'h00A42023;
            {memory[31], memory[30], memory[29], memory[28]} = 32'h008000EF;
            {memory[35], memory[34], memory[33], memory[32]} = 32'hFF1FF06F;
            {memory[39], memory[38], memory[37], memory[36]} = 32'hFF810113;
            {memory[43], memory[42], memory[41], memory[40]} = 32'h00112223;
            {memory[47], memory[46], memory[45], memory[44]} = 32'h01212023;
            {memory[51], memory[50], memory[49], memory[48]} = 32'h00050933;
            {memory[55], memory[54], memory[53], memory[52]} = 32'h01242023;
            {memory[59], memory[58], memory[57], memory[56]} = 32'h00100293;
            {memory[63], memory[62], memory[61], memory[60]} = 32'h00000313 | (SHIFT << 20);
            {memory[67], memory[66], memory[65], memory[64]} = 32'h006292B3;
            {memory[71], memory[70], memory[69], memory[68]} = 32'h0044A383;
            {memory[75], memory[74], memory[73], memory[72]} = 32'h00039A63;
            {memory[79], memory[78], memory[77], memory[76]} = 32'hFFF28293;
            {memory[83], memory[82], memory[81], memory[80]} = 32'hFE029AE3;
            {memory[87], memory[86], memory[85], memory[84]} = 32'hFFF90913;
            {memory[91], memory[90], memory[89], memory[88]} = 32'hFC091EE3;
            {memory[95], memory[94], memory[93], memory[92]} = 32'h00042023;
            {memory[99], memory[98], memory[97], memory[96]} = 32'h00012903;
            {memory[103], memory[102], memory[101], memory[100]} = 32'h00412083;
            {memory[107], memory[106], memory[105], memory[104]} = 32'h00810113;
            {memory[111], memory[110], memory[109], memory[108]} = 32'h00008067;
        end
        else if (PROGRAM == 1) begin
            {memory[3], memory[2], memory[1], memory[0]} = 32'h1FC00113;
            {memory[7], memory[6], memory[5], memory[4]} = 32'h20000413;
            {memory[11], memory[10], memory[9], memory[8]} = 32'h30000493;
            {memory[15], memory[14], memory[13], memory[12]} = 32'h0004A983;
            {memory[19], memory[18], memory[17], memory[16]} = 32'h01500293;
            {memory[23], memory[22], memory[21], memory[20]} = 32'h0059C463;
            {memory[27], memory[26], memory[25], memory[24]} = 32'h01400993;
            {memory[31], memory[30], memory[29], memory[28]} = 32'h00000913;
            {memory[35], memory[34], memory[33], memory[32]} = 32'h00090533;
            {memory[39], memory[38], memory[37], memory[36]} = 32'h018000EF;
            {memory[43], memory[42], memory[41], memory[40]} = 32'h00A42023;
            {memory[47], memory[46], memory[45], memory[44]} = 32'h058000EF;
            {memory[51], memory[50], memory[49], memory[48]} = 32'h00190913;
            {memory[55], memory[54], memory[53], memory[52]} = 32'hFF29D6E3;
            {memory[59], memory[58], memory[57], memory[56]} = 32'hFD5FF06F;
            {memory[63], memory[62], memory[61], memory[60]} = 32'h00200293;
            {memory[67], memory[66], memory[65], memory[64]} = 32'h04554063;
            {memory[71], memory[70], memory[69], memory[68]} = 32'hFF410113;
            {memory[75], memory[74], memory[73], memory[72]} = 32'h00112423;
            {memory[79], memory[78], memory[77], memory[76]} = 32'h01412223;
            {memory[83], memory[82], memory[81], memory[80]} = 32'h01512023;
            {memory[87], memory[86], memory[85], memory[84]} = 32'h00050A33;
            {memory[91], memory[90], memory[89], memory[88]} = 32'hFFFA0513;
            {memory[95], memory[94], memory[93], memory[92]} = 32'hFE1FF0EF;
            {memory[99], memory[98], memory[97], memory[96]} = 32'h00050AB3;
            {memory[103], memory[102], memory[101], memory[100]} = 32'hFFEA0513;
            {memory[107], memory[106], memory[105], memory[104]} = 32'hFD5FF0EF;
            {memory[111], memory[110], memory[109], memory[108]} = 32'h01550533;
            {memory[115], memory[114], memory[113], memory[112]} = 32'h00012A83;
            {memory[119], memory[118], memory[117], memory[116]} = 32'h00412A03;
            {memory[123], memory[122], memory[121], memory[120]} = 32'h00812083;
            {memory[127], memory[126], memory[125], memory[124]} = 32'h00C10113;
            {memory[131], memory[130], memory[129], memory[128]} = 32'h00008067;
            {memory[135], memory[134], memory[133], memory[132]} = 32'h00000337 | (UPPER << 12);
            {memory[139], memory[138], memory[137], memory[136]} = 32'h01030313;
            {memory[143], memory[142], memory[141], memory[140]} = 32'hFFF30313;
            {memory[147], memory[146], memory[145], memory[144]} = 32'hFE031EE3;
            {memory[151], memory[150], memory[149], memory[148]} = 32'h00008067;
        end
else begin
            {memory[3], memory[2], memory[1], memory[0]} = 32'h00000513;
            {memory[7], memory[6], memory[5], memory[4]} = 32'hFFB00113;
            {memory[11], memory[10], memory[9], memory[8]} = 32'h00300193;
            {memory[15], memory[14], memory[13], memory[12]} = 32'h00314463;
            {memory[19], memory[18], memory[17], memory[16]} = 32'h0080006F;
            {memory[23], memory[22], memory[21], memory[20]} = 32'h00150513;
            {memory[27], memory[26], memory[25], memory[24]} = 32'h0021C463;
            {memory[31], memory[30], memory[29], memory[28]} = 32'h00250513;
            {memory[35], memory[34], memory[33], memory[32]} = 32'h0021D463;
            {memory[39], memory[38], memory[37], memory[36]} = 32'h0080006F;
            {memory[43], memory[42], memory[41], memory[40]} = 32'h00450513;
            {memory[47], memory[46], memory[45], memory[44]} = 32'h00315463;
            {memory[51], memory[50], memory[49], memory[48]} = 32'h00850513;
            {memory[55], memory[54], memory[53], memory[52]} = 32'h0031D463;
            {memory[59], memory[58], memory[57], memory[56]} = 32'h0080006F;
            {memory[63], memory[62], memory[61], memory[60]} = 32'h01050513;
            {memory[67], memory[66], memory[65], memory[64]} = 32'h0000A0B7;
            {memory[71], memory[70], memory[69], memory[68]} = 32'h00150533;
            {memory[75], memory[74], memory[73], memory[72]} = 32'h20000413;
            {memory[79], memory[78], memory[77], memory[76]} = 32'h00A42023;
            {memory[83], memory[82], memory[81], memory[80]} = 32'h0000006F;
        end
    end

    always @(*)
        instruction = {memory[instAddress[7:0] + 3], memory[instAddress[7:0] + 2],
                       memory[instAddress[7:0] + 1], memory[instAddress[7:0]]};
endmodule
