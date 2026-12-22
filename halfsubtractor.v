module halfsubtractor(
    input A,B,
    output D,E
);

assign E = (~A&B);
assign D = A^B;
endmodule