module tb_seq_det_1010_moore;

    reg  clk, rst, x;
    wire detect;

    seq_det_1010_moore dut (.clk(clk), .rst(rst), .x(x), .detect(detect));

   
    initial clk = 0;
    always #5 clk = ~clk;

    initial begin
        $dumpfile("seq_det.vcd");
        $dumpvars(0, tb_seq_det_1010_moore);

        rst = 1; x = 0;
        #12 rst = 0;          

       
        x = 1; #10;          
        x = 0; #10;           
        x = 1; #10;           
        x = 0; #10;          
        x = 1; #10;           
        x = 0; #10;         
        x = 0; #10;          
        x = 1; #10;          
        x = 0; #10;          
        x = 1; #10;          
        x = 0; #10;          
        x = 0; #10;         

        $finish;
    end

    initial
        $monitor("time=%0t  x=%b  state=%0d  detect=%b", $time, x, dut.state, detect);

endmodule
