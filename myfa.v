`include "myha.v"

module myfa(input a,input b,input c,output s,output co);
// sum=a xor b xor c; carry= (a xor b)cin +a.b;
// no usage of primitive gates a tedious task. Only instantiation
wire w1,w2,w3;
myha h(a,b,w1,w2);
myha h1(w1,c,s,w3);
or g(co,w3,w2);
endmodule