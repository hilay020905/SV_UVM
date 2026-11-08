module jk (
    input j,
    input k,
    input clk,
    input rst_n,
    output reg q
);

always @(posedge clk or negedge rst_n) begin
    if (!rst_n) begin 
        q <= 0;
    end
    else if (j == 0 && k == 0) begin 
        q <= q;
    end
    else if (j == 0 && k == 1) begin 
        q <= 0;
    end
    else if (j == 1 && k == 0) begin
        q <= 1; 
    end
    else begin 
        q <= ~q;
    end
end

endmodule


