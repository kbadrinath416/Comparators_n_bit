//`define N 4
`include "multicomp.v"
module compnbit_tb;
reg [3:0]a;
reg [3:0]b;
wire aGb,aEb,aLb;
multi_comp dut(a,b,aGb,aEb,aLb);
initial begin
repeat (10) begin
a=$random;
b=$random;
#10;
$display("a=%b,b=%b,aGb=%b,aEb=%b,aLb=%b",a,b,aGb,aEb,aLb);
end
end
endmodule
