module lab4_b5_wrapper(
input logic SW0, CLOCK_50,
output logic LED0
);
logic clk1hz;
clk50hz_1s iclk50hz_1s(
.clk50m(CLOCK_50),
.clk1s(clk1hz)
);
logic Z1;
lab4_b5_fsm1 ilab4_b5_fsm1(
.X(SW0),
.Z(Z1),
.clk1hz(clk1hz)
);
logic Z2;
lab4_b5_fsm2 ilab4_b5_fsm2(
.X2(SW0),
.Z2(Z2),
.clk1hz(clk1hz)
);
logic Z;
assign Z = Z1 & Z2;
assign LED0 = Z;
endmodule
