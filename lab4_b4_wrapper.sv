module lab4_b4_wrapper(
input logic SW0, CLOCK_50,
output logic [6:0]HEX0, HEX1
);
logic [3:0]counter;
logic clk1hz;
clk50hz_1s iclk50hz_1s(
.clk50m(CLOCK_50),
.clk1s(clk1hz)
);
lab4_b4 ilab4_b4(
.rst(SW0),
.clk1hz(clk1hz),
.w(counter)
);
led_tn4 iled_tn4(
.i(counter),
.a(HEX0[0]),
.b(HEX0[1]),
.c(HEX0[2]),
.d(HEX0[3]),
.e(HEX0[4]),
.f(HEX0[5]),
.g(HEX0[6]),
.a1(HEX1[0]),
.b1(HEX1[1]),
.c1(HEX1[2]),
.d1(HEX1[3]),
.e1(HEX1[4]),
.f1(HEX1[5]),
.g1(HEX1[6])
);
endmodule