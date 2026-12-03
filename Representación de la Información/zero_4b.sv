module zero_4b (
    input logic [3:0] dato,
    output logic zero
);
  assign zero = ~(dato[3] | dato[2] | dato[1] | dato[0]);
endmodule
