
module tb_floor_decoder;

reg [1:0] floor;
wire [6:0] seg;

floor_decoder DUT(
    .floor(floor),
    .seg(seg)
);

initial begin

    $dumpfile("dump.vcd");
    $dumpvars(0, tb_floor_decoder);

    $monitor("Time=%0t Floor=%b Segment=%b",
             $time, floor, seg);

    // Floor 1
    floor = 2'b00;
    #10;

    // Floor 2
    floor = 2'b01;
    #10;

    // Floor 3
    floor = 2'b10;
    #10;

    // Invalid floor
    floor = 2'b11;
    #10;

    $finish;

end

endmodule
