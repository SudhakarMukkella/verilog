module tb;
reg A,B;
wire D,E;
halfsubtractor uut(A,B,D,E);
initial begin;
 $dumpfile("halfsubtractor.vcd");
 $dumpvars(0,tb);
 $monitor("A=%b,B=%b,D=%b,E=%b",A,B,D,E);
 A=0;B=0; #10;
 A=0;B=1; #10;
 A=1;B=0; #10;
 A=1;B=1; #10;   
 $finish;
 end 
endmodule 