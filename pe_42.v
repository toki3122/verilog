module pe_42(y,v,x);
input [3:0]x;
output reg [1:0]y;
output reg v;
always@ *
begin
	casex(x)
		4'b0001:
			begin
				y=2'b00;
				v=1;
			end
		4'b001x:
			begin
				y=2'b01;
				v=1;
			end
		4'b01xx:
			begin
				y=2'b10;
				v=1;
			end
		4'b1xxx:
			begin
				y=2'b11;
				v=1;
			end
		default:
			begin
				y=2'bx;
				v=0;
			end
	endcase
end
endmodule