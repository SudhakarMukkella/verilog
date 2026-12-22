module tb;
reg a,b,s;
wire y;
mux2x1 uut(a,b,s,y);
initial begin;
 $dumpfile("mux2x1.vcd");
 $dumpvars(0,tb);
 $monitor("a=%b,b=%b,s=%b,y=%b",a,b,s,y);
 
 a=0; b=1; s=0; #10;
 a=0; b=1; s=1; #10


 $finish;
end
endmodule