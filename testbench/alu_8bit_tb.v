`timescale 1ns/1ps
module alu_8bit_tb;
    reg [7:0]a;
    reg [7:0]b;
    reg [1:0] sel;
    wire [7:0] y;

    alu_8bit dut(
        .a(a), .b(b) , .sel(sel) , .y(y)
    );
initial begin
    $dumpfile("alu_8bit.vcd");
    $dumpvars(0, alu_8bit_tb);
    
    $monitor("time : %0t | a = %d | b = %d | sel = %d | y = %d ."
    ,$time, a,b,sel,y);
        a = 8'd10;
        b = 8'd5;

        sel = 2'b00; // ADD
        #10;

        sel = 2'b01; // SUB
        #10;

        sel = 2'b10; // AND
        #10;

        sel = 2'b11; // OR
        #10;
    
    $finish;
    
end
    
endmodule