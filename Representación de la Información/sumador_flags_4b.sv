module sumador_flags_4b (
    input logic [3:0] a, b,
    output logic [3:0] sum,
    output logic overflow, carry, negativo, zero
);

  sumador_4b u_sum (
      .a(a),
      .b(b),
      .cin(1'b0),
      .sum(sum),
      .cout(carry)
  );

  overflow_4b u_ovf (
      .a(a),
      .b(b),
      .sum(sum),
      .overflow(overflow)
  );

  negativo_4b u_neg (
      .dato(sum),
      .negativo(negativo)
  );

  zero_4b u_zero (
      .dato(sum),
      .zero(zero)
  );

endmodule
