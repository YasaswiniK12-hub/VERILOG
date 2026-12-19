`include "Mux.v"
module Nand_usingmux(input a,input b,output y);
wire w1;
not (w1,b);
Mux m(1'b1,w1,a,y);
endmodule