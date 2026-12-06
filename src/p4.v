module p4 (CLK, RST_n, ADC_DIN, ADC_DCLK, SCEN, ADC_DOUT, ADC_BUSY, ADC_PENIRQ_n, HEX1, HEX2,HEX3,HEX4,HEX5,HEX6);
input         CLK;
input         RST_n;
input         ADC_DOUT;
input         ADC_PENIRQ_n;
input	        ADC_BUSY;
output        ADC_DIN;
output        ADC_DCLK;
output        SCEN;
output [6:0] HEX1, HEX2,HEX3,HEX4,HEX5,HEX6;

wire [11:0] X_COORD;
wire [11:0] Y_COORD; 

ADC_CONTROL ADC_CONTROL_INST (
  .CLK(CLK),
  .RST_n(RST_n),
  .ADC_DIN(ADC_DIN),
  .ADC_DCLK(ADC_DCLK),
  .SCEN(SCEN),
  .ADC_DOUT(ADC_DOUT),
  .ADC_BUSY(ADC_BUSY),
  .ADC_PENIRQ_n(ADC_PENIRQ_n),
  .X_COORD(X_COORD),
  .Y_COORD(Y_COORD)
 );
 
 deco deco_inst_1 (
 .IN(X_COORD[3:0]),
 .OUT(HEX1)
 );
 
 deco deco_inst_2 (
 .IN(X_COORD[7:4]),
 .OUT(HEX2)
 );
 
 deco deco_inst_3 (
 .IN(X_COORD[11:8]),
 .OUT(HEX3)
 );
 
 deco deco_inst_4 (
 .IN(Y_COORD[3:0]),
 .OUT(HEX4)
 );
 
 deco deco_inst_5 (
 .IN(Y_COORD[7:4]),
 .OUT(HEX5)
 );
 
 deco deco_inst_6 (
 .IN(Y_COORD[11:8]),
 .OUT(HEX6)
 );

		
		
endmodule 