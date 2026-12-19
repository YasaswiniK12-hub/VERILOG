`include "TFlipFlop.v"
module TFlipFlop_tb;
reg t,clk,rst;
wire q;
TFlipFlop tff(t,clk,rst,q);
initial begin
    clk=0;
    forever #5 clk=~clk;
end
initial begin
    $dumpfile("TFlipFlop_tb.vcd");
    $dumpvars(0,TFlipFlop_tb);

    rst=1;t=1;#10;
    rst=0;#10
    t=1;#10
    t=0;#10;
    rst=0;t=0;#10
    $finish;
end
endmodule