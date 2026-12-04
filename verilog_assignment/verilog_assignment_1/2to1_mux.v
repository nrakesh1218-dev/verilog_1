module mux_gatelevel(
  input sel,in1,in2,
  output out
);
   wire s,w0,w1;

  not g1 (s,sel);
  and g2 (w0,in1,s);
  and g3 (w1,in2,sel);
  or  g4 (y,w0,w1);
endmodule
