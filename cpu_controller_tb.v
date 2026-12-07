module cpu_controller_tb;

reg clk, rst;
wire [1:0] state;

cpu_controller uut(
    .clk(clk),
    .rst(rst),
    .state(state)
);

// Clock generation
initial begin
    clk = 0;
    forever #5 clk = ~clk;
end

initial begin
    $dumpfile("cpu_controller.vcd");
    $dumpvars(0, cpu_controller_tb);

    $monitor("Time=%0t | State=%b", $time, state);

    rst = 1;
    #12;
    rst = 0;

    #50;
    $finish;
end

endmodule