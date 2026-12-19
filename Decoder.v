module Decoder(input a,input b, output y3,output y2,output y1,output y0);
wire w,w1;
not n(w,a);
not n1(w1,b);
and g0(y0,w,w1);
and g1(y1,w,b);
and g2(y2,a,w1);
and g3(y3,a,b);
endmodule