`include "mynor.v"
module mynor_tb;
reg a,b;
wire c;
mynor m(a,b,c);
initial
begin
     a=1'b0;b=1'b0;
    #10 a=1'b0;b=1'b1;
    #15 a=1'b1;b=1'b0;
    #30 a=1'b1;b=1'b1;
    $finish;
end
initial
begin
 $dumpfile("mynor_tb.vcd"); 
 $dumpvars;
end
endmodule