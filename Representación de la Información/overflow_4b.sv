module overflow_4b (
    input logic [3:0] a, b, sum,
    output logic overflow
);

  logic detector;
  assign detector = (a[3] & b[3] & ~sum[3]) | (~a[3] & ~b[3] & sum[3]);
  assign overflow = detector; 
endmodule
