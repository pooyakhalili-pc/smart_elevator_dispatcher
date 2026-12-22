`timescale 1ns/1ps

module tb_smart_elevator;
    reg  [3:0] pos_a;
    reg  [3:0] pos_b;
    reg        busy_a;
    reg        busy_b;
    reg  [7:0] req_floors;

    wire       req_valid;
    wire       selected_elev;
    wire [3:0] target_floor;
    wire [3:0] distance;
    wire [1:0] direction;

    // Instantiate the Unit Under Test (UUT)
    smart_elevator_dispatcher uut (
        .pos_a(pos_a),
        .pos_b(pos_b),
        .busy_a(busy_a),
        .busy_b(busy_b),
        .req_floors(req_floors),
        .req_valid(req_valid),
        .selected_elev(selected_elev),
        .target_floor(target_floor),
        .distance(distance),
        .direction(direction)
    );

    initial begin
        $display("time | req      | v | posA posB | bA bB | tf | sel | dist | dir | case");
        $display("-----------------------------------------------------------------------------------");

        // 1. Both free, A closer, moving UP (target=5, A=3, B=1)
        pos_a = 4'd3; pos_b = 4'd1; busy_a = 0; busy_b = 0; req_floors = 8'b0010_0000; #10;
        $display("%4t | %b | %b |   %0d    %0d  |  %b  %b |  %0d |  %b  |   %0d  |  %b | Both free, A closer (UP)",
                 $time, req_floors, req_valid, pos_a, pos_b, busy_a, busy_b, target_floor, selected_elev, distance, direction);

        // 2. Both free, B closer, moving DOWN (target=2, A=7, B=4)
        pos_a = 4'd7; pos_b = 4'd4; busy_a = 0; busy_b = 0; req_floors = 8'b0000_0100; #10;
        $display("%4t | %b | %b |   %0d    %0d  |  %b  %b |  %0d |  %b  |   %0d  |  %b | Both free, B closer (DOWN)",
                 $time, req_floors, req_valid, pos_a, pos_b, busy_a, busy_b, target_floor, selected_elev, distance, direction);

        // 3. Both free, equal distance -> tie-break to A (sel=0) (target=4, A=2, B=6)
        pos_a = 4'd2; pos_b = 4'd6; busy_a = 0; busy_b = 0; req_floors = 8'b0001_0000; #10;
        $display("%4t | %b | %b |   %0d    %0d  |  %b  %b |  %0d |  %b  |   %0d  |  %b | Tie distance -> A (UP)",
                 $time, req_floors, req_valid, pos_a, pos_b, busy_a, busy_b, target_floor, selected_elev, distance, direction);

        // 4. A is closer but BUSY, B is free -> select B (target=3, A=3, B=6)
        pos_a = 4'd3; pos_b = 4'd6; busy_a = 1; busy_b = 0; req_floors = 8'b0000_1000; #10;
        $display("%4t | %b | %b |   %0d    %0d  |  %b  %b |  %0d |  %b  |   %0d  |  %b | A busy -> B (DOWN)",
                 $time, req_floors, req_valid, pos_a, pos_b, busy_a, busy_b, target_floor, selected_elev, distance, direction);

        // 5. B is closer but BUSY, A is free -> select A (target=6, A=1, B=5)
        pos_a = 4'd1; pos_b = 4'd5; busy_a = 0; busy_b = 1; req_floors = 8'b0100_0000; #10;
        $display("%4t | %b | %b |   %0d    %0d  |  %b  %b |  %0d |  %b  |   %0d  |  %b | B busy -> A (UP)",
                 $time, req_floors, req_valid, pos_a, pos_b, busy_a, busy_b, target_floor, selected_elev, distance, direction);

        // 6. Selected elevator already at target floor -> STOP (dir=00) (target=4, A=4, B=0)
        pos_a = 4'd4; pos_b = 4'd0; busy_a = 0; busy_b = 0; req_floors = 8'b0001_0000; #10;
        $display("%4t | %b | %b |   %0d    %0d  |  %b  %b |  %0d |  %b  |   %0d  |  %b | Same floor -> STOP",
                 $time, req_floors, req_valid, pos_a, pos_b, busy_a, busy_b, target_floor, selected_elev, distance, direction);

        // 7. Multiple requests pressed -> highest floor wins (floor 7)
        pos_a = 4'd2; pos_b = 4'd6; busy_a = 0; busy_b = 0; req_floors = 8'b1001_0101; #10;
        $display("%4t | %b | %b |   %0d    %0d  |  %b  %b |  %0d |  %b  |   %0d  |  %b | Multi-req -> floor 7",
                 $time, req_floors, req_valid, pos_a, pos_b, busy_a, busy_b, target_floor, selected_elev, distance, direction);

        // 8. Both elevators busy -> dir=11
        pos_a = 4'd2; pos_b = 4'd5; busy_a = 1; busy_b = 1; req_floors = 8'b0000_1000; #10;
        $display("%4t | %b | %b |   %0d    %0d  |  %b  %b |  %0d |  %b  |   %0d  |  %b | Both busy -> dir 11",
                 $time, req_floors, req_valid, pos_a, pos_b, busy_a, busy_b, target_floor, selected_elev, distance, direction);

        // 9. No request -> req_valid=0, dir=11
        pos_a = 4'd2; pos_b = 4'd5; busy_a = 0; busy_b = 0; req_floors = 8'b0000_0000; #10;
        $display("%4t | %b | %b |   %0d    %0d  |  %b  %b |  %0d |  %b  |   %0d  |  %b | No request -> dir 11",
                 $time, req_floors, req_valid, pos_a, pos_b, busy_a, busy_b, target_floor, selected_elev, distance, direction);

        $stop;
    end
endmodule