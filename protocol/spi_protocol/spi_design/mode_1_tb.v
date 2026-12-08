
module tb_spi_master_mode1;
reg clk;
reg rst;
reg start;
reg miso;
reg [7:0] data_in;
reg [7:0] slave_data;
wire mosi;
wire sclk;
wire cs;
wire [7:0] data_out;
wire done;
integer i;

spi_master_mode1 uut (
  .clk(clk),
  .rst(rst),
  .start(start),
  .data_in(data_in),
  .miso(miso),
  .mosi(mosi),
  .sclk(sclk),
  .cs(cs),
  .data_out(data_out),
  .done(done)
);

initial begin
   clk = 0;
   forever #5 clk = ~clk;
end

initial begin
   $dumpfile("spi.vcd");
   $dumpvars(0, tb_spi_master_mode1);
   $monitor("Time=%0t | clk=%b | rst=%b | start=%b | state=%b | cs=%b | sclk=%b | MOSI=%b | MISO=%b | TX=%b | RX=%b | edge_count=%0d | bit_count=%d | DATA_OUT=%b | DONE=%b",
$time, clk, rst, start, uut.state, cs, sclk, mosi, miso, uut.tx_reg, uut.rx_reg, uut.edge_count, uut.bit_count, data_out, done);

   rst = 1;
   start = 0;
   miso = 0;
   data_in = 8'b10110010;
   slave_data = 8'b10110010;

   #20;
   rst = 0;
   #10;
   start = 1;
   #10;
   start = 0;

   wait(cs == 0);
   miso = slave_data[7];

   for(i = 6; i >= 0; i = i - 1) begin
        @(negedge sclk);
        miso = slave_data[i];
    end

    wait(done == 1);
    #10;

    $display("------------------------------");
    $display("SPI MASTER MODE 1");
    $display("Transmit Data = %b", data_in);
    $display("Received Data = %b", data_out);
    $display("Transfer Done = %b", done);
    $display("------------------------------");

    #20;
    $finish;
end

endmodule


