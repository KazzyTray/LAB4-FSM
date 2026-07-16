module lab4_b3_wrapper(
input logic CLOCK_50,
input logic SW0,
output logic [6:0]HEX0
);
logic clk_1hz;
logic [2:0] counter;
clk50hz_1s i_divider(.clk50m(CLOCK_50), .clk1s(clk_1hz));
lab4_b3 ilab4_b3(
.w(counter),
.clk1s(clk_1hz),
.rst(SW0)
);
led iled(
.i(counter),
.a(HEX0[0]),
.b(HEX0[1]),
.c(HEX0[2]),
.d(HEX0[3]),
.e(HEX0[4]),
.f(HEX0[5]),
.g(HEX0[6])
);
endmodule
