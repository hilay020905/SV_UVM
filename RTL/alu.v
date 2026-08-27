module alu (
    input [3:0] a,
    input [3:0] b,
    input [2:0] op,
    output reg [3:0] y,
    output reg carry,
    output reg zero
);

always @(*) begin

    // Default values
    y = 4'b0000;
    carry = 1'b0;

    case (op)

        3'b000: begin
            {carry, y} = a + b;
        end

        3'b001: begin
            y = a - b;
            carry = (a < b);       // borrow
        end

        3'b010: begin
            y = a & b;
        end

        3'b011: begin
            y = a | b;
        end

        3'b100: begin
            y = a ^ b;
        end

        3'b101: begin
            y = ~a;
        end

        3'b110: begin
            y = a << 1;
        end

        3'b111: begin
            y = a >> 1;
        end

    endcase

    // Check the CURRENT result
    zero = (y == 4'b0000);

end

endmodule