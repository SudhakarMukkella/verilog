module onebitcom(
    input a,b, 
    output gt,lt,eq
);
assign gt = a>b;
assign eq = a==b;
assign lt = a<b; 
    
endmodule