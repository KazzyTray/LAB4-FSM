module lab4_b3(
input logic clk1s, rst, 
output logic [2:0] w
);
logic [2:0] j = 3'b000;
always_ff@(negedge clk1s or negedge rst) begin
if(rst == 1'b0) begin
j <= 3'b000;
end
else begin
if(j == 3'b111) begin
j <= 3'b000;
end
else begin
j <= j + 3'b001;
end
end
end
assign w = j;
endmodule