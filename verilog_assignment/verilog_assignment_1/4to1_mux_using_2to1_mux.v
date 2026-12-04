module mux4to1 (
    input [3:0]i,    
    input [1:0]s,   
    output y
);
     wire y0, y1;

    mux2to1_gate M0 (.i0(i[0]), .i1(i[1]), .s(s[0]), .y(y0));
    mux2to1_gate M1 (.i0(i[2]), .i1(i[3]), .s(s[0]), .y(y1));
    mux2to1_gate M2 (.i0(y0),   .i1(y1),   .s(s[1]), .y(y));
endmodule
