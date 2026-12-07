module elevator_fsm(
    input clk,
    input reset,
    input [1:0] current_floor,
    input [1:0] target_floor,
    input request_valid,
    input door_timer_done,

    output reg up,
    output reg down,
    output reg door_open
);

    // State encoding
    parameter IDLE      = 2'b00;
    parameter MOVE_UP   = 2'b01;
    parameter MOVE_DOWN = 2'b10;
    parameter DOOR_OPEN = 2'b11;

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

            // IDLE state
            IDLE: begin
                if (request_valid) begin

                    if (current_floor < target_floor)
                        next_state = MOVE_UP;

                    else if (current_floor > target_floor)
                        next_state = MOVE_DOWN;

                    else
                        next_state = DOOR_OPEN;
                end
                else
                    next_state = IDLE;
            end

            // Move upward
            MOVE_UP: begin
                if ((current_floor + 1'b1) >= target_floor)
                    next_state = DOOR_OPEN;
                else
                    next_state = MOVE_UP;
            end

            // Move downward
            MOVE_DOWN: begin
                if (current_floor <= (target_floor + 1'b1))
                    next_state = DOOR_OPEN;
                else
                    next_state = MOVE_DOWN;
            end

            // Door open state
            DOOR_OPEN: begin
                if (door_timer_done)
                    next_state = IDLE;
                else
                    next_state = DOOR_OPEN;
            end

            default: begin
                next_state = IDLE;
            end

        endcase

    end

    // Output logic
    always @(*) begin

        up = 1'b0;
        down = 1'b0;
        door_open = 1'b0;

        case (state)

            MOVE_UP: begin
                up = 1'b1;
            end

            MOVE_DOWN: begin
                down = 1'b1;
            end

            DOOR_OPEN: begin
                door_open = 1'b1;
            end

            default: begin
                up = 1'b0;
                down = 1'b0;
                door_open = 1'b0;
            end

        endcase

    end

endmodule
