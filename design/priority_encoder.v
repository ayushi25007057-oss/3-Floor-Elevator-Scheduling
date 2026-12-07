module priority_encoder(
    input [2:0] request,
    output reg [1:0] floor,
    output reg valid
);

always @(*) begin

    valid = 1'b1;

    if(request[2])
        floor = 2'b10;

    else if(request[1])
        floor = 2'b01;

    else if(request[0])
        floor = 2'b00;

    else begin
        floor = 2'b00;
        valid = 1'b0;
    end

end

endmodule
