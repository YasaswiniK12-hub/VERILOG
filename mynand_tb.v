`include "mynand.v"
module mynand_tb;
reg a,b;
wire c;
mynand m(a,b,c);
initial
begin
     a=1'b0;b=1'b0;
    #10 a=1'b0;b=1'b1;
    #50 a=1'b1;b=1'b0;
    #100 a=1'b1;b=1'b1;
    $finish;
end
initial
begin
    $dumpfile("mynand_tb.vcd");
    $dumpvars;
end
endmodule

