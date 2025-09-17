module CP(
        input clk,rst,
        output reg [15:0] Output);

wire [7:0] PC;
PC ModC1(clk,rst,PC_Sel,J_Address,PC);

wire [15:0] Instr;
CONTROLUNIT ModC2(clk,rst,PC,Instr);

wire [2:0] rs,rt,rd,Shamt;
wire Reg_W,Mem_W,rd_Sel,rt_Sel,branch;
wire [3:0] Opcode;
wire [5:0] Constant;
wire [7:0] Address;

DECODER ModC3(Instr,rs,rt,rd,Shamt,Reg_W,Mem_W,rd_Sel,rt_Sel,Opcode,branch,Constant,Address,PC_Sel);

wire [15:0] A,B,Out;
RegFile ModC4(clk,rst,rs,rt,rd,Shamt,Opcode,Constant,A,B,Out);
wire [15:0] rd_adr,OUT;
ALU ModC5(clk,A,B,Opcode,shamt,constant,rd_adr,OUT);

wire [15:0] OUTPUT;
wire [7:0] Jump;
wire overflowf,carryf,negf,zerof;
DATA_MEMORY ModC6(Mem_W,clk,rst,branch,negf,zerof,overflowf,carryf,Address,PC,rd_ad,Jump,OUTPUT);

Output ModC7(Mem_W,OUT,OUTPUT,Output);

Flags ModC8(A,B,overflowf,carryf,negf,zerof);

endmodule







