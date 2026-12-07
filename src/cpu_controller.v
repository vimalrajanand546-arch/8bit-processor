`timescale 1ns/1ps
module cpu_controller(
    input clk,
    input rst,

    output reg [1:0] state,

    output reg memory_read,
    output reg alu_enable,
    output reg register_write
);

localparam FETCH     = 2'b00,
           DECODE    = 2'b01,
           EXECUTE   = 2'b10,
           WRITEBACK = 2'b11;

// State transition logic
always @(posedge clk or posedge rst) begin
    if (rst)
        state <= FETCH;
    else begin
        case(state)
            FETCH:     state <= DECODE;
            DECODE:    state <= EXECUTE;
            EXECUTE:   state <= WRITEBACK;
            WRITEBACK: state <= FETCH;
            default:   state <= FETCH;
        endcase
    end
end

// Control signal generation
always @(*) begin

    memory_read = 0;
    alu_enable = 0;
    register_write = 0;

    case(state)

        FETCH:
            memory_read = 1;

        DECODE: begin
        end

        EXECUTE:
            alu_enable = 1;

        WRITEBACK:
            register_write = 1;

        default: begin
            memory_read = 0;
            alu_enable = 0;
            register_write = 0;
        end

    endcase
end

endmodule
