`include "myxnor.v"
module myxnor_tb;
reg a,b;
wire c;
myxnor m(a,b,c);
initial 
begin
    a=1'b0;b=1'b0;
    #10 a=1'b0;b=1'b1;
    #50 a=1'b1;b=1'b0;
    #75 a=1'b1;b=1'b1;
    $finish;
end
initial 
begin
  $dumpfile("myxnor_tb.vcd");
  $dumpvars;
end
endmodule