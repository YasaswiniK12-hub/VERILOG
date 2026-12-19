module Demux(input a,input s,output y1,output y2);
wire w;
not g(w,s);
and g1(y1,w,a);
and g2(y2,s,a);
endmodule