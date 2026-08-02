//Dataflow
module v2(input [31:0]in,output [31:0]out);
  assign out[31:24]=in[7:0];
  assign out[23:16]=in[15:8];
  assign out[15:8]=in[23:16];
  assign out[7:0]=in[31:24];
endmodule
//Behavioral
module v2b(input [31:0]i,output reg [31:0]outb);
 always @(*) begin
  outb[31:24]=i[7:0];
  outb[23:16]=i[15:8];
  outb[15:8]=i[23:16];
  outb[7:0]=i[31:24];
 end
endmodule