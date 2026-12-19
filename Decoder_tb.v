`include "Decoder.v"
module Decoder_tb;
reg a,b;
wire y3,y2,y1,y0;
Decoder d(a,b,y3,y2,y1,y0);
initial begin
    a=1'b0;b=1'b0;
    #5 a=1'b0;b=1'b1;
    #5 a=1'b1;b=1'b0;
    #5 a=1'b1;b=1'b1;
    #5 $finish;
end
initial begin
    $dumpfile("Decoder_tb.vcd");
    $dumpvars;
end
endmodule