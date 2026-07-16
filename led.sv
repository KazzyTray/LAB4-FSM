module led(
input logic [2:0]i,
output logic a,b,c,d,e,f,g
);
logic [6:0] o;
always_comb begin
case (i)
3'b000: o = 7'b1000000;
3'b001: o = 7'b1111001;
3'b010: o = 7'b0100100;
3'b011: o = 7'b0110000;
3'b100: o = 7'b0011001;
3'b101: o = 7'b0010010;
3'b110: o = 7'b0000010;
3'b111: o = 7'b1111000;
endcase
end
assign a = o[0];
assign b = o[1];
assign c = o[2];
assign d = o[3];
assign e = o[4];
assign f = o[5];
assign g = o[6];
endmodule