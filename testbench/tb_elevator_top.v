`timescale 1ns/1ps

module tb_elevator_top;

    reg clk;
    reg reset;
    reg [2:0] floor_call;
    reg door_timer_done;

    wire [1:0] current_floor;
    wire [1:0] target_floor;
    wire request_valid;
    wire up;
    wire down;
    wire door_open;
    wire [2:0] pending_requests;

    // DUT instantiation
    elevator_top DUT (
        .clk(clk),
        .reset(reset),
        .floor_call(floor_call),
        .door_timer_done(door_timer_done),
        .current_floor(current_floor),
        .target_floor(target_floor),
        .request_valid(request_valid),
        .up(up),
        .down(down),
        .door_open(door_open),
        .pending_requests(pending_requests)
    );

    // Clock generation
    always #5 clk = ~clk;

    // Door timer simulation task
    task complete_door_timer;
    begin
        wait (door_open == 1'b1);

        repeat(2) @(negedge clk);

        door_timer_done = 1'b1;
        @(negedge clk);
        door_timer_done = 1'b0;
    end
    endtask

    // Test sequence
    initial begin

        $dumpfile("elevator_top.vcd");
        $dumpvars(0, tb_elevator_top);

        clk = 0;
        reset = 1;
        floor_call = 3'b000;
        door_timer_done = 0;

        // Reset
        #20;
        reset = 0;

        // Request floor 2 and floor 0 together
        @(negedge clk);
        floor_call = 3'b101;

        @(negedge clk);
        floor_call = 3'b000;

        // Serve first request (floor 2)
        complete_door_timer();

        // Serve second request (floor 0)
        complete_door_timer();

        // Wait for completion
        repeat(5) @(negedge clk);

        $display("Simulation completed");
        $display("Current Floor = %d", current_floor);
        $display("Pending Requests = %b", pending_requests);

        $finish;

    end

    // Monitor
    initial begin
        $monitor(
            "Time=%0t | Floor=%d | Target=%d | Requests=%b | UP=%b | DOWN=%b | DOOR=%b",
            $time,
            current_floor,
            target_floor,
            pending_requests,
            up,
            down,
            door_open
        );
    end

endmodule
