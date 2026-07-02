; =================================================================================
; Entendendo funcionamento de processadores (Z80) Zilog
; Autor: Marcos Roberto Braga
; Data: 17/09/2025
; Aluno: Pedro Henrique Cerqueira Braga
; Entrada e saída no mesmo port
;**************************Alocação do programa em ROM******************************
porta   = 01h
portb   = 02h
portc   = 10h
portd   = 10h
; ==================================================================================
; --- Vetor de RESET ---
.org 0000h
     jp loop
;===================================================================================
; --- Programa Principal ---
.org 0030h
loop:
     in a,(portd)
     out (portc),a
     ;halt
     jp loop
;==================================================================================
.end
;**************************Fim******************************************************