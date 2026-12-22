module tb;
reg A,B,C;
wire T,S;
fulladder uut(A,B,C,T,S);
initial begin;
 $dumpfile("fulladder.vcd");
 $dumpvars(0,tb);
 $monitor("A=%b,B=%b,C=%b,S=%b,T=%b",A,B,C,T,S);
  A=0;B=0;C=0; #10;
  A=0;B=0;C=1; #10;
  A=0;B=1;C=0; #10;
  A=0;B=1;C=1; #10;
  A=1;B=0;C=0; #10;
  A=1;B=0;C=1; #10;
  A=1;B=1;C=0; #10;
  A=1;B=1;C=1; #10;
 $finish;
 end
endmodule 