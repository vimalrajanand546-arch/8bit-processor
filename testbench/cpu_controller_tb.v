
module cpu_controller_tb;

reg clk;
reg rst;

wire [1:0] state;
wire memory_read;
wire alu_enable;
wire register_write;

// Instantiate the controller
cpu_controller uut (
    .clk(clk),
    .rst(rst),
    .state(state),
    .memory_read(memory_read),
    .alu_enable(alu_enable),
    .register_write(register_write)
);

// Clock generation
always #5 clk = ~clk;

// Test sequence
initial begin

    clk = 0;
    rst = 1;

    #12;
    rst = 0;

    #60;
    $finish;

end

// Display outputs
initial begin
    $monitor("Time=%0t | State=%b | MEM_READ=%b | ALU=%b | REG_WRITE=%b",
             $time, state, memory_read, alu_enable, register_write);
end

endmodule
