`include "Mux.v"
module And_usingmux(input a,input b,output y);
Mux m(1'b0,b,a,y);
endmodule