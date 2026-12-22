module tb;
reg s,r;
wire q,qbar;
srlatch uut(s,r,q,qbar);
initial begin;
    $dumpfile("srlatch.vcd");
    $dumpvars(0,tb);
    $monitor("s=%b,r=%b,q=%b,qbar=%b",s,r,q,qbar);
    s=0; r=0; #10;
    s=0; r=1; #10;
    s=1; r=0; #10;
    s=1; r=1; #10;  
    $finish; 
 end
endmodule 