module led_tn4(
input logic [3:0]i,
output logic a,b,c,d,e,f,g,a1,b1,c1,d1,e1,f1,g1
);
logic [13:0] o;
always_comb begin
case(i)
4'b0101: o = 14'b11111110010010;
4'b0110: o = 14'b11111110000010;
4'b0111: o = 14'b11111111111000;
4'b1000: o = 14'b11111110000000;
4'b1001: o = 14'b11111110010000;
4'b1010: o = 14'b11110011000000;
4'b1011: o = 14'b11110011111001;
4'b1100: o = 14'b11110010100100;
4'b1101: o = 14'b11110010110000;
4'b1110: o = 14'b11110010011001;
default: o = 14'b1111111_1111111;
endcase
end
assign a = o[0];
assign b = o[1];
assign c = o[2];
assign d = o[3];
assign e = o[4];
assign f = o[5];
assign g = o[6];
assign a1 = o[7];
assign b1 = o[8];
assign c1 = o[9];
assign d1 = o[10];
assign e1 = o[11];
assign f1 = o[12];
assign g1 = o[13];
endmodule