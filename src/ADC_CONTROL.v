////////////////////////////////////////////////////////////////////////
// FICHERO:		 ADC_CONTROL.v
// 
// Autor:       Ricardo J. Colom, Ramón J. Aliaga
// Fecha:       06/05/2013
// Descripción: Proyecto 4 SDP. Plantilla para el top del diseño.
// 
////////////////////////////////////////////////////////////////////////

module ADC_CONTROL(
               CLK,
               RST_n,
               ADC_DIN,
               ADC_DCLK,
               SCEN,
               ADC_DOUT,
               ADC_BUSY,
               ADC_PENIRQ_n,
               X_COORD,
               Y_COORD
               );

parameter  SYSCLK_FRQ   = 50000000;
parameter  ADC_DCLK_FRQ = 70000;
localparam ADC_DCLK_CNT = SYSCLK_FRQ/(ADC_DCLK_FRQ*2);

input         CLK;
input         RST_n;
input         ADC_DOUT;
input         ADC_PENIRQ_n;
input	        ADC_BUSY;
output        ADC_DIN;
output        ADC_DCLK;
output        SCEN;
output [11:0] X_COORD;
output [11:0] Y_COORD;

// Añade aquí tu código
wire DCLK;
wire [6:0] COUNT_80;
wire FIN_80;
wire TRANS_EN;
wire WAIT_EN;
wire WAIT_IRQ;

counter #(.modulus(ADC_DCLK_CNT)) ADC_DCLK_CNT_INST (
 .CLK(CLK),
 .RSTn(RST_n),
 .ENABLE(TRANS_EN),
 .COUNT(),
 .UP_DOWN(1'b1),
 .TC(DCLK)
 );

 
 
 counter #(.modulus(80)) CONTADOR_80 (
 .CLK(CLK),
 .RSTn(RST_n),
 .ENABLE(DCLK),
 .COUNT(COUNT_80),
 .UP_DOWN(1'b1),
 .TC(FIN_80)
 );
 
 
  counter #(.modulus(25000000)) CONTADOR_25M (
 .CLK(CLK),
 .RSTn(RST_n),
 .ENABLE(WAIT_EN),
 .COUNT(),
 .UP_DOWN(1'b1),
 .TC(WAIT_IRQ)
 );
 

 ADC_DCLK_GEN ADC_DCLK_GEN_INST (
 .CUENTA(COUNT_80),
 .ADC_DCLK(ADC_DCLK)
 );
 
  FSM FSM_INST (
  .CLK(CLK),
  .RST_n(RST_n),
  .ENABLE1(DCLK),
  .ENABLE2(FIN_80),
  .ADC_CS(SCEN),
  .ADC_PENIRQ_n(ADC_PENIRQ_n),
  .ENA_TRANS(TRANS_EN),
  .FIN_TRANS()//,
  //.WAIT_IRQ(WAIT_IRQ),
  //.WAIT_EN(WAIT_EN)
 );
 
   ADC_DIN ADC_DIN_INST (
  .CLK(CLK),
  .RST_n(RST_n),
  .ENABLE(TRANS_EN),
  .CUENTA(COUNT_80),
  .ADC_DIN(ADC_DIN)
 );
 

   ADC_DOUT ADC_DOUT_INST (
  .CLK(CLK),
  .RST_n(RST_n),
  .ENABLE(DCLK),
  .CUENTA(COUNT_80),
  .ADC_DOUT(ADC_DOUT),
  .X_CORD(X_COORD),
  .Y_CORD(Y_COORD)
 );
	
endmodule
