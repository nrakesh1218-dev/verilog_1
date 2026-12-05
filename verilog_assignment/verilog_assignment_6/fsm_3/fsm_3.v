module vending_machine (
    input  wire clk,
    input  wire rst,     
    input  wire I,
    input  wire J,
    output reg  X,
    output reg  Y
);
    parameter [1:0]S0 = 2'd0,   
               S1 = 2'd1,   
               S2 = 2'd2;   

    reg [1:0] state, next_state;
 
    always @(posedge clk) begin
        if (rst) state <= S0;
        else     state <= next_state;
    end
    
    always @(*) begin
        next_state = state;
        X = 1'b0;
        Y = 1'b0;

        case (state)
            S0: begin
                case ({I, J})
                    2'b01:   next_state = S1;   
                    2'b10:   next_state = S2;   
                    default: next_state = S0;  
                endcase
            end

            S1: begin
                case ({I, J})
                    2'b01: next_state = S2;     
                    2'b10: begin                
                        next_state = S0;
                        X = 1'b1;
                    end
                    default: next_state = S1;
                endcase
            end

            S2: begin
                case ({I, J})
                    2'b01: begin                
                        next_state = S0;
                        X = 1'b1;
                    end
                    2'b10: begin               
                        next_state = S0;
                        X = 1'b1;
                        Y = 1'b1;              
                    end
                    default: next_state = S2;
                endcase
            end

            default: next_state = S0;
        endcase
    end

endmodule
