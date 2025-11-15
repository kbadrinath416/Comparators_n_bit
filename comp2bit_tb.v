`include "comp2bit.v"
module comp2bit_tb;
reg [1:0]a;
reg [1:0]b;
wire aGb,aEb,aLb;
comp2bit dut(a,b,aGb,aEb,aLb);
initial begin
repeat (10) begin
a=$random;
b=$random;
#10;
$display("a=%b,b=%b,aGb=%b,aEb=%b,aLb=%b",a,b,aGb,aEb,aLb);
end
end
endmodule
