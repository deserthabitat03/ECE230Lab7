module twos_compliment(
    //declares inputs and outputs
    input A0,A1,A2,A3,A4,A5,A6,A7,
    output Y0,Y1,Y2,Y3,Y4,Y5,Y6,Y7
);

    wire [7:0] tempBit;
    
    assign tempBit[0] = !A0;
    assign tempBit[1] = !A1;
    assign tempBit[2] = !A2;
    assign tempBit[3] = !A3;
    assign tempBit[4] = !A4;
    assign tempBit[5] = !A5;
    assign tempBit[6] = !A6;
    assign tempBit[7] = !A7;
    
    
    wire [7:0] carry;
    full_adder full_adder_twos0(
    .Cin(1'b0), .A(1'b1), .B(tempBit[0]), .Cout(carry[0]), .Y(Y0)
    );
    
    full_adder full_adder_twos1(
    .Cin(carry[0]), .A(1'b0), .B(tempBit[1]), .Cout(carry[1]), .Y(Y1)
    );
    
    full_adder full_adder_twos2(
    .Cin(carry[1]), .A(1'b0), .B(tempBit[2]), .Cout(carry[2]), .Y(Y2)
    );
    
    full_adder full_adder_twos3(
    .Cin(carry[2]), .A(1'b0), .B(tempBit[3]), .Cout(carry[3]), .Y(Y3)
    );
    
    full_adder full_adder_twos4(
    .Cin(carry[3]), .A(1'b0), .B(tempBit[4]), .Cout(carry[4]), .Y(Y4)
    );
    
    full_adder full_adder_twos5(
    .Cin(carry[4]), .A(1'b0), .B(tempBit[5]), .Cout(carry[5]), .Y(Y5)
    );
    
    full_adder full_adder_twos6(
    .Cin(carry[5]), .A(1'b0), .B(tempBit[6]), .Cout(carry[6]), .Y(Y6)
    );
    
    full_adder full_adder_twos7(
    .Cin(carry[6]), .A(1'b0), .B(tempBit[7]), .Cout(carry[7]), .Y(Y7)
    );
    
endmodule