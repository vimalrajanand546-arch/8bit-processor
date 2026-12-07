
module register_file_tb;

reg clk;
reg write_enable;
reg [1:0] write_address;
reg [7:0] write_data;

reg [1:0] read_address_a;
reg [1:0] read_address_b;

wire [7:0] read_data_a;
wire [7:0] read_data_b;

// Instantiate register file
register_file uut (
    .clk(clk),
    .write_enable(write_enable),
    .write_address(write_address),
    .write_data(write_data),
    .read_address_a(read_address_a),
    .read_address_b(read_address_b),
    .read_data_a(read_data_a),
    .read_data_b(read_data_b)
);

// Clock generation
always #5 clk = ~clk;

initial begin

    clk = 0;
    write_enable = 0;
    write_address = 0;
    write_data = 0;
    read_address_a = 0;
    read_address_b = 0;

    // Write 15 into R0
    #10;
    write_enable = 1;
    write_address = 2'b00;
    write_data = 8'd15;

    // Write 25 into R1
    #10;
    write_address = 2'b01;
    write_data = 8'd25;

    // Write 35 into R2
    #10;
    write_address = 2'b10;
    write_data = 8'd35;

    // Write 45 into R3
    #10;
    write_address = 2'b11;
    write_data = 8'd45;

    // Stop writing
    #10;
    write_enable = 0;

    // Read R0 and R1 simultaneously
    read_address_a = 2'b00;
    read_address_b = 2'b01;

    #10;

    $display("Read A = %d", read_data_a);
    $display("Read B = %d", read_data_b);

    // Read R2 and R3 simultaneously
    read_address_a = 2'b10;
    read_address_b = 2'b11;

    #10;

    $display("Read A = %d", read_data_a);
    $display("Read B = %d", read_data_b);

    $finish;

end

endmodule
