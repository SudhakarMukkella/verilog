module encoder(I0,I1,I2,I3,Y0,Y1);
input I0,I1,I2,I3;
output Y0,Y1;
assign Y0 = I1 | I3;
assign Y1 = I2 | I3;
endmodule