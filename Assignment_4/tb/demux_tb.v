module demux_tb();
reg f;
reg [2:0] sel;
wire [7:0] out;

demux D1(.i(f), .sel(sel) , .out1(out));

integer i;
initial begin
for(i = 15; i >= 0 ;i = i - 1) begin
{f,sel} = i;
#5;
end
#5 $finish;
end
endmodule