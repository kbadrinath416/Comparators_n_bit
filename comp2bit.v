module comp1bit(a,b,aGb,aEb,aLb);
input a,b;
output aGb,aEb,aLb;
assign aGb = a & (~b);
assign aEb = ~(a ^ b);
assign aLb = (~a) & b;
endmodule


module comp2bit(a,b,aGb,aEb,aLb);
input [1:0]a;
input [1:0]b;
output aGb,aEb,aLb;
wire n01,n02,n03,n11,n12,n13,m1,m2;
comp1bit c1(.a(a[0]),.b(b[0]),.aGb(n01),.aEb(n02),.aLb(n03)); 
comp1bit c2(.a(a[1]),.b(b[1]),.aGb(n11),.aEb(n12),.aLb(n13));
and  g1(m1,n12,n01);
or g2(aGb,m1,n11);
and g3(aEb,n02,n12);
and g4(m2,n12,n03);
or g5(aLb,m2,n13);
endmodule 
