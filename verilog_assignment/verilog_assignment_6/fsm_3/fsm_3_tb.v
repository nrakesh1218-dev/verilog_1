module tb_vending_simple;

    reg  clk, rst, I, J;
    wire X, Y;

    vending_machine dut (.clk(clk), .rst(rst), .I(I), .J(J), .X(X), .Y(Y));
   
    initial clk = 0;
    always #5 clk = ~clk;

    initial begin
        $dumpfile("tb_vending_simple.vcd");
        $dumpvars(0, tb_vending_simple);
        $monitor("time=%0t rst=%b IJ=%b%b X=%b Y=%b", $time, rst, I, J, X, Y);

        rst = 1; I = 0; J = 0;
        #12 rst = 0;

        #10 I = 0; J = 1;   
        #10 I = 0; J = 0;   
        #10 I = 0; J = 1;   
        #10 I = 0; J = 0;
        #10 I = 0; J = 1;   
        #10 I = 0; J = 0;
       
        #10 I = 0; J = 1;
        #10 I = 0; J = 0;
        #10 I = 1; J = 0;   
        #10 I = 0; J = 0;
        
        #10 I = 1; J = 0;
        #10 I = 0; J = 0;
        #10 I = 0; J = 1;   
        #10 I = 0; J = 0;

        #10 I = 1; J = 0;
        #10 I = 0; J = 0;
        #10 I = 1; J = 0;   
        #10 I = 0; J = 0;
        
        #10 I = 1; J = 1;
        #10 I = 0; J = 0;

        #30 $finish;
    end

endmodule
