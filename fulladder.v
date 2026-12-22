module fulladder(
    input A,B,C,
    output T,S
);

assign T = (A&B)|(B&C)|(C&A);
assign S = A^B^C;
endmodule