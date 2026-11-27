//this is a traffic light finite state machine 
//made by eric cho
module Traffic_light_fsm (
input [1:0] changelight,
input clk,
input areset,
output [1:0] red,
output [1:0] green,
output [1:0] yellow
);
//light[1] is north south light[0] is east west


//state registors
reg[1:0] state, next_state;

//state params
parameter s0 = 0; //delay 5s
parameter s1 = 1; //delay 1s
parameter s2 = 2; //delay 5s
parameter s3 = 3; //delay 1s

//state counter wires that will go to mux 
//wire [2:0] s0_counter, s1_counter,s2_counter,s3_counter;
//do i even use this?

//input bit definition
//no traffic = 00;
//north traffic = 01;
//east traffic = 10;
//both = 11;

//make wires and instantiate the counter
wire [2:0] timertarget;
wire allowstateswitch;
counter_3bit state_timer(.clk(clk),.areset(areset),.target(timertarget),.done(allowstateswitch));

//state transition logic
//add delay counter later test first with varied clock maybe
//maybe add more parameters inn the if statements to check if the counter restarted before assigning next state to something <-- dont do this causes multiple constant driver error
//make indivisual counters for each state to only allow state change when counter resets
//can make one counter and change the modulus based off the state for all states
always @(*) begin
next_state = state;//latch prevention but it should latch? i dunno
if (allowstateswitch) begin

case(state)
	s0: begin
		
		// at state 0 the next state depends only on the msb of changelight input
		if(changelight[1]==1)begin
			next_state = s1; //if there is east traffic the switch states
		end
		else begin
			next_state = s0; //no east traffic then stay same state
		end
	end
	s1: begin
		next_state = s2;
		end
	s2: begin
		if(changelight == 2'b10)begin //same state only when east traffic
			next_state = s2; 
		end
		else begin
			next_state = s3; //any other condition goes to the next state
		end
	end
	s3: begin
		next_state = s0; //this one only goes to the next state
	end
	default: next_state = state;
endcase
end
end

//next state assignment
always @(posedge clk or posedge areset) begin
	if (areset) begin //asynchronous reset make sure to start with this high to set registors and clock
		state <= s0;
	end
	else begin
		state <= next_state; //change state at clock
	end
	
	
end

//assign outputs based off state
//make karnuagh map for this <-- no need logic is symple
assign red = {state == s3|state == s2,state == s0|state == s1};
assign green = {state == s0, state == s2};
assign yellow = {state == s1, state == s3};

//assign the target based on state do conditional assignment or redo in alwayscomb block maybe
assign timertarget = (state == s0 | state == s2)? 3'd4 : 3'd0; //its delayed 1 clock signal so decrease by one

endmodule


//3 bit counter for each state
//counts from 0-target drive reset when we want and wire the output to a mux to allow state change
//add a target number input so that the clock will automatically reset when it counts to that number
// add an output that tells when the clock resets and this output will allow the state to switch
//change target when state changes or have the target be a wire connected to a mux that depends on the current state
module counter_3bit(
	input clk,
	input areset,
	input [2:0] target,
	output done
	);
	
	reg [2:0] q;
	assign done = (q == target);
	
	always @(posedge clk or posedge areset) begin
		if (areset) begin
			q <= 0;
		end else if(q == target) begin
			q <= 0;
		end
		else begin
			q <= q+1;
		end
	end
endmodule