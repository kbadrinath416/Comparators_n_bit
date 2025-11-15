module multi_comp(a,b,aGb,aEb,aLb);
input [3:0]a;
input [3:0]b;
output reg aGb;
output reg aEb;
output reg aLb;
wire [3:0]w1;
assign w1=a^b;
assign aEb=~(w1);
reg gt,lt;
integer i;
always @(*) begin
gt=0;
lt=0;
for(i=3;i>=0;i=i-1) begin
	if(a[i]!=b[i]) begin
		gt=a[i]&~b[i];
		lt=~a[i]&b[i];
	end
end
end
always @(*) begin
aGb=gt;
aLb=lt;
end
endmodule

