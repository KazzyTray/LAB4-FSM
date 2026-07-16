module lab4_b2(
input logic [1:0] Sel,
input logic [3:0] A, B,
input logic Ci,
output logic [3:0] S,
output logic Co
);
logic [4:0]temp;
always_comb begin 
case(Sel)
2'b00: begin temp = A + B + Ci; Co = temp[4]; S = temp[3:0]; end
2'b01: begin temp = A - B + Ci; Co = temp[4]; S = temp[3:0]; end
2'b10: begin temp = A & B; Co = temp[4]; S = temp[3:0]; end
2'b11: begin temp = A | B; Co = temp[4]; S = temp[3:0]; end
endcase
end

endmodule