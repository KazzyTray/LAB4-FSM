module lab4_tn6_wrapper(
input logic CLOCK_50,
input logic SW0, SW1,
output logic LED0, LED1
);
logic clk1s;
clk50hz_1s iclk50hz_1s(
.clk50m(CLOCK_50),
.clk1s(clk1s)
);
lab4_tn6 ilab4_tn6(
.clk(clk1s),
.R(SW0),
.B(SW1),
.F(LED0),
.W(LED1)
);
endmodule