module elevator_top(
    input clk,
    input reset,
    input [2:0] floor_call,
    input door_timer_done,

    output reg [1:0] current_floor,
    output [1:0] target_floor,
    output request_valid,
    output up,
    output down,
    output door_open,
    output [2:0] pending_requests
);

    wire [2:0] clear_request;

    // Priority Encoder
    priority_encoder PE (
        .request(pending_requests),
        .floor(target_floor),
        .valid(request_valid)
    );

    // Request Register
    request_register RR (
        .clk(clk),
        .reset(reset),
        .floor_call(floor_call),
        .clear_request(clear_request),
        .request(pending_requests)
    );

    // Clear served request
    assign clear_request =
        (door_open && request_valid) ?
        (3'b001 << target_floor) : 3'b000;

    // Elevator FSM
    elevator_fsm FSM (
        .clk(clk),
        .reset(reset),
        .current_floor(current_floor),
        .target_floor(target_floor),
        .request_valid(request_valid),
        .door_timer_done(door_timer_done),
        .up(up),
        .down(down),
        .door_open(door_open)
    );

    // Floor Counter
    always @(posedge clk or posedge reset) begin

        if (reset)
            current_floor <= 2'b00;

        else if (up && current_floor < 2)
            current_floor <= current_floor + 1'b1;

        else if (down && current_floor > 0)
            current_floor <= current_floor - 1'b1;

    end

endmodule
