`include "Demux.v"
module Demux_tb;
reg a,s;
wire y1,y2;
Demux d(a,s,y1,y2);
initial
 begin
    a=1'b0;s=1'b0;#10
    a=1'b0;s=1'b1;#10
    a=1'b1;s=1'b0;#10
    a=1'b1;s=1'b1;#10
    $finish;
end
initial
 begin
  $dumpfile("Demux_tb.vcd");
  $dumpvars;
 end
endmodule