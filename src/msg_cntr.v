module msg_cntr(
    input [3:0] sent,
    output [14:0] remaining
);


wire A = sent[3];
wire B = sent[2];
wire C = sent[1];
wire D = sent[0];


wire A_not, B_not, C_not, D_not;
not (A_not, A);
not (B_not, B);
not (C_not, C);
not (D_not, D);


wire and1, and2, and3, and4, and5, and6, and7, and8, andk, andm, andz;
wire or1, or2, or3, or4;


and (remaining[14], A_not, B_not, C_not, D_not); // A'B'C'D'
and (remaining[13], A_not, B_not, C_not);        // A'B'C'
and (and1, A_not, B_not, C_not);
and (and2, A_not, B_not, D_not);
or  (remaining[12], and1, and2);                 // A'B'C' + A'B'D'

and (remaining[11], A_not, B_not);               // A'B'
and (and3, A_not, B_not);
and (and4, A_not, C_not, D_not);
or  (remaining[10], and3, and4);                 // A'B' + A'C'D'

and (and5, A_not, B_not);
and (and6, A_not, C_not);
or  (remaining[9], and5, and6);                  // A'B' + A'C'

and (andk, A_not, D_not);
or  (remaining[8], and5, and6, andk);            // A'B' + A'C' + A'D'

not (remaining[7], A);                           // A'
and (and7, B_not, C_not, D_not);
or  (remaining[6], A_not, and7);                 // A' + B'C'D'

and (and8, B_not, C_not);
or  (remaining[5], A_not, and8);                 // A' + B'C'

and (andz, B_not, D_not);
or  (or2, A_not, and8);
or  (remaining[4], or2, andz);                   // (A' + B'C')or2 + B'D'

or  (remaining[3], A_not, B_not);                // A' + B'
or  (or3, A_not, B_not);
and (andm, C_not, D_not);
or  (remaining[2], or3, andm);                   // A' + B' + C'D'

or  (or4, A_not, B_not);
or  (remaining[1], or4, C_not);                  // A' + B' + C'

or  (remaining[0], A_not, B_not, C_not, D_not);  // A' + B' + C' + D'

endmodule