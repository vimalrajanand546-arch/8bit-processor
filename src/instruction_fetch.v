module instruction_fetch(
    input clk,
    input rst,
    input pc_enable,
    input ir_load,

    output [7:0] pc_value,
    output [7:0] instruction
);
wire [7:0] memory_instruction;
program_counter pc (
    .clk(clk),
    .rst(rst),
    .enable(pc_enable),
    .increment(2'b01),
    .pc(pc_value)
);
instruction_memory imem (
    .address(pc_value),
    .instruction(memory_instruction)
);
instruction_register ir(
    .clk(clk),
    .rst(rst),
    .load_enable(ir_load),
    .instruction_in(memory_instruction),
    .instruction_out(instruction)  
);
endmodule