module Mux(input a,input b, input s, output y);
//2x1 mux B.E= : Y=I1S+I0S(bar)
wire w1,w2,w3;
not g1(w1,s);
and g2(w2,a,w1);
and g3(w3,b,s);
or g4(y,w2,w3);
endmodule