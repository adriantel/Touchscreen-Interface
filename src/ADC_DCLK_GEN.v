module ADC_DCLK_GEN (CUENTA, ADC_DCLK);

input [6:0] CUENTA;
output reg ADC_DCLK;
 
always @(CUENTA)
	ADC_DCLK = CUENTA[0];
 
endmodule 