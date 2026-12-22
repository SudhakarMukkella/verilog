module tb;
reg D0,D1,D2,D3,S0,S1;
wire Y0;
mux4x1 uut (D0,D1,D2,D3,S0,S1,Y0);
initial begin
 $dumpfile("mux4x1.vcd");
 $dumpvars(0,tb);
 $monitor("D0=%b,D1=%b,D2=%b,D3=%b,S0=%b,S1=%b,Y0=%b",D0,D1,D2,D3,S0,S1,Y0);

 D0=0;D1=0;D2=0;D3=0;S0=0;S1=0; #10;
 D0=1;S0=0;S1=0; #10;
 D1=1;S0=0;S1=1; #10; 
 D2=1;S0=1;S1=0; #10;
 D3=1;S0=1;S1=1; #10;
 $finish;
 end
endmodule