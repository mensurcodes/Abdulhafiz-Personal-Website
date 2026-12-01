module lock_fsm(
input wire clk,
input wire rst,
input wire ent,
input wire[3:0] digit,
output wire unlocked,
output wire wrong
);

localparam PASS = 4'd0;
localparam MORE3_OK = 4'd1;
localparam MORE3_BAD = 4'd2;
localparam MORE2_OK = 4'd3;
localparam MORE2_BAD = 4'd4;
localparam MORE1_OK = 4'd5;
localparam MORE1_BAD = 4'd6;
localparam CORRECT = 4'd7;
localparam INCORRECT = 4'd8;

reg[3:0] state;
//current state (the flip flops)

reg[3:0] next_state;
//clock tick
//where we go on the next clock tick

always @(posedge clk) begin
    if (rst)
        state <= PASS;
    else
        state <= next_state;
end

always @(*) begin
next_state = state;

case(state)

PASS:
if(ent) begin
if(digit == 4'd1)
next_state = MORE3_OK;
else next_state = MORE3_BAD;
end


MORE3_OK:
if(ent) begin
if(digit == 4'd9)
next_state = MORE2_OK;
else next_state = MORE2_BAD;
end


MORE3_BAD:
if(ent) begin
next_state = MORE2_BAD;
end

MORE2_OK:  
if(ent) begin
if(digit == 4'd9)
next_state = MORE1_OK;
else next_state = MORE1_BAD;
end

MORE2_BAD:
if(ent) begin
next_state = MORE1_BAD;
end

MORE1_OK:
if(ent) begin
if(digit == 4'd7)
next_state = CORRECT;
else next_state = INCORRECT;
end

MORE1_BAD:   
if(ent) begin
next_state = INCORRECT;
end

CORRECT, INCORRECT: next_state = state;  
// stay until reset

default: 
next_state = PASS;
endcase

end

assign unlocked = (state == CORRECT);
assign wrong = (state == INCORRECT);
endmodule
