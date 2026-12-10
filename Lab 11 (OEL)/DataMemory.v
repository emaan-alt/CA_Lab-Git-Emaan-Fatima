module DataMemory(
    input clk,
    input MemWrite,
    input [31:0] address,
    input [31:0] write_data,
    output [31:0] read_data
);
    reg [31:0] mem [0:511];
    integer i;

    initial
        for (i = 0; i < 512; i = i + 1) mem[i] = 0;

    always @(posedge clk)
        if (MemWrite) mem[address[10:2]] <= write_data;

    assign read_data = mem[address[10:2]];
endmodule