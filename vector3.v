//Data flow
module v3(input [4:0]a,b,c,d,e,f,output[7:0] w,x,y,z);
   assign {w,x,y,z}={a,b,c,d,e,f,1'b01,1'b01};
endmodule
//Behavioral
module v3b(input [4:0]a1,b1,c1,d1,e1,f1,output reg[7:0] w1,x1,y1,z1);
   always @(*) 
    {w1,x1,y1,z1}={a1,b1,c1,d1,e1,f1,1'b01,1'b01};
endmodule