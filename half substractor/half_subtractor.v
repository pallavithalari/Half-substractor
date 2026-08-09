// 1-Bit Half Subtractor

module half_subtractor (
    input  wire A,
    input  wire B,
    output wire Diff,
    output wire Borrow
);

    // Difference
    assign Diff = A ^ B;

    // Borrow
    assign Borrow = ~A & B;

endmodule