module tb;

reg clk;
reg rst_n;
reg [1:0] floor_req;

wire up;
wire down;
wire door_open;
wire [1:0] floor;

integer i;

elev uut (
    .clk(clk),
    .rst_n(rst_n),
    .floor_req(floor_req),
    .up(up),
    .down(down),
    .door_open(door_open),
    .floor(floor)
);

initial begin
    clk <= 0;
end

always #5 clk = ~clk;

initial begin 
    rst_n <= 0;
    floor_req <= 2'b00;

    $dumpfile("elev.vcd");
    $dumpvars(0,tb);

    #7 rst_n <= 1;

    for (i = 0 ; i < 10 ; i = i + 1) begin 
        floor_req <= $random; 
        #5;
    end
    $finish;
end
endmodule