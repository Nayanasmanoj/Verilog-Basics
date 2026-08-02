//Data Flow
module v4(input [7:0]in,output [32:0]out);
   assign out = {{24{in[7]}},in};
endmodule
//Behavioral
module v4b(input [7:0]in1,output reg [32:0]out1);
   always @(*)begin
    out1 = {{24{in1[7]}},in1};
end
endmodule