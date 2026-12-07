module tb_elevator_fsm;

reg clk;
reg reset;
reg [1:0] current_floor;
reg [1:0] target_floor;
reg door_timer_done;

wire up;
wire down;
wire door_open;

elevator_fsm DUT(
    .clk(clk),
    .reset(reset),
    .current_floor(current_floor),
    .target_floor(target_floor),
    .door_timer_done(door_timer_done),
    .up(up),
    .down(down),
    .door_open(door_open)
);

// Clock generation
initial begin
    clk = 0;
    forever #5 clk = ~clk;
end

// Waveform generation
initial begin
    $dumpfile("dump.vcd");
    $dumpvars(0, tb_elevator_fsm);
end

initial begin

    $monitor("Time=%0t Current=%d Target=%d UP=%b DOWN=%b DOOR=%b",
    $time, current_floor, target_floor, up, down, door_open);

    // Reset
    reset = 1;
    current_floor = 0;
    target_floor = 2;
    door_timer_done = 0;

    #10 reset = 0;

    // Move from floor 1 to floor 2
    #10 current_floor = 1;
    #10 current_floor = 2;

    // Door open
    #10 door_timer_done = 1;
    #10 door_timer_done = 0;

    // Move from floor 3 to floor 1
    #10 target_floor = 0;
    #10 current_floor = 1;
    #10 current_floor = 0;

    // Door open
    #10 door_timer_done = 1;
    #10 door_timer_done = 0;

    #20 $finish;

end

endmodule
