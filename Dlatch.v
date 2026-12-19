module Dlatch(input d, input en, input rst, output reg q);
  always @(*) begin
    if (rst)
      q = 0; // Reset condition
    else if (en)
      q = d; // Assign `d` to `q` when enabled
  end
endmodule
