// --------------------------------------------------------------------
// Universitat Politècnica de València
// Escuela Técnica Superior de Ingenieros de Telecomunicación
// --------------------------------------------------------------------
// Sistemas Digitales Programables
// Curso 2025-26
// --------------------------------------------------------------------
// Nombre del archivo: counter.v
//
// Descripción: Contador síncrono ascendente/descendente parametrizable con reset síncrono
// 
// ------Entradas------
// CLK: Reloj, activo por flanco de subida.
// RSTn: Reset síncrono, activo a nivel bajo.
// ENABLE: Enable activo a nivel alto.
// UP_DOWN: Cuenta ascendente a nivel alto.
//
// ------Salidas------
// COUNT: Valor de la cuenta con modulo n.
// TC: Activo caundo fin de cuenta.
//
// --------------------------------------------------------------------
// Versión: v1.0 | Fecha Modificación: 05/04/2026
//
// Autor: Diego Alonso Romera y Adrian Rubio Hervas
//
// --------------------------------------------------------------------

module counter (CLK, RSTn, ENABLE, COUNT, TC, UP_DOWN);

 parameter modulus = 10;
 localparam n = $clog2(modulus);
 input CLK, RSTn, ENABLE, UP_DOWN;
 output reg [n-1:0] COUNT;
 output TC;
 

 always @(posedge CLK or negedge RSTn)
 
	if (~RSTn)
		COUNT <= 0;
	else 
	if (ENABLE)
		
		if(UP_DOWN)
			begin
				if (COUNT == modulus-1)
					COUNT <= 0;
				else
					COUNT <= COUNT + 1;
			end
		else
			begin
				if (COUNT == 0)
					COUNT <= modulus-1;
				else
					COUNT <= COUNT - 1;
			end

//assign TC = (UP_DOWN) ? (COUNT == modulus-1) ? 1 : 0 : (COUNT == 0) ? 1 : 0;
assign TC = (ENABLE) ?  (UP_DOWN) ? (COUNT == modulus-1) ? 1 : 0 : (COUNT == 0) ? 1 : 0 : 0;

	
endmodule 