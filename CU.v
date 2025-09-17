module CONTROLUNIT(
                   input clk,rst,
                   input [7:0] PC,
                   output reg [15:0] Instr);
reg[15:0] ROM[0:15];
initial
begin
//You may have to rename the instr memory (ROM) with the one used in your project
ROM[0] = 16'b000_010_001_000_0000; //ADD
ROM[1] = 16'b010_010_000_001_0001; //sll
ROM[2] = 16'b001_010_001_010_0010; //slr
ROM[3] = 16'b010_010_000_011_0011; //or
ROM[4] = 16'b010_010_011_100_0100; //and
ROM[5] = 16'b000_011_100_101_0101; //addi
ROM[6] = 16'b000_000_001_011_0110; //li
ROM[7] = 16'b000_100_011_000_0111; //lw
ROM[8] = 16'b000_010_000_000_1000; //sw
ROM[9] = 16'b000_000_000_011_1001; //b
ROM[10] = 16'b000_011_001_000_1010; //mul	
ROM[11] = 16'b000_011_001_000_1011; //mflo	
ROM[12] = 16'b000_000_000_011_1100; //mfhi	
ROM[13] = 16'b000_010_001_000_1101; //please add conditional instrs as per your code
ROM[14] = 16'b000_010_001_000_1110; //please add conditional instrs as per your code
end

always@(posedge clk,posedge rst)
begin
     if (rst==1)
     Instr=0;
     else if (rst==0)
     Instr = ROM[PC];
end


endmodule
