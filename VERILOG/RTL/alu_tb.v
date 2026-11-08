module tb;

reg [3:0] a;
reg [3:0] b;
reg [2:0] op;

wire [3:0] y;
wire carry;
wire zero;

integer i;

alu uut (
    .a(a),
    .b(b),
    .op(op),
    .y(y),
    .carry(carry),
    .zero(zero)
);

initial begin 
    a <= 0;
    b <= 0;
    op <= 0;

    $dumpfile("alu.vcd");
    $dumpvars(0,tb);

    for (i = 0 ; i < 100; i = i + 1) begin 
        {a,b,op} <= $random;
        #5;
    end
    $finish;
end
endmodule

