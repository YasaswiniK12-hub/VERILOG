`include "myhs.v"
module myfs(input a,input b,input bin,output d,output bo);
wire w1,w2,w3;
myhs m(a,b,w1,w2);
myhs m1(w1,bin,d,w3);
or g(bo,w3,w2);
endmodule