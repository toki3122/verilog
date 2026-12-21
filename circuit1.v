module circuit1(a,b,c,x,y);
input a,b,c;
output x,y;
assign x=(a^b^c)|a;
assign y=~(x&c&(~c))|c;
endmodule