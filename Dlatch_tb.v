`include "Dlatch.v"
module Dlatch_tb;
reg d,en,rst;
wire q;
Dlatch dl(d,en,rst,q);
initial
 begin
    $dumpfile("Dlatch_tb.vcd");
    $dumpvars(0,Dlatch_tb);

    rst=1;d=0;en=0;#10
    rst=0;d=1;en=1;#10
    d=0;en=1;#10
    en=0;d=1;#10
    rst=1;#10
    rst=0;d=1;en=1;#10
    d=0;en=0;#10
    $finish;
 end
endmodule