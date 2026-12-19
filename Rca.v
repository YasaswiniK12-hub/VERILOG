//`include "myha.v"
`include "myfa.v"

module Rca(input [3:0] A, input [3:0] B, output [3:0] s, output c);
  wire w1, w2, w3;

  myha m(A[0], B[0], s[0], w1);
  myfa m1(A[1], B[1], w1, s[1], w2);
  myfa m2(A[2], B[2], w2, s[2], w3);
  myfa m3(A[3], B[3], w3, s[3], c);
endmodule
