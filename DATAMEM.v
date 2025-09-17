
module DATA_MEMORY(
                  input Mem_W,clk,rst,branch,negf,zerof,overflowf,carryf,              
                  input [8:0] Address,                       
                  input [7:0] PC,
                  input [15:0] rd_adr,                          
                  output reg [7:0] Jump,
                  output reg [15:0] OUTPUT);                  
reg[15:0] data_mem [15:0];                 
initial
  begin
    data_mem[0]=16'b 0000000000000001;
    data_mem[1]=16'b 0000000000000010;
    data_mem[2]=16'b 0000000000000000;
    data_mem[3]=16'b 0000000000000000;
    data_mem[4]=16'b 0000000000000100;
    data_mem[5]=16'b 0000000000000000;
    data_mem[6]=16'b 0000000000000000;
    data_mem[7]=16'b 0000000000000011;
    data_mem[8]=16'b 0000000000000000;
    data_mem[9]=16'b 0000000000000000;
    data_mem[10]=16'b 0000000000110000;
    data_mem[11]=16'b 0000000000000010;
    data_mem[12]=16'b 0000000000000000;
    data_mem[13]=16'b 0000000000000001;
    data_mem[14]=16'b 0000000000000000;
    data_mem[15]=16'b 0000000000000000;
end

always@(posedge clk,posedge rst)
  begin
   if (Mem_W==1)
    OUTPUT <= data_mem[rd_adr];                   
   else if (Mem_W==0)
   data_mem[rd_adr]<= OUTPUT;                    
   else if (branch==1)
     begin
      if (negf==1 | zerof==1 |overflowf==1 | carryf==1)
      Jump <= PC + Address;                   
      else
        Jump<= PC;
     end
   else 
    Jump <= PC;    
  end
       
 
        
 endmodule  

