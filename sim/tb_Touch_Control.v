////////////////////////////////////////////////////////////////////////
// FICHERO:		tb_Touch_Control.v
// 
// Autor:		Ricardo J. Colom, Vicente Herrero, Ramón J. Aliaga
// Fecha:		12/12/2017
// Descripcion: Proyecto 4 SDP. 
//              Testbench. 
// 
////////////////////////////////////////////////////////////////////////


`timescale 1 ns/ 100 ps

module tb_Touch_Control	();

localparam T = 20;

// Se han colocado todas las señales de interes como salidas del TB
// para que se coloquen en el Waveform Viewer automáticamente cuando
// se arranque la simulación desde Quartus

wire CLK, RST_n;
wire ADC_DCLK, ADC_DIN, ADC_DOUT;
wire SCEN, ADC_PENIRQ_n, ADC_BUSY;
wire [11:0] X_COORD_out;
wire [11:0] X_COORD_in;
wire [11:0] Y_COORD_out;
wire [11:0] Y_COORD_in;
wire INIT_n;

reg [11:0] DATOX;
reg [11:0] DATOY;


// BLOQUE DISENYADO PARA EL CONTROL DEL ADC
ADC_CONTROL  ADC_CONTROL  (
               .CLK(CLK),
               .RST_n(RST_n),
               .ADC_DIN(ADC_DIN),
               .ADC_DCLK(ADC_DCLK),
               .SCEN(SCEN),
               .ADC_DOUT(ADC_DOUT),
               .ADC_BUSY(ADC_BUSY),
               .ADC_PENIRQ_n(ADC_PENIRQ_n),
               .X_COORD(X_COORD_out),
               .Y_COORD(Y_COORD_out)
               );

//MODELO DEL CONVERTIDOR					
EMULE_ADC  EMULE_ADC  (
               .iCLK(CLK),
               .iRST_n(RST_n),
               .iADC_DIN(ADC_DIN),
               .iADC_DCLK(ADC_DCLK),
               .iADC_CS(SCEN),
               .oADC_DOUT(ADC_DOUT),
               .oADC_BUSY(ADC_BUSY),
               .oADC_PENIRQ_n(ADC_PENIRQ_n),
               .iX_COORD(X_COORD_in),
               .iY_COORD(Y_COORD_in),					
               .iNEW_COORD(INIT_n)
               );

				
// MODELO FUNCIONAL DE BUS PARA VERIFICACION
MFB  #(.periodo(T))  MFB  (		
            .CLK(CLK), 
            .RST(RST_n), 
            .X_COORD_CONTROL(X_COORD_out),
            .X_COORD_MODELO(X_COORD_in),
            .Y_COORD_CONTROL(Y_COORD_out),
            .Y_COORD_MODELO(Y_COORD_in),
            .START_CONV_n(INIT_n),
            .ADC_DCLK(ADC_DCLK)
            );
					


initial          // CASOS DE TEST
	begin
	
	
	///////////////////////////////////////////////////////////////
	// CASO 1. Una posición XY fija
	MFB.reset;
	DATOX = 12'h92E;
	DATOY = 12'hB16;
	fork
		MFB.gen_conversion(DATOX,DATOY);
		MFB.comprueba;
	join
	repeat (3000) @(negedge CLK);
	
	
	///////////////////////////////////////////////////////////////	
	// CASO 2. Envio de tres posiciones fijas seguidas
	DATOX = 12'h123;
	DATOY = 12'h123;
	fork
		MFB.gen_conversion(DATOX,DATOY);
		MFB.comprueba;
	join
	repeat (3000) @(negedge CLK);
	DATOX = 12'hFFF;
	DATOY = 12'h123;
	fork
		MFB.gen_conversion(DATOX,DATOY);
		MFB.comprueba;
	join
	repeat (3000) @(negedge CLK);
	DATOX = 12'h123;
	DATOY = 12'hFFF;
	fork
		MFB.gen_conversion(DATOX,DATOY);
		MFB.comprueba;
	join
	repeat (3000) @(negedge CLK);

	
	//////////////////////////////////////////////////////////////////
	// CASO 3. Envio de tres posiciones ALEATORIAS seguidas
	DATOX = $random;
	DATOY = $random;
	fork
		MFB.gen_conversion(DATOX,DATOY);
		MFB.comprueba;
	join
	repeat (3000) @(negedge CLK);
	DATOX = $random;
	DATOY = $random;
	fork
		MFB.gen_conversion(DATOX,DATOY);
		MFB.comprueba;
	join
	repeat (3000) @(negedge CLK);
	DATOX = $random;
	DATOY = $random;
	fork
		MFB.gen_conversion(DATOX,DATOY);
		MFB.comprueba;
	join
	repeat (5000) @(negedge CLK);

	
	//////////////////////////////////////////////////////////////////
	
	$display("Verificacion del DUV correcta");
	$stop;
	
	end
	
endmodule


