`timescale 1ns / 1ps

module elevator(
     input clk,
     input rst,
     input [3:0] floor_req, //4-bit supports 0-16floors
     output reg move_up,
     output reg move_down,
     output reg door_open
 );
 
 reg [3:0]current_floor; // Changed 2-bit ? 4-bit
 reg [2:0] count;
 reg [2:0] state;
 
 parameter idle = 3'b000,
           moving_up  = 3'b001,
           moving_down = 3'b010,
           open_door = 3'b011,
           close_door = 3'b100;
 
 always @(negedge clk or posedge rst) begin
       if(rst) begin
        state<=idle;
        move_up<=0;
        move_down<=0;
        door_open<=0;
        current_floor<=0;
        count<=0;
        end
        
        else begin 
             case (state)
             
             idle: begin
               move_up<=0;
               move_down<=0;
               door_open<=0;
               count<=0;
               
               if (current_floor < floor_req)
                   state<=moving_up;
               else if (current_floor > floor_req)
                   state<=moving_down;
               else
                   state<=open_door;
              end  
              
              moving_up: begin  
               move_down<=0;
               door_open<=0;
               
               if (current_floor < floor_req) begin
               move_up<=1;
               current_floor<=current_floor+1;
               end
               else begin 
               move_up<=0;
               state<=open_door;
               end
                          end  
               
               moving_down: begin  
               move_up<=0;
               door_open<=0;
               
               if (current_floor > floor_req) begin
               move_down<=1;
               current_floor<=current_floor-1;
               end
               else begin 
               move_down<=0;
               state<=open_door;
               end
                          end  
             
               open_door: begin  
               move_up<=0;
               move_down<=0;
               door_open<=0;
               
               if(count ==3)begin
                 count<=0;
                 state<=close_door;
                end
                else begin
                  count<=count+1;
                end  
                            end
               
               close_door: begin  
               move_up<=0;
               move_down<=0;
               door_open<=0;
               state<=idle;
                           end
                           
               default : state <= idle;
                           
           endcase    
         end                     
       end                    
               
endmodule


