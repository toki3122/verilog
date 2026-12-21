module demux_1to2(s,i,y);
input s,i;
output [1:0] y;

assign y[0]=i&(~s);
assign y[1]=i&s;

endmodule
module demux_1to8(s,i,y);
input [2:0] s;
input i;
output [7:0] y;

wire [1:0] w1;
wire [3:0] w2;

demux_1to2 d1(s[2],i,w1);

demux_1to2 d2(s[1],w1[0],w2[0:1]);
demux_1to2 d3(s[1],w1[1],w2[2:3]);

demux_1to2 d4(s[0],w2[0],y[1:0]);
demux_1to2 d5(s[0],w2[1],y[3:2]);
demux_1to2 d6(s[0],w2[2],y[5:4]);
demux_1to2 d7(s[0],w2[3],y[7:6]);

endmodule
