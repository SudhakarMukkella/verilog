module tb;
reg I0,I1,I2,I3;
wire Y0,Y1;
encoder uut(I0,I1,I2,I3,Y0,Y1);
initial begin;
 $dumpfile("encoder.vcd");
 $dumpvars(0,tb);
 $monitor("I0=%b,I1=%b,I2=%b,I3=%b,Y0=%b,Y1=%b",I0,I1,I2,I3,Y0,Y1);
 I0=0;I1=0;I2=0;I3=0; #10;
 I0=1;I1=0;I2=0;I3=0; #10;
 I0=0;I1=1;I2=0;I3=0; #10;
 I0=0;I1=0;I2=1;I3=0; #10;
 I0=0;I1=0;I2=0;I3=1; #10;   
 $finish;
 end
endmodule 
