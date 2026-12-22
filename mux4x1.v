module mux4x1(
    input D0,D1,D2,D3,S0,S1,
    output Y0
);
assign Y0=((D0 & ~S0 & ~S1)|(D1 & ~S0 & S1)|(D2 & S0 & ~S1)|(D3 & S0 & S1));
endmodule