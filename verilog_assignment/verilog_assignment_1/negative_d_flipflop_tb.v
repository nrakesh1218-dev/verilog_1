module dff_negedge_rst_tb;
  reg clk,rst,d;
  wire q;
  
  dff_negedge_rst dut(
    .clk(clk),
    .rst(rst),.d(d),.q(q)
  );
  
  initial begin
    $dumpfile("dff_negedge_rst.vcd");
    $dumpvars(0,dff_negedge_rst_tb);
  end
  
  initial clk=0;
  always #5 clk=~clk;
  
  initial begin
    $monitor("Time=%0t,clk=%b,rst=%b,d=%b,q=%b",$time,clk,rst,d,q);
    rst=1;d=0;#10;
    rst=0;d=0;#10;
    rst=0;d=1;#10;
    $finish;
  end
endmodule
