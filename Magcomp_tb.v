`include "Magcomp.v"
module Magcomp_tb;
reg a,b;
wire gt,et,lt;
Magcomp m(a,b,gt,et,lt);
initial begin
    a=1'b0;b=1'b0;
    #5 a=1'b0;b=1'b1;
    #5 a=1'b1;b=1'b0;
    #5 a=1'b1;b=1'b1;
    #5 $finish;
end
initial begin
    $dumpfile("Magcomp_tb.vcd");
    $dumpvars;
end
endmodule