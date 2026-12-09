module program_counter(
    input clk,
    input rst,
    input enable,
    input [1:0] increment,
    output reg [7:0] pc
);

always @(posedge clk or posedge rst) begin
    if (rst)
        pc <= 8'd0;
    else if (enable)
        pc <= pc + increment;
end

endmodule