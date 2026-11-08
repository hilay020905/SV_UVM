module ssd (
    input clk,
    input rst_n,
    input din,
    output reg detected
);

// local param 

localparam s0 = 2'b00;
localparam s1 = 2'b01;
localparam s2 = 2'b10;
localparam s3 = 2'b11;

reg [1:0] current_state;
reg [1:0] next_state;

always @(posedge clk or negedge rst_n) begin
    if (!rst_n) begin 
        current_state <= s0;
    end
    else begin
        current_state <= next_state;
    end
end

always @(*) begin 
    next_state = s0;
    case (current_state)  
        s0: begin 
            if (din) begin
                next_state = s1; 
            end
            else begin 
                next_state = s0;
            end
        end
        s1: begin 
            if (din) begin 
                next_state = s1;
            end
            else begin 
                next_state = s2;
            end
        end
        s2: begin 
            if (din) begin 
                next_state = s3;
            end 
            else begin 
                next_state = s0;
            end
        end
        s3: begin 
            if (din) begin 
                next_state = s1;
            end
            else begin 
                next_state = s2;
            end
        end
    endcase
end


always @(*) begin
    if (current_state == s3) begin
        detected = 1;
    end
    else begin 
        detected = 0; 
    end
end
endmodule


