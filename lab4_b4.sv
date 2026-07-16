module lab4_b4(
input logic rst, clk1hz,
output logic [3:0]w
);
logic [3:0] i = 4'b0101;
always_ff@(negedge clk1hz or negedge rst) begin
if(rst == 0) begin
i <=4'b0101;
end
else begin
if(i == 4'b1110) begin
i <= 4'b0101;
end
else begin
i <= i + 1'b1;
end
end
end
assign w = i;
endmodule