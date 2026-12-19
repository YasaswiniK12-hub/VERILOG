module myhs(input a,input b,output d,output bo);
//d=a xor b; bo=acomplement.b;
wire w;
xor(d,a,b);
not g(w,a);
and(bo,w,b);
endmodule