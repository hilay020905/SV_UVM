module elev (
    input clk,
    input rst_n,
    input [1:0] floor_req,
    output reg up,
    output reg down,
    output reg door_open,
    output reg [1:0] floor
);

localparam s0 = 2'b00;
localparam s1 = 2'b01;
localparam s2 = 2'b10;
localparam s3 = 2'b11;

always @(posedge clk or negedge rst_n) begin 
    case (floor_req) 
        s0: begin
            if (floor == s0) begin
                up <= 0;
                down <= 0;
                door_open <= 1;
                floor <= s0;
            end
            else begin
                up <= 0;
                down <= 1;
                door_open <= 0;
                floor <= s0; 
            end
        end
        s1: begin
            if (floor == s1) begin
                up <= 0;
                down <= 0;
                door_open <= 1;
                floor <= s1;
            end
            else if (floor > s1)  begin
                up <= 0;
                down <= 1;
                door_open <= 0;
                floor <= s1; 
            end
            else begin 
                up <= 1;
                down <= 0;
                door_open <= 0;
                floor <= s1;
            end
        end
        s2: begin
            if (floor == s2) begin
                up <= 0;
                down <= 0;
                door_open <= 1;
                floor <= s2;
            end
            else if (floor > s1)  begin
                up <= 0;
                down <= 1;
                door_open <= 0;
                floor <= s2; 
            end
            else begin 
                up <= 1;
                down <= 0;
                door_open <= 0;
                floor <= s2;
            end
        end
        s3: begin
            if (floor == s3) begin
                up <= 0;
                down <= 0;
                door_open <= 1;
                floor <= s3;
            end
            else if (floor < s3)  begin 
                up <= 1;
                down <= 0;
                door_open <= 0;
                floor <= s3;
            end
        end
    endcase
end
endmodule          
        

