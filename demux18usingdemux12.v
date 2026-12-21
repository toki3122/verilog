module demux_1to2(s,i,y);
input s,i;
output [1:0] y;

assign y[0]=i&(~s);
assign y[1]=i&s;

endmodule
