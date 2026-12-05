module tb_simple;

    reg  clk, rst, din;
    wire dout;

    seq_detector_1011 dut (.clk(clk), .rst(rst), .din(din), .dout(dout));

    
    initial clk = 0;
    always #5 clk = ~clk;

    initial begin
        $dumpfile("tb_simple.vcd");
        $dumpvars(0, tb_simple);
        $monitor("time=%0t rst=%b din=%b dout=%b", $time, rst, din, dout);

     
        rst = 1; din = 0;
        #12 rst = 0;

        
        #10 din = 1;
        #10 din = 0;
        #10 din = 1;
        #10 din = 1;   
        #10 din = 0;
        #10 din = 1;
        #10 din = 1;   
        #10 din = 0;
        #10 din = 0;

        #20 $finish;
    end

endmodule
