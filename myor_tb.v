`include "myor.v"
module myor_tb;
reg a,b;
wire c;
myor m(a,b,c);
initial 
 begin 
    a=1'b0;b=1'b0;
    #10 a=1'b0;b=1'b1;
    #15 a=1'b1;b=1'b0;
    #30 a=1'b1;b=1'b1;
    $finish;
 end
 initial
 begin
    $dumpfile("myor_tb.vcd");
    $dumpvars;
 end
endmodule 