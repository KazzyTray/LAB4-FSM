module lab4_b5_fsm1(
input logic X, 
input logic clk1hz,
output logic Z
);
logic [1:0]Y = 2'b00;
parameter S0 = 2'b00, S1 = 2'b01, S2 = 2'b10;
always_ff@(negedge clk1hz)begin
case(Y)
S0: begin
if(X) Y <= S1;
else Y <= S0;
end
S1: begin
if(X) Y <= S2;
else Y <= S1;
end
S2: begin
if(X) Y <= S0;
else Y <= S2;
end
endcase
end
always_comb begin
if(Y == S2) Z = 1'b1;
else Z = 1'b0;
end
endmodule
