module decoder_datapath(
    input clk,
    input [7:0] instruction,
    input write_enable,
    output [7:0] result
);

wire [1:0] opcode;
wire [1:0] rd;
wire [1:0] rs1;
wire [1:0] rs2;
 
instruction_decoder decoder (
    .instruction(instruction),
    .opcode(opcode),
    .rd(rd),
    .rs1(rs1),
    .rs2(rs2)
);

datapath dp (
    .clk(clk),
    .rs1(rs1),
    .rs2(rs2),
    .opcode(opcode),
    .rd(rd),
    .write_enable(write_enable),
    .result(result)
);

endmodule