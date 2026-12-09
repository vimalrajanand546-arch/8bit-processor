
module instruction_register_tb;

reg rst, clk, load_enable;
reg [7:0] instruction_in;

wire [7:0] instruction_out;

instruction_register dut (
    .rst(rst),
    .clk(clk),
    .load_enable(load_enable),
    .instruction_in(instruction_in),
    .instruction_out(instruction_out)
);

// Clock generation
initial begin
    clk = 0;
    forever #5 clk = ~clk;
end

// Apply test inputs
initial begin

    rst = 1;
    load_enable = 0;
    instruction_in = 0;

    #12;
    rst = 0;

    // Test 1: Load an instruction
    load_enable = 1;
    instruction_in = 8'b00001010;

    #10;

    // Test 2: Hold previous instruction
    load_enable = 0;
    instruction_in = 8'b11110000;

    #10;

    // Test 3: Load another instruction
    load_enable = 1;
    instruction_in = 8'b10101010;

    #10;

    $finish;
end

// Observe outputs
initial begin
    $monitor("Time=%0t | Reset=%b | Enable=%b | Input=%b | Output=%b",
             $time, rst, load_enable, instruction_in, instruction_out);
end

endmodule
