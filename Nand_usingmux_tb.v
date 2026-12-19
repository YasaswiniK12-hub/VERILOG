`include "Nand_usingmux.v"
module Nand_usingmux_tb;
reg a,b;
wire y;
Nand_usingmux n(a,b,y);
initial begin
    a=1'b0;b=1'b0;
    #5 a=1'b0;b=1'b1;
    #5 a=1'b1;b=1'b0;
    #5 a=1'b1;b=1'b1;
    $finish;
end
initial begin
    $dumpfile("Nand_usingmux_tb.vcd");
    $dumpvars;
end
endmodule