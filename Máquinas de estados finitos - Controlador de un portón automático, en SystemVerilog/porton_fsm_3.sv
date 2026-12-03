module porton_fsm_smart (
    input logic clk, input logic rst, input logic button,
    input logic [1:0] posicion,
    output logic abrir, output logic cerrar, output logic pausa,
    output logic abierto, output logic cerrado
);

  typedef enum logic [2:0] {  
    S0, //cerrado
    S1, //abriendo
    S2, //abriendo con pausa
    S3, //abierto
    S4, //cerrando
    S5 //cerrando con pausa
  } state_t;

  state_t current_state, next_state;

  always_ff @(posedge clk or posedge rst) begin 
    if (rst)
      current_state <= S0;
    else
      current_state <= next_state;
  end

  always_comb begin
    next_state = current_state;
    unique case (current_state)
    S0: if (button) next_state = S1;
    S1: if (button) next_state = S2;
      else if (posicion==2'b11) next_state = S3;
    S2: if (button) next_state = S4;
      else if (posicion == 2'b11) next_state = S3;
    S3: if (button) next_state = S4;
    S4: if (button) next_state = S5;
      else if (posicion==2'b00) next_state = S0;
    S5: if (button) next_state = S1;
      else if (posicion==2'b00) next_state = S0;
    default: next_state = S0;
    endcase
  end

  always_comb begin
    unique case (current_state)
      S0: begin
        assign cerrado = 1'b1;
        assign abrir = 1'b0;
        assign abierto = 1'b0;
        assign cerrar = 1'b0;
        assign pausa = 1'b0;
      end
      S1: begin
        assign cerrado = 1'b0;
        assign abrir = 1'b1;
        assign abierto = 1'b0;
        assign cerrar = 1'b0;
        assign pausa = 1'b0;
      end
      S2: begin
        assign cerrado = 1'b0;
        assign abrir = 1'b0;
        assign abierto = 1'b0;
        assign cerrar = 1'b0;
        assign pausa = 1'b1;
      end
      S3: begin
        assign cerrado = 1'b0;
        assign abrir = 1'b0;
        assign abierto = 1'b1;
        assign cerrar = 1'b0;
        assign pausa = 1'b0;
      end
      S4: begin
        assign cerrado = 1'b0;
        assign abrir = 1'b0;
        assign abierto = 1'b0;
        assign cerrar = 1'b1;
        assign pausa = 1'b0;
      end
      S5: begin
        assign cerrado = 1'b0;
        assign abrir = 1'b0;
        assign abierto = 1'b0;
        assign cerrar = 1'b0;
        assign pausa = 1'b1;
      end
      default: begin
        assign cerrado = 1'b0;
        assign abrir = 1'b0;
        assign cerrado = 1'b0;
        assign abierto = 1'b0;
        assign cerrar = 1'b0;
        assign pausa = 1'b0;
      end
    endcase
  end
endmodule
