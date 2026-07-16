module lab4_b5_fsm2(
input logic X2, 
input logic clk1hz,
output logic Z2
);
logic [1:0]Y = 2'b00;
parameter S0 = 2'b00, S1 = 2'b01, S2 = 2'b10, S3 = 2'b11;
always_ff@(negedge clk1hz)begin
case(Y)
S0: begin
if(~X2) Y <= S1;
else Y <= S0;
end
S1: begin
if(~X2) Y <= S2;
else Y <= S1;
end
S2: begin
if(~X2) Y <= S1;
else Y <= S2;
end
default: Y <= S0;
endcase
end
always_comb begin
if(Y == S2) Z2 = 1'b1;
else Z2 = 1'b0;
end
endmodule
