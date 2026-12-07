module up_down_counter(
    input clk,
    input reset,
    input up,
    input down,
    output reg [1:0] floor
);

always @(posedge clk or posedge reset)
begin
    if(reset)
        floor <= 2'b00;

    else if(up && !down) begin
        if(floor < 2'b10)
            floor <= floor + 1'b1;
    end

    else if(down && !up) begin
        if(floor > 2'b00)
            floor <= floor - 1'b1;
    end
end

endmodule
