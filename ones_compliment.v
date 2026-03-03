// module for ones_compliment

module ones_compliment(

    input A0,A1,A2,A3,B0,B1,B2,B3,
    output Y0,Y1,Y2,Y3
    
);

    wire [7:0] carry;
    wire [3:0] tempSum;

    //bit 0 adder
    full_adder full_adder_inst0(
    .Cin(1'b0),
    .A(A0),
    .B(B0),
    .Cout(carry[0]),
    .Y(tempSum[0])

    );
    
    //bit 1 adder
    full_adder full_adder_inst1(
    .Cin(carry[0]),
    .A(A1),
    .B(B1),
    .Cout(carry[1]),
    .Y(tempSum[1])

    );
    
    //bit 2 adder
    full_adder full_adder_inst2(
    .Cin(carry[1]),
    .A(A2),
    .B(B2),
    .Cout(carry[2]),
    .Y(tempSum[2])

    );
    
    //bit 3 adder
    full_adder full_adder_inst3(
    .Cin(carry[2]),
    .A(A3),
    .B(B3),
    .Cout(carry[3]),
    .Y(tempSum[3])

    );
    
    //second adder set for adding the carry (if theres a carry)
    
    // adds carry over from MSB of output
    full_adder full_adder_ones0(
    .Cin(1'b0), .A(carry[3]), .B(tempSum[0]), .Cout(carry[4]), .Y(Y0)
    );
    
    full_adder full_adder_ones1(
    .Cin(carry[4]), .A(1'b0), .B(tempSum[1]), .Cout(carry[5]), .Y(Y1)
    );
    
    full_adder full_adder_ones2(
    .Cin(carry[5]), .A(1'b0), .B(tempSum[2]), .Cout(carry[6]), .Y(Y2)
    );
    
    full_adder full_adder_ones3(
    .Cin(carry[6]), .A(1'b0), .B(tempSum[3]), .Cout(carry[7]), .Y(Y3)
    );
    
    

endmodule