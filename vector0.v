module v0(input wire[2:0]in,output wire[2:0]outv ,output wire o0,output wire o1,output wire o2);
  assign outv=in;
  assign o0=in[0];
  assign o1=in[1];
  assign o2=in[2];
endmodule
//Behavioral
module v0b(input[2:0]vec,output reg [2:0]outb,reg oi,reg oj,reg ok);
always@(*) begin
outb=vec;
oi=vec[0];
oj=vec[1];
ok=vec[2];
end
endmodule