module mux4_decoder(s,i,y);
input [1:0] s;
input [3:0] i;
output y;

wire [3:0] d;

dec24 D1(s,1'b1,d);

assign y=(d[0]&i[0])|
         (d[1]&i[1])|
         (d[2]&i[2])|
         (d[3]&i[3]);

endmodule
