//Data flow
module v1(input wire [15:0]inn ,output wire [7:0]outlow , output wire [7:0]outhigh);
  assign outlow=inn[7:0];
  assign outhigh=inn[15:8];
endmodule
//Behavioral
module v1b(input [15:0]fw,output reg [7:0]hf1,reg [7:0]hf2);
 always @(*) begin
   hf1=fw[7:0];
   hf2=fw[7:0];
 end
endmodule