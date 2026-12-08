module spi_master_mode1(
  input clk,
  input rst,
  input start,
  input [7:0] data_in,
  input miso,
  output reg mosi,
  output reg sclk,
  output reg cs,
  output reg [7:0] data_out,
  output reg done
);
parameter IDLE = 2'b00,
          LOAD = 2'b01,
          TRANSFER = 2'b10,
          DONE = 2'b11;
reg [1:0] state;
reg [1:0] edge_count;
reg [3:0] bit_count;
reg [7:0] tx_reg;
reg [7:0] rx_reg;
always @(posedge clk or posedge rst) begin
  if (rst) begin
      state <= IDLE;
      sclk <= 0;
      cs <= 1;
      mosi <= 0;
      data_out <= 0;
      done <= 0;
      bit_count <= 0;
      edge_count <= 0;
      tx_reg <= 0;
      rx_reg <= 0;
    end
   else begin
      case(state)
         IDLE: begin
            sclk <= 0;
            cs <= 1;
            done <= 0;
       if(start)
            state <= LOAD;
       end
          LOAD: begin
            tx_reg <= data_in;
            rx_reg <= 0;
            bit_count <= 0;
            edge_count <= 0;
            mosi <= data_in[7];
            cs <= 0;
             state <= TRANSFER;
       end
          TRANSFER: begin
             if(edge_count == 0) begin
                 sclk <= 1;
                  rx_reg <= {rx_reg[6:0], miso};
                  bit_count <= bit_count + 1;
                  edge_count <= 1;
             if(bit_count == 7) begin
                  data_out <= {rx_reg[6:0], miso};
                  state <= DONE;
              end
        end
               else begin
                   sclk <= 0;
                   tx_reg <= {tx_reg[6:0], 1'b0};
                   mosi <= tx_reg[6];
                   edge_count <= 0;
                end
        end
            DONE: begin
                    cs <= 1;
                    sclk <= 0;
                    done <= 1;
                    state <= IDLE;
        end
              default: state <= IDLE;
           endcase
        end
    end
endmodule

