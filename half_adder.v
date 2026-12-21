module half_adder(s,c,x,y);
input x,y;
output s,c;
//xor s1(s,x,y);
//and c1(c,x,y);
assign s=x^y;
assign c=x&y;
endmodule