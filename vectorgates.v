//Dataflow
module vg(input [2:0]a,[2:0]b,output [2:0]ob,[2:0]ol,[5:0]on);
  assign ob=a|b;
  assign ol=a||b;
  assign on[2:0]=~a;
  assign on[5:3]=~b;
endmodule
//Gate level
module vgg(input [2:0]a1,b1,output [2:0]ob1,output [2:0]ol1,output [5:0]on1);
wire x,y;
or(ob1[0],a1[0],b1[0]);
or(ob1[1],a1[1],b1[1]);
or(ob1[2],a1[2],b1[2]);

or(x,a1[0],a1[1],a1[2]);
or(y,b1[0],b1[1],b1[2]);

or(ol1[0], x, y);
or(ol1[1], x, y);
or(ol1[2], x, y);

not (on1[0], a1[0]);
not (on1[1], a1[1]);
not (on1[2], a1[2]);
not (on1[3], b1[0]);
not (on1[4], b1[1]);
not (on1[5], b1[2]);
endmodule

//Behavioral
module vgb(input [2:0]a2,[2:0]b2,output reg [2:0]ob2,[2:0]ol2,[5:0]on2);
  always @(*) begin
    ob2=a2|b2;
    ol2=a2||b2;
    on2[2:0]=~a2;
    on2[5:3]=~b2;
  end
endmodule 
