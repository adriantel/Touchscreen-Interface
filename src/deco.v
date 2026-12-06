module deco (IN,OUT);
input [3:0] IN;
output reg [6:0] OUT;

	always @(IN)
		case(IN)
		4'b0000 : OUT = ~7'b0111111;
		4'b0001 : OUT = ~7'b0000110;
		4'b0010 : OUT = ~7'b1011011;
		4'b0011 : OUT = ~7'b1001111;
		4'b0100 : OUT = ~7'b1100110;
		4'b0101 : OUT = ~7'b1101101;
		4'b0110 : OUT = ~7'b1111101;
		4'b0111 : OUT = ~7'b0000111;
		4'b1000 : OUT = ~7'b1111111;
		4'b1001 : OUT = ~7'b1100111;
		4'b1010 : OUT = ~7'b1110111;
		4'b1011 : OUT = ~7'b1111100;
		4'b1100 : OUT = ~7'b0111001;
		4'b1101 : OUT = ~7'b1011110;
		4'b1110 : OUT = ~7'b1111001;
		4'b1111 : OUT = ~7'b1110001;
		
		default:
					OUT = 7'b1111111;
		endcase
		
		
		
endmodule 