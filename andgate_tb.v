
module tb;                                 //module = used to creat a block of verilog code//
                                           // tb = it is used to test the and gate//
reg a, b;                                  //reg = it is an variable to store data//
wire c;                                    // wire = output signal//
andgate uut(a, b, c);                      //andgate our create module , uut(Unit Under Test)//

initial begin                              // start simulation//
    $dumpfile("andgate.vcd");              //it explains stores the simulation data in the form of waveform file//
    $dumpvars(0,tb);                       // save the variables // 
    $monitor("a=%b b=%b c=%b", a, b, c);   //countinuosly print on the screen, %b store on binary format//

    a=0; b=0; #10;                         // inputs , # = delay, 10 = wait 10 pulses or seconds//
    a=0; b=1; #10;
    a=1; b=0; #10;
    a=1; b=1; #10;

    $finish;                               // finish = stop the simulation , $= verilog system task//
end                                        // begin block end//

endmodule                                  // module end//