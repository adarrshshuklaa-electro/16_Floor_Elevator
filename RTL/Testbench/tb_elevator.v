module tb_elevator();

reg clk;
reg rst;
reg [3:0] floor_req;
wire move_up, move_down, door_open;

//Instantiate DUT
elevator uut (
.clk(clk),
.rst(rst),
.floor_req(floor_req),
.move_up(move_up),
.move_down(move_down),
.door_open(door_open)
);

//clock gen
always #5 clk = ~clk;

initial begin 
clk=0;
rst=1;
floor_req=0;

$display("Time\t floor_req\t curr_floor\t UP\t DOWN\t DOOR");

$monitor("%0t\t %0d\t %0d\t %b\t %b\t %b", $time, floor_req, uut.current_floor, move_up,move_down,door_open);

#20 rst=0;

#20 floor_req = 5;
#150 floor_req = 2;
#150 floor_req = 12;
#200 floor_req = 0;
#200 floor_req = 15;

#200 floor_req = 15;
#150 floor_req = 14;
#150 floor_req = 1;
#200 floor_req = 1;
#200 floor_req = 3;

#300 $stop;

end 

endmodule
