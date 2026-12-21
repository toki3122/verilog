module mux2(
    input a, b, s,
    output y
);
    assign y = s ? b : a;
endmodule

module mux4(
    input [3:0] d,
    input [1:0] s,
    output y
);
    wire y1, y2;

    mux2 M1(d[0], d[1], s[0], y1);
    mux2 M2(d[2], d[3], s[0], y2);
    mux2 M3(y1, y2, s[1], y);
endmodule
