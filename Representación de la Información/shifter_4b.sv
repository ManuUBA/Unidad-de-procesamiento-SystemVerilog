module shifter_4b (
    input logic [3:0] dato,
    input logic aritmetico,
    output logic [3:0] resultado,
    output logic negativo, zero
);
  
  logic neg_calc;
  logic zero_calc;
  logic msb;

  assign msb = aritmetico ? dato[3] : 1'b0;
  
  assign resultado = {msb, dato[3:1]};

  negativo_4b u_neg (
      .dato(resultado),
      .negativo(neg_calc)
  );

  zero_4b u_zero (
      .dato(resultado),
      .zero(zero_calc)
  );

  assign negativo = aritmetico ? neg_calc  : 1'b0;
  assign zero     = aritmetico ? zero_calc : 1'b0;

endmodule
