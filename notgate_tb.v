module tb;
reg a;
wire y;
notgate uut(a,y);
initial begin
 $dumpfile("notgate.vcd");
 $dumpvars(0,tb);
 $monitor("a=%b,y=%b",a,y);

 a=0;#10;
 a=1;#10;
 $finish;
 end
endmodule
