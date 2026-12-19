`include "Encoder.v"
module Encoder_tb;
reg d3,d2,d1,d0;
wire y0,y1;
Encoder e(d3,d2,d1,d0,y1,y0);
initial 
begin
  d3=1'b0;d2=1'b0;d1=1'b0;d0=1'b1;
  #5 d3=1'b0;d2=1'b0;d1=1'b1;d0=1'b0;
  #5 d3=1'b0;d2=1'b1;d1=1'b0;d0=1'b0;
  #5 d3=1'b1;d2=1'b0;d1=1'b0;d0=1'b0;
  #5
  $finish;
end
initial begin
    $dumpfile("Encoder_tb.vcd");
    $dumpvars;
end
endmodule