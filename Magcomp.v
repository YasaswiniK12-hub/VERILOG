module Magcomp(input a, input b, output gt, output et, output lt);
wire n1, n2;

not t(n1, a);
not t1(n2, b);
and (gt, a, n2);
and (lt, n1, b);
nor (et, gt, lt);

endmodule
