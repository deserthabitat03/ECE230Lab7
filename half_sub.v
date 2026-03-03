module half_sub(

    // delcare inputs and outputs for half adder

    input A,B,
    output Y,borrow
    
);
    
    // logic for output and borrow variables
    assign Y = (A ^ B);
    assign borrow = (!A & B);
    
endmodule