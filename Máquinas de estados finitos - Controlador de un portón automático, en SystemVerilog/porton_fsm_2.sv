module porton_fsm_long (
    input logic clk, input logic rst, input logic button,
    input logic [1:0] posicion,
    output logic subir, output logic bajar,
    output logic abierto, output logic cerrado
);

  typedef enum logic [1:0] {  
    S0,
    S1,
    S2,
    S3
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
    S1: if (posicion==2'b11) next_state = S2;
    S2: if (button) next_state = S3;
    S3: if (posicion==2'b00) next_state = S0;
    default: next_state = S0;
    endcase
  end

  always_comb begin
    unique case (current_state)
      S0: begin
        assign cerrado = 1'b1;
        assign subir = 1'b0;
        assign abierto = 1'b0;
        assign bajar = 1'b0;
      end
      S1: begin
        assign cerrado = 1'b0;
        assign subir = 1'b1;
        assign abierto = 1'b0;
        assign bajar = 1'b0;
      end
      S2: begin
        assign cerrado = 1'b0;
        assign subir = 1'b0;
        assign abierto = 1'b1;
        assign bajar = 1'b0;
      end
      S3: begin
        assign cerrado = 1'b0;
        assign subir = 1'b0;
        assign abierto = 1'b0;
        assign bajar = 1'b1;
      end
    endcase
  end


endmodule
