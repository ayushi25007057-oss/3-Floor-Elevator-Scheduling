module tb_priority_encoder;

reg [2:0] request;
wire [1:0] floor;
wire valid;

// DUT (Design Under Test)

priority_encoder DUT(
    .request(request),
    .floor(floor),
    .valid(valid)
);

// Waveform Generation

initial begin
    $dumpfile("dump.vcd");
    $dumpvars(0, tb_priority_encoder);
end

// Input Testing

initial begin

    $monitor("Time=%0t Request=%b Floor=%b Valid=%b",
              $time, request, floor, valid);

    request = 3'b000;
    #10;

    request = 3'b001;
    #10;

    request = 3'b010;
    #10;

    request = 3'b100;
    #10;

    request = 3'b111;
    #10;

    request = 3'b011;
    #10;

    request = 3'b110;
    #10;

    request = 3'b101;
    #10;

    $finish;

end

endmodule
