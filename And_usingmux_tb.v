`include "And_usingmux.v"
module And_usingmux_tb;
reg a,b;
wire y;
And_usingmux an(a,b,y);
initial begin
    a=1'b0;b=1'b0;
    #10 a=1'b0;b=1'b1;
    #10 a=1'b1;b=1'b0;
    #10 a=1'b1;b=1'b1;
    $finish;
end
initial begin
    $dumpfile("And_usingmux_tb.vcd");
    $dumpvars;
end
endmodule
