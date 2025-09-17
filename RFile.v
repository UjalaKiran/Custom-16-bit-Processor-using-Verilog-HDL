/////////REGISTER FILE\\\\\\\\\
module RegFile(
               input clk,rst,
               input [2:0]rd,rs,rt,Shamt, 
               input[3:0] Opcode,
               input [5:0]Constant,
               output reg [15:0] A,B,Out);  
reg [8:0]Address;
reg [7:0] PC;
reg [15:0] signextconst,constant;
reg [2:0] shamt;
reg [15:0] regfile[0:7];
reg i;
always @ (Constant)
      begin
         signextconst= {{10{Constant[5]}},Constant};
      end
   always@(posedge clk,posedge rst)
       begin
         if (rst==1)
         begin
         for (i=0;i<8;i=i+1)
             regfile[i]<=i;
         end
       end
  always @(*)
     begin
           A     = regfile[rs] ;
           B     = regfile[rt] ;
           Out   = regfile[rd]  ;
           shamt  = regfile[Shamt];
           constant = regfile[signextconst];
      end

endmodule



