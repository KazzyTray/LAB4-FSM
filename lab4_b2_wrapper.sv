module lab4_b2_wrapper(
input logic [10:0] SW,
output logic [4:0] LEDR
);
lab4_b2 ilab4_b2(SW[10:9], SW[3:0], SW[7:4], SW[8], LEDR[3:0], LEDR[4]);
endmodule