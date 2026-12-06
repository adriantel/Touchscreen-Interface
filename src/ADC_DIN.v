module ADC_DIN (CLK, RST_n, ENABLE, CUENTA, ADC_DIN);

input CLK, RST_n, ENABLE;
input [6:0] CUENTA;
output reg ADC_DIN;
parameter c = 0;
 

 always @(CUENTA, ENABLE) 
		if (!ENABLE)
			ADC_DIN = 0;
		else case (CUENTA)
		
				0 : ADC_DIN = 1;
				1 : ADC_DIN = 1;
				2 : ADC_DIN = 0;
				3 : ADC_DIN = 0;
				4 : ADC_DIN = 0;
				5 : ADC_DIN = 0;
				6 : ADC_DIN = 1;
				7 : ADC_DIN = 1;
				8 : ADC_DIN = 0;
				9 : ADC_DIN = 0;
				10 : ADC_DIN = 0;
				11 : ADC_DIN = 0;
				12 : ADC_DIN = 1;
				13 : ADC_DIN = 1;
				14 : ADC_DIN = 0;
				15 : ADC_DIN = 0;
				
				32 : ADC_DIN = 1;
				33 : ADC_DIN = 1;
				34 : ADC_DIN = 1;
				35 : ADC_DIN = 1;
				36 : ADC_DIN = 0;
				37 : ADC_DIN = 0;
				38 : ADC_DIN = 1;
				39 : ADC_DIN = 1;
				40 : ADC_DIN = 0;
				41 : ADC_DIN = 0;
				42 : ADC_DIN = 0;
				43 : ADC_DIN = 0;
				44 : ADC_DIN = 1;
				45 : ADC_DIN = 1;
				46 : ADC_DIN = 0;
				47 : ADC_DIN = 0;
				
				default: ADC_DIN = 0;
				
				endcase
				
		
		
		
		
		
		
endmodule 