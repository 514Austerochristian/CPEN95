`timescale 1ns/1ps

module smart_unlock_tb;

    // Testbench signals
    reg inA, inB, inC;
    wire outU, outW;

    // Instantiate the Unit Under Test (UUT)
    smart_unlock_system uut (
        .outU(outU),
        .outW(outW),
        .inA(inA),
        .inB(inB),
        .inC(inC)
    );

    initial begin
        // Display header
        $display("Time | inA inB inC | outU outW");
        $display("--------------------------------");

        // Apply all input combinations (3 inputs → 8 cases)
        inA = 0; inB = 0; inC = 0; #10;
        $display("%4t |  %b   %b   %b  |   %b    %b", $time, inA, inB, inC, outU, outW);

        inA = 0; inB = 0; inC = 1; #10;
        $display("%4t |  %b   %b   %b  |   %b    %b", $time, inA, inB, inC, outU, outW);

        inA = 0; inB = 1; inC = 0; #10;
        $display("%4t |  %b   %b   %b  |   %b    %b", $time, inA, inB, inC, outU, outW);

        inA = 0; inB = 1; inC = 1; #10;
        $display("%4t |  %b   %b   %b  |   %b    %b", $time, inA, inB, inC, outU, outW);

        inA = 1; inB = 0; inC = 0; #10;
        $display("%4t |  %b   %b   %b  |   %b    %b", $time, inA, inB, inC, outU, outW);

        inA = 1; inB = 0; inC = 1; #10;
        $display("%4t |  %b   %b   %b  |   %b    %b", $time, inA, inB, inC, outU, outW);

        inA = 1; inB = 1; inC = 0; #10;
        $display("%4t |  %b   %b   %b  |   %b    %b", $time, inA, inB, inC, outU, outW);

        inA = 1; inB = 1; inC = 1; #10;
        $display("%4t |  %b   %b   %b  |   %b    %b", $time, inA, inB, inC, outU, outW);

        $finish;
    end

    // Enable waveform dump for GTKWave
    initial begin
        $dumpfile("smart_unlock.vcd");
        $dumpvars(0, smart_unlock_tb);
    end

endmodule
