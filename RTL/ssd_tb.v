module tb;

reg clk;
reg rst_n;
reg din;

wire detected;

integer i;

ssd uut (
    .clk(clk),
    .rst_n(rst_n),
    .din(din),
    .detected(detected)
);

initial begin
    clk <= 0;
end

always #5 clk <= ~clk;

initial begin 
    rst_n <= 0;
    din <= 0;

    $dumpfile("ssd.vcd");
    $dumpvars(0,tb);

    #7 rst_n <= 1;

    for (i = 0 ; i <100 ; i = i + 1) begin 
        din <= $random;
        #5;
    end
    $finish;
end
endmodule


