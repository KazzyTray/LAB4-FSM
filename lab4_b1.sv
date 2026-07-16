module lab4_b1(
input logic x, y, z, w,
output logic [3:0]S
);
logic [3:0] A;
assign A = {x, y, z, w};
always_comb begin
case(x)
1'b0 : S = A;
default: S = ~A + 1'b1;
endcase
end
endmodule