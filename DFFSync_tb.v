`include "DFFSync.v"
module DFFSync_tb;
reg d,clk,rst;
wire q;
DFFSync dff(d,clk,rst,q);
//always #5 clk = ~clk;
initial clk=0;
always #5 clk=~clk;

initial begin
    $dumpfile("DFFSync_tb.vcd");
    $dumpvars(0,DFFSync_tb);
    rst=1;d=1;#13;
    rst=0;#13
    d=1;#13
    d=0;#13;
    rst=0;d=0;#12
    $finish;
end
endmodule
    
