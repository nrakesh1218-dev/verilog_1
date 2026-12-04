
module half_sub (
    input  a,b,
    output diff,borr
);
    assign diff = a ^ b;
    assign borr = ~a & b;
endmodule


module full_sub (
    input  a, b, bin,
    output diff, bout
);
     wire d1, b1, b2;

    half_sub HS1 (.a(a),  .b(b),   .diff(d1),   .borr(b1));
    half_sub HS2 (.a(d1), .b(bin), .diff(diff), .borr(b2));

     assign bout = b1 | b2;
endmodule
