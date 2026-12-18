module abs_distance(
   input [2:0] floor_a,
   input [2:0] floor_b,
   output[3:0] dist
);
//for preventing overflow first 
// add 1 more bit to make them
// 4 bit unsigned integers
wire [3:0] a_ext = {1'b0,floor_a};
wire [3:0] b_ext = {1'b0,floor_b};

wire [3:0] b_not;
wire [3:0] diff;
wire [3:0] c1; 

//for 2's_Complement we need to not B's digits
not(b_not[0],b_ext[0]);
not(b_not[1],b_ext[1]);
not(b_not[2],b_ext[2]);
not(b_not[3],b_ext[3]);
//full adder for the summation of bit0-4
full_adder fa_sum_b0(.a(a_ext[0]),.b(b_not[0]),.cin(1'b1),.sum(diff[0]),.cout(c1[0]));
full_adder fa_sum_b1(.a(a_ext[1]),.b(b_not[1]),.cin(c1[0]),.sum(diff[1]),.cout(c1[1]));
full_adder fa_sum_b2(.a(a_ext[2]),.b(b_not[2]),.cin(c1[1]),.sum(diff[2]),.cout(c1[2]));
full_adder fa_sum_b3(.a(a_ext[3]),.b(b_not[3]),.cin(c1[2]),.sum(diff[3]),.cout(c1[3]));
//so we calculated the diff


//#condition: diff is negative
//calculating the 2's_Complement of the diff when it is negative
wire [3:0] diff_not;
wire [3:0] neg_diff;
wire [3:0] c2; 

not(diff_not[0], diff[0]);
not(diff_not[1], diff[1]);
not(diff_not[2], diff[2]);
not(diff_not[3], diff[3]);

full_adder fa_neg0(.a(diff_not[0]),.b(1'b0),.cin(1'b1),.sum(neg_diff[0]),.cout(c2[0]));
full_adder fa_neg1(.a(diff_not[1]),.b(1'b0),.cin(c2[0]),.sum(neg_diff[1]),.cout(c2[1]));
full_adder fa_neg2(.a(diff_not[2]),.b(1'b0),.cin(c2[1]),.sum(neg_diff[2]),.cout(c2[2]));
full_adder fa_neg3(.a(diff_not[3]),.b(1'b0),.cin(c2[2]),.sum(neg_diff[3]),.cout(c2[3]));

//now we should choose the positive one
//Based on the MSB of the diff(diff[3])
mux_2to1_4bit mux_sel(
  .in0(diff),
  .in1(neg_diff),
  .sel(diff[3]),
  .out(dist)
);

endmodule