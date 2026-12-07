module tb_up_down_counter;

reg clk;
reg reset;
reg up;
reg down;

wire [1:0] floor;

up_down_counter DUT(
    .clk(clk),
    .reset(reset),
    .up(up),
    .down(down),
    .floor(floor)
);

initial begin
    clk = 0;
    forever #5 clk = ~clk;
end

initial begin
    $dumpfile("dump.vcd");
    $dumpvars(0, tb_up_down_counter);
end

initial begin

    $monitor("Time=%0t UP=%b DOWN=%b FLOOR=%b",
             $time, up, down, floor);

    reset = 1;
    up = 0;
    down = 0;

    #10 reset = 0;

    // Floor 1 to Floor 2
    #10 up = 1;
    #10 up = 0;

    // Floor 2 to Floor 3
    #10 up = 1;
    #10 up = 0;

    // Floor 3 limit check
    #10 up = 1;
    #10 up = 0;

    // Floor 3 to Floor 2
    #10 down = 1;
    #10 down = 0;

    // Floor 2 to Floor 1
    #10 down = 1;
    #10 down = 0;

    // Floor 1 limit check
    #10 down = 1;
    #10 down = 0;

    #20 $finish;

end

endmodule
