module comp1bit(a,b,aGb,aEb,aLb);
input a,b;
output aGb,aEb,aLb;
assign aGb = a & (~b);
assign aEb = ~(a ^ b);
assign aLb = (~a) & b;
endmodule 
