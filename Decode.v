
module DECODER(
               input [15:0]Instr,
               output reg  Reg_W,Mem_W,rd_Sel,rt_Sel,PC_Sel,branch,
               output reg [2:0] rd,rs,rt,Shamt,
               output reg [3:0] Opcode,
               output reg [5:0] Constant,
               output reg [7:0] Address);
reg R_TYPE,I_TYPE,J_TYPE;
always@(Instr)
begin
   
   Opcode=Instr[3:0];
   if ((Opcode==0)|(Opcode==1)|(Opcode==2)|(Opcode==3)|(Opcode==4)|(Opcode==10)|(Opcode==11)|(Opcode==12))
       R_TYPE=1;
   else if((Opcode==5)|(Opcode==6)|(Opcode==7)|(Opcode==8))
       I_TYPE=1;
   else 
       J_TYPE=1;
end

       
always@(Instr)
begin
    Opcode=Instr[3:0];
    if (Opcode==0)
       begin
      rd=Instr[6:4];
      rs=Instr[9:7];
      rt=Instr[12:10];
      Shamt=0;
       end
    else if((Opcode==1)|(Opcode==2))
    begin
      rd=Instr[6:4];
      rs=Instr[9:7];
      rt=0;
      Shamt=Instr[15:13];
       end
    else if((Opcode>2)&(Opcode<5))
       begin
      rd=Instr[6:4];
      rs=Instr[9:7];
      rt=Instr[12:10];
      Shamt=Instr[15:13];
       end
    else if((Opcode==5)|(Opcode==7)|(Opcode==8))
       begin
      rd=Instr[6:4];
      rs=Instr[9:7];
      Constant=Instr[15:10];
       end
    else if(Opcode==6)
       begin
      rd=Instr[6:4];
      Constant=Instr[15:10];
       end
    else if (Opcode==9)
      begin
      Address=Instr[12:4];
    end
end
always@(Instr)
begin
    if (R_TYPE==1)
    rt_Sel=0;
    else if (I_TYPE==1)
    rt_Sel=1;
    else if (Opcode==7)
    rd_Sel=1;
    else 
    rd_Sel=0;
    if (Opcode==9)
    PC_Sel=1;
    else
    PC_Sel=0;
end
always@(Opcode)
begin
            if ((Opcode==8)|(Opcode==9))
              Reg_W=0;
            else
              Reg_W=1;
              if(Opcode==8)
                Mem_W=1;
              else
                Mem_W=0;
           if (Opcode==9)                                          
               branch<=1;                                            
           else
               branch<=0;

end
endmodule

