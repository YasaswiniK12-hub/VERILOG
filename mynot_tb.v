`include "mynot.v"
module mynot_tb;
reg a;
wire b;
mynot m(a,b);
initial
begin
    a=1'b0;
    #10 a=1'b1;
    #20
    $finish;
end
initial
begin
$dumpfile("mynot_tb.vcd"); 
$dumpvars;
end
endmodule