module mux_2to1(s,i0,i1,y);
input s,i0,i1;
//output y;
output reg y;
//wire w1,w2,w3;
//not n1(w1,s);
//and a1(w2,w1,i0);
//and a2(w3,s,i1);
//or o1(y,w2,w3);
//assign w1=~s;
//assign w2=w1&i0;
//assign w3=s&i1;
//assign y=w2|w3;
//assign y=(~s&i0)|(s&i1);
always @(s,i0,i1)
begin
	if(s==0)
		y=i0;
	else if(s==1)
		y=i1;
	else
		y=0;
end
endmodule