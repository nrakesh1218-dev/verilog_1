module spi_master #(
    parameter CLK_DIV = 4
)(
    input        clk,
    input        reset,
    input        start,
    input  [7:0] tx_data,
    input        miso,
    input cpol,
    input cpha,
    output reg   sclk,
    output       mosi,
    output       cs_n,
    output [7:0] rx_data,
    output       valid
);

    localparam idle  = 3'd0, setup = 3'd1, lead = 3'd2,
               trail = 3'd3, hold  = 3'd4, done = 3'd5;

    reg [2:0] state, next;
    reg [2:0] bit_count;
    reg [7:0] clk_count;
    reg [7:0] tx_shift, rx_shift;

    wire tick, busy, lead_en, trail_en, shift_en, sample_en;

    always @(posedge clk) begin
        if (reset) state <= idle;
        else       state <= next;
    end
  always @(posedge clk) begin
        if (reset || state == idle) bit_count <= 3'd0;
        else if (trail_en)          bit_count <= bit_count + 1;
    end

    always @(*) begin
        case (state)
            idle:  next = start ? setup : idle;
            setup: next = tick ? lead : setup;
            lead:  next = tick ? trail : lead;
            trail: begin
                next = trail;
                if (tick)
                    next = (bit_count == 3'd7) ? hold : lead;
            end
            hold:  next = tick ? done : hold;
            done:  next = idle;
            default: next = idle;
        endcase
    end
    assign valid    = (state == done);
    assign busy     = (state != idle);
    assign lead_en  = (state == lead)  && tick;
    assign trail_en = (state == trail) && tick;
    assign sample_en = cpha ? trail_en : lead_en;
    assign shift_en  = cpha ? (lead_en && bit_count != 3'd0) : trail_en;
    always@(posedge clk)begin
                    if(reset||!busy||tick)
                    clk_count<=8'd0;
            else
                    clk_count<=clk_count+1;
    end

    always@(posedge clk)begin
            if(reset|| !busy)
                    sclk<=cpol;
            else if (lead_en||trail_en)
                    sclk<=~sclk;
    end

    always@(posedge clk)begin
            if(reset)
                    tx_shift<=8'd0;
            else if (start && !busy)
                    tx_shift <= tx_data;
            else if (shift_en)
                    tx_shift<={tx_shift[6:0],1'b0};
    end

    always@(posedge clk)begin
            if(reset)
                    rx_shift<=8'd0;
            else if (sample_en)
                    rx_shift<={rx_shift[6:0],miso};
    end
             assign tick = (clk_count == CLK_DIV-1);
      reg started;
    always @(posedge clk) begin
        if (reset || !busy) started <= 1'b0;
        else if (lead_en)   started <= 1'b1;
    end

    assign mosi    = (cpha && !started) ? 1'b0 : tx_shift[7];
    assign cs_n=!busy||valid;
    assign rx_data=rx_shift;

endmodule
module spi_slave(
        input clk,
        input reset,
        input sclk,
        input cs_n,
        input mosi,
        input cpol,
        input cpha,
        input [7:0]tx_data,
        output miso,
        output [7:0]rx_data,
        output reg done
);
wire sck=sclk^cpol^cpha;
reg[2:0]bit_count,tx_count;
reg[7:0]rx_shift;

    always @(posedge sck or posedge reset) begin
        if (reset)
            rx_shift <= 8'd0;
        else if (!cs_n)
            rx_shift <= {rx_shift[6:0], mosi};
    end

    always @(posedge sck or posedge cs_n) begin
        if (cs_n) begin
            bit_count <= 3'd0;
            done      <= 1'b0;
        end else begin
            bit_count <= bit_count + 1;
            done      <= (bit_count == 3'd7);
        end
    end
  always @(negedge sck or posedge cs_n) begin
        if (cs_n) tx_count <= 3'd0;
        else      tx_count <= bit_count;
    end

    assign miso    = cs_n ? 1'b0 : tx_data[3'd7 - tx_count];
    assign rx_data = rx_shift;

endmodule
