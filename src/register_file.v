



module register_file(
    input clk,
    input rst,
    input write_enable,//enables writing of data
    input [1:0] write_address,//[1:0]--> 2 bits for selecting 4 registers(00,01,10,11)
    input [7:0] write_data,//enables writing in each register

    input [1:0] read_address_a,
    input [1:0] read_address_b,
      //here the read_address_a and read_address_b 
    //enables the selection of two different operands.
    

    output reg [7:0] read_data_a,
    output reg [7:0] read_data_b
     //likewise,here the read_data_a and read_data_b 
    //enables the retrival of the  operands which are 
    // selected by the read_address_a and read_address_b.
);

// Four 8-bit registers, , [7:0]--> 8 bits, [0:3]--> 4 registers 
reg [7:0] registers [0:3];

// Write operation
always @(posedge clk) begin
      if (rst) begin
        registers[0] <= 8'b0;
        registers[1] <= 8'b0;
        registers[2] <= 8'b0;
        registers[3] <= 8'b0;
    end
    else if (write_enable)
        registers[write_address] <= write_data;
end

// Read operation
always @(*) begin
    read_data_a = registers[read_address_a];
    read_data_b = registers[read_address_b];
end

endmodule
