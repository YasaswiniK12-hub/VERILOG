`include "Mux.v"
module Mux_tb;
reg a,b,s;
wire y;
Mux m(a,b,s,y);
initial begin
    a=1'b0;b=1'b0;s=1'b0;
    #10 a=1'b0;b=1'b0;s=1'b1;
    #10 a=1'b0;b=1'b1;s=1'b0;
    #10 a=1'b0;b=1'b1;s=1'b1;
    #10 a=1'b1;b=1'b0;s=1'b0;
    #10 a=1'b1;b=1'b0;s=1'b1;
    #10 a=1'b1;b=1'b1;s=1'b0;
    #10 a=1'b1;b=1'b1;s=1'b1;
    $finish;
    $finish;
end
initial begin
    $dumpfile("Mux_tb.vcd");
    $dumpvars;
end
endmodule