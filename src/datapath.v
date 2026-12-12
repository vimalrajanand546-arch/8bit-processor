
module datapath(
    input clk,
    input rst,
    input [1:0] rs1,
    input [1:0] rs2,
    input [1:0] opcode,

    input [1:0] rd,

    input write_enable,
    

    output [7:0] result
);
wire [7:0] read_data_a;
wire [7:0] read_data_b;

register_file rf ( //connecting register bank
    .clk(clk),
    .rst(rst),
    .write_enable(write_enable),
    .write_address(rd),
    .write_data(result),

    .read_address_a(rs1),
    .read_address_b(rs2),

    .read_data_a(read_data_a),
    .read_data_b(read_data_b)
);

alu_8bit alu ( //connecting alu 
    .a(read_data_a),
    .b(read_data_b),
    .sel(opcode),
    .y(result)
);


endmodule
