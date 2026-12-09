module instruction_memory(
    input [7:0] address,
    output reg [7:0] instruction
);

reg [7:0] memory [0:255];//

integer i;

initial begin
    for (i = 0; i < 256; i = i + 1) begin
        memory[i] = 8'b00000000;
    end
        
    memory[0] = 8'b00000001;
    memory[1] = 8'b00000010;
    memory[2] = 8'b00000011;
    memory[3] = 8'b00000100;
end

always @(*) begin
    instruction = memory[address];
end

endmodule