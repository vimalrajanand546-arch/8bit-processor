module instruction_decoder_tb;
       reg [7:0] instruction;
       wire [1:0] opcode;
       wire [1:0] rd;
       wire [1:0] rs1;
       wire [1:0] rs2;

    instruction_decoder dut (
        .instruction(instruction),
        .opcode(opcode),
        .rd(rd),
        .rs1(rs1),
        .rs2(rs2)
    );

initial begin

    instruction = 8'b00111000;
    #10;

    instruction = 8'b01111000;
    #10;

    instruction = 8'b10111000;
    #10;

    instruction = 8'b11111000;
    #10;

    $finish;
end
initial begin
      $monitor("Time=%0t | Instruction=%b | Opcode=%b | Rd=%b | Rs1=%b | Rs2=%b",
             $time, instruction, opcode, rd, rs1, rs2);
end
endmodule