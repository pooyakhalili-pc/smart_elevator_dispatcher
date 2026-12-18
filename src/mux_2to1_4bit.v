module mux_2to1_4bit(
  input [3:0]in0,
  input [3:0]in1,
  input sel,
  output [3:0]out
);
wire notsel; 
not(notsel,sel);

wire and1,and2,and3,and4,and5,and6,and7,and8;

//and_for_bit_0
and(and1,in0[0],notsel);
and(and2,in1[0],sel);
or(out[0],and1,and2);
//and_for_bit_1
and(and3,in0[1],notsel);
and(and4,in1[1],sel);
or(out[1],and3,and4);
//and_for_bit_2
and(and5,in0[2],notsel);
and(and6,in1[2],sel);
or(out[2],and5,and6);
//and_for_bit_3(msb)
and(and7,in0[3],notsel);
and(and8,in1[3],sel);
or(out[3],and7,and8);

endmodule