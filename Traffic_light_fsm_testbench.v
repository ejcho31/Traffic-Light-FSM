`timescale 100ms/1ms
// 10 is one second
module Traffic_light_fsm_testbench();
reg clk_sig;
reg [1:0] changelight_sig;
reg areset_sig;
wire [1:0] red_sig, green_sig ,yellow_sig;


// what i want to test
// start on state 0 and cycle 4 times so that all states can see all possible inputs from the changlight_sig
//maybe add another cycle where areset interrupts in the middle of a cycle
//cycle 1 : s0(00 01 10)5 s1(00)1 s2(10 00)5 s3(00)1
//cycle 2 : s0(00 01 11)5 s1(01)1 s2(01)5 s3(01)1
//cycle 3 : s0(01 00 10)5 s1(10)1 s2(11)5 s3(10)1
//cycle 4 : s0(01 00 11)5 s1(11)1 s2(10 01)5 s3(11)1
//might be a better way to do this not manually but idk
//LEARN SYSVERILOG SOON

initial begin
clk_sig = 0;
areset_sig = 0;//dunno if i have to do this since it checks posedge of clock verify this later
#10;
areset_sig = 1; // start high after a second to sync rest of this initial block with clock
#10;
areset_sig = 0;
changelight_sig = 0;
#10;
//cycle1
changelight_sig = 1;
#50;
changelight_sig = 2;
#50;
changelight_sig = 0;
#10;
changelight_sig = 2;
#50;
changelight_sig = 0;
#50;
changelight_sig = 0;
#10;
//cycle2
changelight_sig = 0;
#50;
changelight_sig = 1;
#50;
changelight_sig = 3;
#50;
changelight_sig = 1;
#10;
changelight_sig = 1;
#50;
changelight_sig = 1;
#10;
//cycle3
changelight_sig = 1;
#50;
changelight_sig = 0;
#50;
changelight_sig = 2;
#50;
changelight_sig = 2;
#10;
changelight_sig = 3;
#50;
changelight_sig = 2;
#10;
//cycle4
changelight_sig = 1;
#50;
changelight_sig = 0;
#50;
changelight_sig = 3;
#50;
changelight_sig = 3;
#10;
changelight_sig = 2;
#50;
changelight_sig = 1;
#50;
changelight_sig = 3;
#10;
areset_sig = 1;
//figure out the correct delay timing thing so signals read properly
end

always begin
#5 clk_sig = ~clk_sig;//1hz clk  
end



Traffic_light_fsm Traffic_light_fsm_inst
(
	.changelight(changelight_sig) ,	// input [1:0] changelight_sig
	.clk(clk_sig) ,	// input  clk_sig
	.areset(areset_sig) ,	// input  areset_sig
	.red(red_sig) ,	// output [1:0] red_sig
	.green(green_sig) ,	// output [1:0] green_sig
	.yellow(yellow_sig) 	// output [1:0] yellow_sig
);


endmodule