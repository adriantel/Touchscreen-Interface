module FSM (CLK,RST_n,ENABLE1,ENABLE2,ADC_CS,ADC_PENIRQ_n,ENA_TRANS,FIN_TRANS); //WAIT_IRQ,WAIT_EN

input CLK,RST_n,ENABLE1,ADC_PENIRQ_n,ENABLE2;
//input WAIT_IRQ;
output reg ADC_CS,ENA_TRANS,FIN_TRANS;//WAIT_EN;

reg [2:0] state, next_state;

localparam s0 = 4'b000;
localparam s1 = 4'b001;
localparam s2 = 4'b010;
localparam s3 = 4'b011;
localparam s4 = 4'b100;


always @(posedge CLK or negedge RST_n)
if (~RST_n)
	state <= s0;
else
	state <= next_state;
	


	always @(state or ADC_PENIRQ_n or ENABLE1 or ENABLE2)
case(state)
	s0: next_state = s1;
	s1: if(ADC_PENIRQ_n == 0) next_state = s2; else next_state = s1;
	s2: if(ENABLE1 == 1 & ENABLE2 == 1) next_state = s3; else next_state = s2;
	s3: next_state = s0;
	//s4: if(WAIT_IRQ == 1) next_state = s0;else next_state = s4;
	
	default: next_state =s0;
	
endcase 

always @(state)
case (state)
	s0: begin
			ENA_TRANS <= 0;
			FIN_TRANS <= 0;
			ADC_CS <= 0;
			//WAIT_EN <=0;
		 end
	
	s1: begin
			ENA_TRANS <= 0;
			FIN_TRANS <= 0;
			ADC_CS <= 0;
			//WAIT_EN <=0;
		 end
	
	s2: begin
			ENA_TRANS <= 1;
			FIN_TRANS <= 0;
			ADC_CS <= 1;
			//WAIT_EN <=0;
		 end
	
	s3: begin
			ENA_TRANS <= 0;
			FIN_TRANS <= 1;
			ADC_CS <= 0;
			//WAIT_EN <=0;
		 end
	s4: begin
			ENA_TRANS <= 0;
			FIN_TRANS <= 0;
			ADC_CS <= 0;
			//WAIT_EN <=1;
		 end
	

	default: begin
			ENA_TRANS <= 0;
			FIN_TRANS <= 0;
			ADC_CS <= 0;
		 end
endcase

endmodule
	