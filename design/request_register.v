module request_register(
    input clk,
    input reset,
    input [2:0] floor_call,
    input [2:0] clear_request,
    output reg [2:0] request
);

always @(posedge clk or posedge reset)
begin

    if(reset)
        request <= 3'b000;

    else
        request <= (request & ~clear_request) | floor_call;

end

endmodule
