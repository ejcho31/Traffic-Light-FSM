module Traffic_light_board(
input wire clk66mhz,
input wire resetbutton,
input wire [1:0]changelightsignal,
output wire [1:0] red, green, yellow

);
//counter and clock register
integer counter;
reg onesecclk;
initial begin 
onesecclk = 0;
counter = 0;
end
always@(posedge clk66mhz)begin
counter = counter + 1;
onesecclk <= 0;
if (counter == 66000000) begin
	onesecclk <= 1;// this will pulse high once every second which will tell the counter in the fsm to tick
	counter = 0;
end
end

Traffic_light_fsm Traffic_light_fsm_inst
(
	.changelight(changelightsignal) ,	// input [1:0] changelight_sig
	.clk(onesecclk) ,	// input  clk_sig
	.areset(~resetbutton) ,	// input  areset_sig
	.red(red) ,	// output [1:0] red_sig
	.green(green) ,	// output [1:0] green_sig
	.yellow(yellow) 	// output [1:0] yellow_sig
);

endmodule