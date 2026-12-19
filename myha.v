module myha(input a,input b,output s,output c);
//s=a xor b; c=a.b
and g(c,a,b);
xor g1(s,a,b);
endmodule