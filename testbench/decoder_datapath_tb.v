`timescale 1ns/1ps

module decoder_datapath_tb;

    reg clk;
    reg [7:0] instruction;
    reg write_enable;

    wire [7:0] result;

    decoder_datapath dut (
        .clk(clk),
        .instruction(instruction),
        .write_enable(write_enable),
        .result(result)
    );

    // Clock generation
    initial begin
        clk = 0;
        forever #5 clk = ~clk;
    end

    initial begin

        // Initialize register values
        dut.dp.rf.registers[0] = 8'd5;
        dut.dp.rf.registers[1] = 8'd10;

        // Send ADD R0, R1, R0
        instruction = 8'b00000100;

        write_enable = 0;

        #2;
        write_enable = 1;

        #10;
        write_enable = 0;

        #1;

        $display("Instruction = %b", instruction);
        $display("ALU Result = %d", result);
        $display("R0 after writeback = %d",
                 dut.dp.rf.registers[0]);

        $finish;
    end

endmodule