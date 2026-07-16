module clk50hz_1s(
input logic clk50m,
output logic clk1s
);
logic [24:0] i = 25'd0;
always_ff @(negedge clk50m) begin
i <= i + 1'b1;
if(i == 25000000)
begin 
clk1s <= ~clk1s;
i <= 1'b0;
end
end
endmodule