module mux2x1(a,b,s,y);
input a,b,s;
output y;
assign y=~s?a:b;
endmodule  