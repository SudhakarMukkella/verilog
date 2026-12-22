module halfadder(
    input A,B,
    output S,C
);

assign C = A&B;
assign S = A^B;
endmodule