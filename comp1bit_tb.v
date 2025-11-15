`include "comp1bit.v"
module comp1bittb;
reg a,b;
wire aGb,aEb,aLb;
comp1bit c1(a,b,aGb,aEb,aLb);
initial begin
repeat (10) begin
a=$random;
b=$random;
#10;
$display("a=%b,b=%b,aGb=%b,aEb=%b,aLb=%b",a,b,aGb,aEb,aLb);
end 
end
endmodule 
