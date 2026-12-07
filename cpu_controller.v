`timescale 1ns/1ps
module cpu_controller(
    input clk,rst,
    output reg [1:0]state
);
localparam FETCH = 2'b00,
            DECODE = 2'b01,
            EXECUTE = 2'b10,
            WRITEBACK = 2'B11;

always @(posedge clk or posedge rst) begin
    if(rst) 
         state<=FETCH;
    else begin
        case(state)
             FETCH : state<=DECODE;
             DECODE : state<=EXECUTE;
             EXECUTE: state<=WRITEBACK;
             WRITEBACK : state<=FETCH;
             
             default : state<=FETCH;
    endcase
    end
end
endmodule