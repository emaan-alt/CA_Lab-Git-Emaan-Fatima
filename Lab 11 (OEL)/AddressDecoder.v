module AddressDecoder(
    input clk,
    input rst,
    input [31:0] address,
    input readEnable,
    input writeEnable,
    input [31:0] writeData,
    input [15:0] switches,
    input [15:0] btns,
    output [31:0] readData,
    output reg [15:0] leds
);
    wire DataMemSelect = (address[9] == 0);
    wire LEDSelect = (address[9:8] == 2'b10);
    wire SwitchSelect = (address[9:8] == 2'b11);
    wire [31:0] memData;

    DataMemory dmem(
        .clk(clk),
        .MemWrite(writeEnable && DataMemSelect),
        .address(address),
        .write_data(writeData),
        .read_data(memData)
    );

    always @(posedge clk)
        if (rst) leds <= 0;
        else if (writeEnable && LEDSelect) leds <= writeData[15:0];

    assign readData = (readEnable && DataMemSelect) ? memData :
                      (readEnable && SwitchSelect && address[2] == 0) ? {16'b0, switches} :
                      (readEnable && SwitchSelect && address[2] == 1) ? {16'b0, btns} : 0;
endmodule