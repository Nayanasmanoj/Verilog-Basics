//Data Flow
module v5(input a,b,c,d,e,output [24:0]out);
  assign out={{5{a}},{5{b}},{5{c}},{5{d}},{5{e}}}~^{5{a,b,c,d,e}};
endmodule

//Behavior 
module v5b(input ab,bb,cb,db,eb,output reg [24:0]outb);
  always @(*)
    outb={{5{ab}},{5{bb}},{5{cb}},{5{db}},{5{eb}}}~^{5{ab,bb,cb,db,eb}};
endmodule
