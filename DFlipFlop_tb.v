`include "DFlipFlop.v"
module DFlipFlop_tb;
reg d,clk,rst;
wire q;
DFlipFlop dff(d,clk,rst,q);
initial begin
    clk=0;
    forever #5 clk= ~clk;//toggles
end
initial begin
    $dumpfile("DFlipFlop_tb.vcd");
    $dumpvars(0,DFlipFlop_tb);
    rst=1;d=1;#10;
    rst=0;#10
    d=1;#10
    d=0;#10;
    rst=0;d=0;#10
    $finish;
end
endmodule
