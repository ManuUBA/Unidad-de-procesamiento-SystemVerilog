module contador_posicion (
    input logic clk, input logic rst,
    input logic subir, input logic bajar,
    output logic [1:0] posicion
);
  
  always_ff @(posedge clk) begin
    if (rst)
      posicion <= 2'b00;
    else if (subir & ~(posicion==2'b11))
      posicion <= posicion +2'b01;
    else if (bajar & ~(posicion==2'b00))
      posicion <= posicion -2'b01;
end

endmodule
