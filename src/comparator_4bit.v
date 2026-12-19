module comparator_4bit(
    input [3:0] a,
    input [3:0] b,
    output a_gt_b,
    output a_eq_b,
    output a_lt_b
);
    wire nb3, nb2, nb1, nb0;
    wire x3, x2, x1, x0;
    wire w3, w2, w1, w0;

    not (nb3, b[3]);
    not (nb2, b[2]);
    not (nb1, b[1]);
    not (nb0, b[0]);

    xnor (x3, a[3], b[3]);
    xnor (x2, a[2], b[2]);
    xnor (x1, a[1], b[1]);
    xnor (x0, a[0], b[0]);

    and (w3, a[3], nb3);
    and (w2, x3, a[2], nb2);
    and (w1, x3, x2, a[1], nb1);
    and (w0, x3, x2, x1, a[0], nb0);

    or  (a_gt_b, w3, w2, w1, w0);
    and (a_eq_b, x3, x2, x1, x0);
    nor (a_lt_b, a_gt_b, a_eq_b);
endmodule