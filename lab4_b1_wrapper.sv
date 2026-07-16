module lab4_b1_wrapper(
input logic [3:0] SW,
output logic [3:0] LEDR
);
lab4_b1 ilab4_b1(
.x(SW[3]),
.y(SW[2]),
.z(SW[1]),
.w(SW[0]),
.S(LEDR)
);
endmodule