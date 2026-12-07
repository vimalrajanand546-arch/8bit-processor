
module program_counter_tb;

reg clk;
reg rst;
reg enable;

wire [7:0] pc;

program_counter uut (
    .clk(clk),
    .rst(rst),
    .enable(enable),
    .pc(pc)
);

always #5 clk = ~clk;

initial begin

    clk = 0;
    rst = 1;
    enable = 0;

    #10;
    rst = 0;
    enable = 1;

    #40;
    enable = 0;

    #20;
    enable = 1;

    #20;
    $finish;

end

initial begin
    $monitor("Time=%0t | Reset=%b | Enable=%b | PC=%d",
             $time, rst, enable, pc);
end

endmodule
