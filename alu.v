////////ALU\\\\\\\\\
module ALU(clk,A,B,Opcode,shamt,constant,rd_adr,OUT);
           input clk;
           input [15:0]A,B;
           input [3:0]Opcode;
           input [2:0]shamt;
           input [5:0]constant;
reg[15:0] lo,hi;
reg [31:0]mul;
output reg [15:0]rd_adr,OUT;

       always @(*)
    begin
      if        (Opcode==0)
        OUT = A+B;
      else    if (Opcode==1)
        OUT = A<<shamt;
        
      else    if (Opcode==2)
        OUT = A>>shamt;
     
      else    if (Opcode==3)
        OUT = A|B;
      
      else    if (Opcode==4)
        OUT = A&B; 

      else    if (Opcode==5)
      begin
        OUT = A+constant;
        rd_adr = A+constant;
      end  
      else    if (Opcode==6)
         OUT = constant;

      else    if (Opcode>=10 && Opcode<=12 )
      begin
      	 mul=A*B;
         lo=mul[15:0];
         hi=mul[31:0];
	 OUT=mul;

      if (Opcode==11)
	 OUT=lo;

      else 
	 OUT=hi;
      end
    
   end
  endmodule
