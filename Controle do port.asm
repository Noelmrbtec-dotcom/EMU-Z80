; =================================================================================
; Entendendo funcionamento de processadores (Z80) Zilog
; Autor: Marcos Roberto Braga
; Data: 17/09/2025
; Aluno: Pedro Henrique Cerqueira Braga
; Controle do port
;**************************Alocação do programa em ROM******************************
porta   = 01h
portb   = 02h
portc   = 10h
; ==================================================================================
; --- Vetor de RESET ---
.org 0000h
     jp loop
;===================================================================================
; --- Programa Principal ---
.org 0030h
loop:
     ld sp, FFFFh
     ld a,00h
     out (porta),a
incrementa:
     inc a
     out (porta),a
     jp incrementa
;==================================================================================
.end
;**************************Fim******************************************************