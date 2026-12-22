module tb;
reg [1:0]a;
reg [1:0]b;
wire gt,lt,eq;
twobitcom uut(a,b,gt,lt,eq);
initial begin;
 $dumpfile("twobitcom.vcd");
 $dumpvars(0,tb);
 $monitor("a=%b,b=%b,lt=%b,gt=%b,eq=%b",a,b,lt,gt,eq);
  a=2'b00; b=2'b00; #10;
  a=2'b00; b=2'b01; #10;
  a=2'b00; b=2'b10; #10;
  a=2'b00; b=2'b11; #10;
  a=2'b01; b=2'b00; #10;
  a=2'b01; b=2'b01; #10;
  a=2'b01; b=2'b10; #10;
  a=2'b01; b=2'b11; #10;
  a=2'b10; b=2'b00; #10;
  a=2'b10; b=2'b01; #10;    
  a=2'b10; b=2'b10; #10;
  a=2'b10; b=2'b11; #10;
  a=2'b11; b=2'b00; #10;
  a=2'b11; b=2'b01; #10;
  a=2'b11; b=2'b10; #10;
  a=2'b11; b=2'b11; #10;            
  $finish;
end
endmodule