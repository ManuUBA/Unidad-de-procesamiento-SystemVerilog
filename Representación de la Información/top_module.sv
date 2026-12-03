module top_module (
    input logic [3:0] a, b,
    output logic [3:0] sum,
    output logic overflow
);
  sumador_4b fa0 (
    .a(a),
    .b(b),
    .cin(1'b0),
    .sum(sum),
    .cout()
  );
  
  overflow_4b fo0 (
      .a(a),
      .b(b),
      .sum(sum),
      .overflow(overflow)
  );

  endmodule
