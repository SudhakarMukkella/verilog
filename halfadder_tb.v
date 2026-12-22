module tb;
reg A,B;
wire S,C;
halfadder uut(A,B,S,C);
initial begin;
 $dumpfile("halfadder.vcd");
 $dumpvars(0,tb);
 $monitor("A=%b,B=%b,S=%b,C=%b",A,B,S,C);
 A=0;B=0; #10;
 A=0;B=1; #10;
 A=1;B=0; #10;
 A=1;B=1; #10;   
 $finish;
 end 
endmodule 