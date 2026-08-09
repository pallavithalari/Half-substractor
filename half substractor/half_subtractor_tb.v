`timescale 1ns/1ps

module half_subtractor_tb;

    reg A;
    reg B;

    wire Diff;
    wire Borrow;

    // Instantiate Half Subtractor
    half_subtractor uut (
        .A(A),
        .B(B),
        .Diff(Diff),
        .Borrow(Borrow)
    );

    initial begin

        // Generate waveform file
        $dumpfile("half_subtractor.vcd");
        $dumpvars(0, half_subtractor_tb);

        // Display output
        $monitor("Time = %0t ns | A = %b | B = %b | Diff = %b | Borrow = %b",
                 $time, A, B, Diff, Borrow);

        // Test 1: 0 - 0
        A = 1'b0;
        B = 1'b0;
        #10;

        // Test 2: 0 - 1
        A = 1'b0;
        B = 1'b1;
        #10;

        // Test 3: 1 - 0
        A = 1'b1;
        B = 1'b0;
        #10;

        // Test 4: 1 - 1
        A = 1'b1;
        B = 1'b1;
        #10;

        $finish;

    end

endmodule