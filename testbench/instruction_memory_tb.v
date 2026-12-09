
module instruction_memory_tb;

reg [7:0] address;
wire [7:0] instruction;

instruction_memory uut (
    .address(address),
    .instruction(instruction)
);

initial begin

    address = 0;
    #10;

    address = 1;
    #10;

    address = 2;
    #10;

    address = 3;
    #10;

    $finish;

end

initial begin
    $monitor("Time=%0t | Address=%d | Instruction=%b",
             $time, address, instruction);
end

endmodule
