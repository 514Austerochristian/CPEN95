module smart_unlock_system(outU, outW, inA, inB, inC);
    // Port Definitions
    input inA, inB, inC;
    output outU, outW;

    // Internal wires
    wire and_out, or_out;
    wire and_outW1, and_outW2;
    wire notA, notB, notC;

    // Logic gates
    and gate_and1(and_out, inA, inC);
    or  gate_or1(or_out, and_out, inB);
    assign outU = or_out;   // Connect to output U

    not gate_notA(notA, inA);
    not gate_notB(notB, inB);
    not gate_notC(notC, inC);

    and gate_and2(and_outW1, notA, inC);
    and gate_and3(and_outW2, inA, notC);
    or  gate_or2(outW, and_outW1, and_outW2, notB);

endmodule
