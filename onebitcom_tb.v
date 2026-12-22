module tb;
reg a,b;
wire gt,lt,eq;
onebitcom uut(a,b,gt,lt,eq);
initial begin;
 $dumpfile("onebitcom.vcd");
 $dumpvars(0,tb);
 $monitor("a=%b,b=%b,lt=%b,gt=%b,eq=%b",a,b,lt,gt,eq);
  a=0; b=0; #10;
  a=0; b=1; #10;
  a=1; b=0; #10;
  a=1; b=1; #10;
  $finish;
end
endmodule