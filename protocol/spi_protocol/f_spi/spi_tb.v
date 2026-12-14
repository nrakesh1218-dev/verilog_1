module tb_spi_modes;

    reg        clk = 0, reset = 1, start = 0, cpol = 0, cpha = 0;
    reg  [7:0] m_tx = 8'hB2, s_tx = 8'h4D;
    wire [7:0] m_rx, s_rx;
    wire       sclk, mosi, miso, cs_n, valid, done;
    integer    mode;

    spi_master u_master (
        .clk(clk), .reset(reset), .start(start),
        .cpol(cpol), .cpha(cpha), .tx_data(m_tx), .miso(miso),
        .sclk(sclk), .mosi(mosi), .cs_n(cs_n),
        .rx_data(m_rx), .valid(valid)
    );

    spi_slave u_slave (
        .clk(clk), .reset(reset), .cpol(cpol), .cpha(cpha),
        .sclk(sclk), .cs_n(cs_n), .mosi(mosi), .tx_data(s_tx),
        .miso(miso), .rx_data(s_rx), .done(done)
    );

    always #5 clk = ~clk;
    initial begin
        $dumpfile("spi.vcd");
        $dumpvars(0, tb_spi_modes);
    end
    initial begin
        #40 reset = 0;
 for (mode = 0; mode < 4; mode = mode + 1) begin
            {cpol, cpha} = mode;
            #100 start = 1;
            #10  start = 0;
            #1000;
            $display("mode %0d: master got %h, slave got %h", mode, m_rx, s_rx);
        end

        $finish;
    end

endmodule
