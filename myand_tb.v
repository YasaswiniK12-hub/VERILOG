`timescale 1ns / 1ns
`include "myand.v"


module myand_tb;

reg A,B;
wire C;

myand m1(A,B,C);

initial begin
    
    A=0;B=0; #5
    A=0;B=1; #5
    A=1;B=0; #5
    A=1;B=1;#5
    $finish;
end

initial begin
    $dumpfile("myand_tb.vcd"); $dumpvars;
end

endmodule