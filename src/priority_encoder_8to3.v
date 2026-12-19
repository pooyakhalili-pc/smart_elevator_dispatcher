module priority_encoder_8to3(
    input [7:0] req_floors,
    output reg [2:0] target_floor,
    output reg req_valid
);
    always @(*) begin
        req_valid = 1'b1;
        if (req_floors[7])      target_floor = 3'd7;
        else if (req_floors[6]) target_floor = 3'd6;
        else if (req_floors[5]) target_floor = 3'd5;
        else if (req_floors[4]) target_floor = 3'd4;
        else if (req_floors[3]) target_floor = 3'd3;
        else if (req_floors[2]) target_floor = 3'd2;
        else if (req_floors[1]) target_floor = 3'd1;
        else if (req_floors[0]) target_floor = 3'd0;
        else begin
            target_floor = 3'd0;
            req_valid = 1'b0;
        end
    end
endmodule