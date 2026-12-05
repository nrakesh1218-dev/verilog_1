module seq_detector_1011 (
    input  wire clk,
    input  wire rst,   
    input  wire din,
    output reg  dout
parameter [2:0] S0 = 2'd0,
               S1 = 2'd1,
               S2 = 2'd2,
               S3 = 2'd3;

    reg [1:0] state, next_state;

   
    always @(posedge clk) begin
        if (rst) state <= S0;
        else     state <= next_state;
    end

    
    always @(*) begin
        next_state = state;
        dout       = 1'b0;
        case (state)
            S0: next_state = din ? S1 : S0;
            S1: next_state = din ? S1 : S2;
            S2: next_state = din ? S3 : S0;
            S3: begin
                if (din) begin
                    next_state = S1;
                    dout       = 1'b1;   
                end else begin
                    next_state = S2;
                end
            end
            default: next_state = S0;
        endcase
    end
endmodule
