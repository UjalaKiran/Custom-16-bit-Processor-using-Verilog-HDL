module PC(
          input clk,rst,PC_Sel,
          input [7:0] J_Address, 
          output reg [7:0] PC);
always@(posedge clk,posedge rst)
begin 
     if (rst==1)
     PC=0;
     else
     if(PC_Sel==0)
     PC<=PC+1;
     else if (PC_Sel==1)
     PC<=(PC+1)+J_Address;
end
endmodule
