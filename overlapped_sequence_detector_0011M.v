module overlapped_sequence_detector_0011M(input clk,input reset, input din,output reg dout);
localparam S0=2'b00;
localparam S1=2'b01;
localparam S2 =2'b10;
localparam S3=2'b11;
 reg [1:0] state,next_state;
 always @(*) 
 begin
    case (state)
        S0: next_state=(din)?S0:S1;
        S1: next_state=(din)?S0:S2;
        S2: next_state=(din)?S3:S2;
        S3: next_state=(din)?S0:S1;
        default: next_state=S0;
    endcase
 end
 always @(posedge clk or posedge reset) 
 begin
    if(reset)
    state<=S0;
    else
    state<=next_state;
 end
 always @(*) 
 begin
    if(state==S3&&din)
    dout=1'b1;
    else
    dout=1'b0;
 end
endmodule