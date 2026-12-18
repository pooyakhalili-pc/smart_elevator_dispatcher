`timescale 1ns/1ps

module tb_abs_distance;
reg  [2:0] floor_a;
reg  [2:0] floor_b;
wire [3:0] dist;

// Instantiate the Unit Under Test (UUT)
abs_distance uut (
.floor_a(floor_a),
.floor_b(floor_b),
.dist(dist)
);

initial begin
$display("time | floor_a | floor_b | dist | case");
$display("-----------------------------------------");

// Case 1: a > b
floor_a = 3'd5; floor_b = 3'd2; #10;
$display("%4t |    %0d    |    %0d    |  %2d  | a > b (expected 3)", $time, floor_a, floor_b, dist);

// Case 2: a < b
floor_a = 3'd1; floor_b = 3'd6; #10;
$display("%4t |    %0d    |    %0d    |  %2d  | a < b (expected 5)", $time, floor_a, floor_b, dist);

// Case 3: a == b
floor_a = 3'd4; floor_b = 3'd4; #10;
$display("%4t |    %0d    |    %0d    |  %2d  | a == b (expected 0)", $time, floor_a, floor_b, dist);

// Case 4: Maximum difference (a = 7, b = 0)
floor_a = 3'd7; floor_b = 3'd0; #10;
$display("%4t |    %0d    |    %0d    |  %2d  | max a > b (expected 7)", $time, floor_a, floor_b, dist);

// Case 5: Maximum difference reversed (a = 0, b = 7)
floor_a = 3'd0; floor_b = 3'd7; #10;
$display("%4t |    %0d    |    %0d    |  %2d  | max a < b (expected 7)", $time, floor_a, floor_b, dist);

// Case 6: Both inputs zero
floor_a = 3'd0; floor_b = 3'd0; #10;
$display("%4t |    %0d    |    %0d    |  %2d  | zero (expected 0)", $time, floor_a, floor_b, dist);

$stop;
end
endmodule