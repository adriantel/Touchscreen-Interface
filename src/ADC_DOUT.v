module ADC_DOUT (CLK, RST_n, ENABLE, CUENTA, ADC_DOUT, X_CORD, Y_CORD);

input CLK, RST_n, ENABLE, ADC_DOUT;
input [6:0] CUENTA;
output reg [11:0] X_CORD, Y_CORD;
parameter c = 0;
 

 always @(posedge CLK or negedge RST_n) 
			if (!RST_n)
				begin
				X_CORD = 0;
				Y_CORD = 0;
				end
			else if (ENABLE == 1)
				 case (CUENTA)
					18 : X_CORD[11] <= ADC_DOUT;
					20 : X_CORD[10] <= ADC_DOUT;
					22 : X_CORD[9] <= ADC_DOUT;
					24 : X_CORD[8] <= ADC_DOUT;
					26 : X_CORD[7] <= ADC_DOUT;
					28 : X_CORD[6] <= ADC_DOUT;
					30 : X_CORD[5] <= ADC_DOUT;
					32 : X_CORD[4] <= ADC_DOUT;
					34 : X_CORD[3] <= ADC_DOUT;
					36 : X_CORD[2] <= ADC_DOUT;
					38 : X_CORD[1] <= ADC_DOUT;
					40 : X_CORD[0] <= ADC_DOUT;
					
					50 : Y_CORD[11] <= ADC_DOUT;
					52 : Y_CORD[10] <= ADC_DOUT;
					54 : Y_CORD[9] <= ADC_DOUT;
					56 : Y_CORD[8] <= ADC_DOUT;
					58 : Y_CORD[7] <= ADC_DOUT;
					60 : Y_CORD[6] <= ADC_DOUT;
					62 : Y_CORD[5] <= ADC_DOUT;
					64 : Y_CORD[4] <= ADC_DOUT;
					66 : Y_CORD[3] <= ADC_DOUT;
					68 : Y_CORD[2] <= ADC_DOUT;
					70 : Y_CORD[1] <= ADC_DOUT;
					72 : Y_CORD[0] <= ADC_DOUT;
					
					default: 
						begin
							X_CORD = X_CORD;
							Y_CORD = Y_CORD;
						end
						
					endcase
			
		
		
		
		
		
endmodule 