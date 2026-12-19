`include "myhs.v"
module myhs_tb;
reg a,b;
wire d,bo;
myhs m(a,b,d,bo);
initial 
 begin
    a=1'b0;b=1'b0;
    #10 a=1'b0;b=1'b1;
    #10 a=1'b1;b=1'b0;
    #10 a=1'b1;b=1'b1;
    $finish;
 end
 initial begin
    $dumpfile("myhs_tb.vcd");
    $dumpvars;
 end
endmodule;
