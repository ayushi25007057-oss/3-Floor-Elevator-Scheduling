module elevator_fsm(
    input clk,
    input reset,
    input [1:0] current_floor,
    input [1:0] target_floor,
    input door_timer_done,
    output reg up,
    output reg down,
    output reg door_open
);

parameter IDLE      = 2'b00,
          MOVE_UP   = 2'b01,
          MOVE_DOWN = 2'b10,
          DOOR_OPEN = 2'b11;

reg [1:0] state, next_state;

// State register
always @(posedge clk or posedge reset) begin
    if (reset)
        state <= IDLE;
    else
        state <= next_state;
end

// Next state logic
always @(*) begin

    next_state = state;

    case (state)

        IDLE: begin
            if (current_floor < target_floor)
                next_state = MOVE_UP;
            else if (current_floor > target_floor)
                next_state = MOVE_DOWN;
            else
                next_state = IDLE;
        end

        MOVE_UP: begin
            if (current_floor == target_floor)
                next_state = DOOR_OPEN;
        end

        MOVE_DOWN: begin
            if (current_floor == target_floor)
                next_state = DOOR_OPEN;
        end

        DOOR_OPEN: begin
            if (door_timer_done)
                next_state = IDLE;
        end

        default: next_state = IDLE;

    endcase

end

// Output logic
always @(*) begin

    up = 0;
    down = 0;
    door_open = 0;

    case (state)

        MOVE_UP: begin
            up = 1;
        end

        MOVE_DOWN: begin
            down = 1;
        end

        DOOR_OPEN: begin
            door_open = 1;
        end

        default: begin
            up = 0;
            down = 0;
            door_open = 0;
        end

    endcase

end

endmodule
