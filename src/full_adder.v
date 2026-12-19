module full_adder(
  input a,
  input b,
  input cin,
  output sum,
  output cout
);
wire xor1, and1, and2, and3;
//to_sum
xor(xor1,a,b);
xor(sum,cin,xor1);
//to_carry
and(and1,a,b);
and(and2,cin,a);
and(and3,cin,b);
or(cout,and1,and2,and3);

endmodule