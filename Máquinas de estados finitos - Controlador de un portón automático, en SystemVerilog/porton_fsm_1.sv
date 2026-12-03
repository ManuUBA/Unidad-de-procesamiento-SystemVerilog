module porton_fsm (
    input  logic clk,
    input  logic rst,
    input  logic button,
    output logic cerrado,
    output logic abriendo,
    output logic abierto,
    output logic cerrando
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
    S1: next_state = S2;
    S2: if (button) next_state = S3;
    S3: next_state = S0;
    default: next_state = S0;
    endcase
  end

  always_comb begin
    unique case (current_state)
      S0: begin
        assign cerrado = 1'b1;
        assign abriendo = 1'b0;
        assign abierto = 1'b0;
        assign cerrando = 1'b0;
      end
      S1: begin
        assign cerrado = 1'b0;
        assign abriendo = 1'b1;
        assign abierto = 1'b0;
        assign cerrando = 1'b0;
      end
      S2: begin
        assign cerrado = 1'b0;
        assign abriendo = 1'b0;
        assign abierto = 1'b1;
        assign cerrando = 1'b0;
      end
      S3: begin
        assign cerrado = 1'b0;
        assign abriendo = 1'b0;
        assign abierto = 1'b0;
        assign cerrando = 1'b1;
      end
    endcase
  end

endmodule

