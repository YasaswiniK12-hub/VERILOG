`include "myha.v"
module myha_tb;
reg a,b;
wire s,c;
myha m(a,b,s,c);
initial 
begin
    a=1'b0;b=1'b0;
    #10 a=1'b0;b=1'b1;
    #10 a=1'b1;b=1'b0;
    #10 a=1'b1;b=1'b1;
    $finish;
end
initial
begin
$dumpfile("myha_tb.vcd");
$dumpvars;
end
endmodule