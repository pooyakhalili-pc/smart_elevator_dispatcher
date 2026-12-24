module smart_elevator_dispatcher (
    input wire [3:0] pos_a, pos_b,
    input wire busy_a, busy_b,
    input wire [7:0] req_floors,
    output wire req_valid,
    output wire selected_elev,
    output wire [3:0] target_floor,
    output wire [3:0] distance,
    output reg [1:0] direction
);
    wire [2:0] tf;
    wire [3:0] el1_dist, el2_dist;
    wire [3:0] elev_pos;
    wire gt, eq, lt;
    wire gt2, eq2, lt2;
    wire temp_req;
    wire [3:0] raw_dist;
    reg sel_reg;
    priority_encoder_8to3 pr (
        .req_floors(req_floors),
        .target_floor(tf),
        .req_valid(temp_req)
    );
    assign req_valid = temp_req & ~(busy_a & busy_b);
    assign target_floor = {1'b0, tf};

    abs_distance elev1_dist (
        .floor_a(pos_a[2:0]),
        .floor_b(tf),
        .dist(el1_dist)
    );

    abs_distance elev2_dist (
        .floor_a(pos_b[2:0]),
        .floor_b(tf),
        .dist(el2_dist)
    );

    comparator_4bit selector (
        .a(el1_dist),
        .b(el2_dist),
        .a_gt_b(gt),
        .a_eq_b(eq),
        .a_lt_b(lt)
    );

    always @(*) begin
        sel_reg = 1'b0;
        if (gt) begin
            if (busy_b == 1'b0)      sel_reg = 1'b1;
            else if (busy_a == 1'b0) sel_reg = 1'b0;
        end
        else begin
            if (busy_a == 1'b0)      sel_reg = 1'b0;
            else if (busy_b == 1'b0) sel_reg = 1'b1;
        end
    end
    assign selected_elev = sel_reg;

    mux_2to1_4bit mux_pos (
        .in0(pos_a),
        .in1(pos_b),
        .sel(selected_elev),
        .out(elev_pos)
    );

    mux_2to1_4bit mux_dist (
        .in0(el1_dist),
        .in1(el2_dist),
        .sel(selected_elev),
        .out(raw_dist)
    );
    mux_2to1_4bit mux_validator_disy (
        .in0(4'd0),
        .in1(raw_dist),
        .sel(req_valid),
        .out(distance)
    );

    comparator_4bit dir_selector (
        .a(target_floor),
        .b(elev_pos),
        .a_gt_b(gt2),
        .a_eq_b(eq2),
        .a_lt_b(lt2)
    );

    always @(*) begin
        if (busy_a && busy_b)
            direction = 2'b11;
        else if (!temp_req)
            direction = 2'b00;
        else if (gt2)
            direction = 2'b01;
        else if (eq2)
            direction = 2'b00;
        else
            direction = 2'b10;
    end
endmodule