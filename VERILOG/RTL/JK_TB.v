module tb;

reg clk;
reg rst_n;
reg j;
reg k;

wire q;

integer i;

jk uut (
    .clk(clk),
    .rst_n(rst_n),
    .j(j),
    .k(k),
    .q(q)
);

initial begin 
    clk <= 0;
end

always #5 clk = ~ clk;

initial begin 
    j <= 0;
    k <= 0;
    rst_n <= 0;

    $dumpfile("jkff.vcd");
    $dumpvars(0,tb);

    #7 rst_n <= 1;

    for (i = 0; i <= 15 ; i = i +1) begin 
        {j,k} = $random;
        #5;
    end
    $finish;
end
endmodule