module lab4_tn6(
input logic R, B,
input logic clk,
output logic F, W
);
parameter S5 = 3'b101, S0 = 3'b000, S1 = 3'b001, S2 = 3'b010, S3 = 3'b011, S4 = 3'b100; //S5 = RESET
logic [2:0]Y = S5;
logic [2:0]Y_next = S5;
logic [2:0]X = S5;
logic [2:0]X_next = S5;
always_ff@(negedge clk)begin
Y <= Y_next;
X <= X_next;
end
always_comb begin
case(Y)
S5: begin if(R) Y_next = S0;
else Y_next = S5; end
S0: begin if(R) Y_next = S1;
else Y_next = S5; end
S1: begin if(R) Y_next = S2;
else Y_next = S5; end
default: Y_next = S5;
endcase
end
always_comb begin
case(X)
S5: begin if(B) X_next = S3;
else X_next = S5; end
S3: begin if(B) X_next = S4;
else X_next = S5; end
default: X_next = S5;
endcase
end
always_comb begin
if(X == S4) W = 1'b1;
else W = 1'b0;
if(Y == S2) F = 1'b1;
else F = 1'b0;
end
endmodule