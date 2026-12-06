module top_module (
    input [15:0] a, b,
    input cin,
    output cout,
    output [15:0] sum
);

    wire [16:0] c;
    genvar i;

    assign c[0] = cin;

    generate
        for (i = 0; i < 16; i = i + 1) begin
            fa FA_inst (
                .a(a[i]),
                .b(b[i]),
                .cin(c[i]),
                .sum(sum[i]),
                .cout(c[i+1])
            );
        end
    endgenerate

    assign cout = c[16];

endmodule

module fa (
    input a, b, cin,
    output cout, sum
);

    assign sum = a ^ b ^ cin;
    assign cout = (a & b) | (b & cin) | (a & cin);

endmodule
