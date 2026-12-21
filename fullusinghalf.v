module fullusinghalf(a,b,cin,sum,cout);
input a,b,cin;
output sum,cout;
wire s1,c1,c2;
half_adder ha1(s1,c1,a,b);
half_adder ha2(sum,c2,s1,cin);
or o1(cout,c1,c2);
endmodule

module half_adder(s,c,x,y);
input x,y;
output s,c;
assign s=x^y;
assign c=x&y;
endmodule
