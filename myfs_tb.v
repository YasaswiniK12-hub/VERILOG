`include "myfs.v"
module myfs_tb;
reg a,b,bin;
wire d,bo;
myfs m(a,b,bin,d,bo);
initial 
begin
  a=1'b0;b=1'b0;bin=1'b0;
    #10 a=1'b0;b=1'b0;bin=1'b1;
    #10 a=1'b0;b=1'b1;bin=1'b0;
    #10 a=1'b0;b=1'b1;bin=1'b1;
    #10 a=1'b1;b=1'b0;bin=1'b0;
    #10 a=1'b1;b=1'b0;bin=1'b1;
    #10 a=1'b1;b=1'b1;bin=1'b0;
    #10 a=1'b1;b=1'b1;bin=1'b1;
    $finish;
end
initial begin
    $dumpfile("myfs_tb.vcd");
    $dumpvars;
end
endmodule
