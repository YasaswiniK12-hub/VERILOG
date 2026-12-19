`include "myfa.v"
module myfa_tb;
reg a,b,c;
wire s,co;
myfa m(a,b,c,s,co);
initial
 begin
    a=1'b0;b=1'b0;c=1'b0;
    #10 a=1'b0;b=1'b0;c=1'b1;
    #10 a=1'b0;b=1'b1;c=1'b0;
    #10 a=1'b0;b=1'b1;c=1'b1;
    #10 a=1'b1;b=1'b0;c=1'b0;
    #10 a=1'b1;b=1'b0;c=1'b1;
    #10 a=1'b1;b=1'b1;c=1'b0;
    #10 a=1'b1;b=1'b1;c=1'b1;
    $finish;
end
initial begin
    $dumpfile("myfa_tb.vcd");
    $dumpvars;
end
endmodule