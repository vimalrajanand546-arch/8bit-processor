
module program_counter_tb;

reg clk;
reg rst;
reg enable;
reg [1:0] increment;

wire [7:0] pc;

program_counter uut (
    .clk(clk),
    .rst(rst),
    .enable(enable),
    .increment(increment),
    .pc(pc)
);

// Clock generation
always #5 clk = ~clk;

initial begin
    clk = 0;
    rst = 1;
    enable = 0;
    increment = 1;

    #10;
    rst = 0;
    enable = 1;

    // One-byte instruction
    increment = 1;
    #20;

    // Two-byte instruction
    increment = 2;
    #20;

    // Stop PC
    enable = 0;
    #10;

    $finish;
end

initial begin
    $monitor("Time=%0t | Reset=%b | Enable=%b | Increment=%d | PC=%d",
             $time, rst, enable, increment, pc);
end

endmodule
