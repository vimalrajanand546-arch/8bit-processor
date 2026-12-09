
`timescale 1ns/1ps

module datapath_tb;

    reg clk;
    reg [1:0] rs1;
    reg [1:0] rs2;
    reg [1:0] opcode;
    reg [1:0] rd;
    reg write_enable;

    wire [7:0] result;

    datapath dut (
        .clk(clk),
        .rs1(rs1),
        .rs2(rs2),
        .opcode(opcode),
        .rd(rd),
        .write_enable(write_enable),
        .result(result)
    );

    // Clock generation
    initial begin
        clk = 0;
        forever #5 clk = ~clk;
    end

    initial begin
        // Initialize registers for simulation
        dut.rf.registers[0] = 8'd5;
        dut.rf.registers[1] = 8'd10;

        rs1 = 2'b01;
        rs2 = 2'b00;
        rd = 2'b00;
        opcode = 2'b00;

        write_enable = 0;

        #2;
        write_enable = 1;

        #10;
        write_enable = 0;

        $display("ALU Result = %d", result);
        $display("R0 after writeback = %d",
                 dut.rf.registers[0]);

        $finish;
    end

endmodule
