`timescale 1ns/1ps

module processor_tb;

    reg clk;
    reg rst;

    processor dut (
        .clk(clk),
        .rst(rst)
    );

    // Clock generation
    initial begin
        clk = 0;
        forever #5 clk = ~clk;
    end

    initial begin
        
    $dumpfile("processor.vcd");
    $dumpvars(0, processor_tb);

    rst = 1;

        rst = 1;

        // Initialize register values
        dut.dp.rf.registers[0] = 8'd5;
        dut.dp.rf.registers[1] = 8'd10;

        // Load our program into instruction memory
        dut.fetch.imem.memory[0] = 8'b00000100;
        dut.fetch.imem.memory[1] = 8'b00010100;
        dut.fetch.imem.memory[2] = 8'b01000100;
        dut.fetch.imem.memory[3] = 8'b10000100;
        dut.fetch.imem.memory[4] = 8'b11000100;
        #12;
        rst = 0;

        // Allow the processor to execute three instructions
        repeat (20)
            @(posedge clk);

        #1;

        $display("--------------------------------");
        $display("       PROCESSOR RESULTS        ");
        $display("--------------------------------");

        $display("PC = %d", dut.pc_value);
        $display("Instruction = %b", dut.instruction);

        $display("R0 = %d", dut.dp.rf.registers[0]);
        $display("R1 = %d", dut.dp.rf.registers[1]);

        $display("--------------------------------");

        $finish;
    end

endmodule