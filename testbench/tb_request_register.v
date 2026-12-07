module tb_request_register;

reg clk;
reg reset;
reg [2:0] floor_call;
reg [2:0] clear_request;

wire [2:0] request;

request_register DUT(
    .clk(clk),
    .reset(reset),
    .floor_call(floor_call),
    .clear_request(clear_request),
    .request(request)
);

initial begin
    clk = 0;
    forever #5 clk = ~clk;
end

initial begin
    $dumpfile("dump.vcd");
    $dumpvars(0, tb_request_register);
end

initial begin

    $monitor("Time=%0t Floor_Call=%b Clear=%b Request=%b",
             $time, floor_call, clear_request, request);

    reset = 1;
    floor_call = 0;
    clear_request = 0;

    #10 reset = 0;

    #10 floor_call = 3'b011;
    #10 floor_call = 3'b000;

    #10 clear_request = 3'b001;
    #10 clear_request = 3'b000;

    #10 floor_call = 3'b100;
    #10 floor_call = 3'b000;

    #20 $finish;

end

endmodule
