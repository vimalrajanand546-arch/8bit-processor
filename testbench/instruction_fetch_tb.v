`timescale 1ns/1ps

module instruction_fetch_tb;

    reg clk;
    reg rst;
    reg pc_enable;
    reg ir_load;

    wire [7:0] pc_value;
    wire [7:0] instruction;

    instruction_fetch dut (
        .clk(clk),
        .rst(rst),
        .pc_enable(pc_enable),
        .ir_load(ir_load),
        .pc_value(pc_value),
        .instruction(instruction)
    );

    // Clock generation
    initial begin
        clk = 0;
        forever #5 clk = ~clk;
    end

    initial begin

        rst = 1;
        pc_enable = 0;
        ir_load = 0;

        #10;
        rst = 0;

        // Load test instructions into memory
        dut.imem.memory[0] = 8'b00000100;
        dut.imem.memory[1] = 8'b01000100;

        // Fetch instruction at address 0
        ir_load = 1;

        #10;
        ir_load = 0;

        $display("PC = %d | Instruction = %b",
                 pc_value, instruction);

        // Move PC to address 1
        pc_enable = 1;

        #10;
        pc_enable = 0;

        // Fetch instruction at address 1
        ir_load = 1;

        #10;
        ir_load = 0;

        $display("PC = %d | Instruction = %b",
                 pc_value, instruction);

        $finish;
    end

endmodule