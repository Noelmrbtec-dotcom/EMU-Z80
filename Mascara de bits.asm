; =================================================================================
; Entendendo funcionamento de processadores (Z80) Zilog
; Autor: Marcos Roberto Braga
; Data: 17/09/2025
; Aluno: Pedro Henrique Cerqueira Braga
; Mascara de bits
;**************************Alocação do programa em ROM******************************
porta   = 01h
portb   = 02h
portc   = 10h
; ==================================================================================
; --- Vetor de RESET ---
.org	00h		;origem no endereço 00h de memória
        jp      teste_multiplos
;===================================================================================
; --- Programa Principal ---
.org    30h
	ld sp, FFFFh    ;
teste_multiplos:
        in a,(portb)
        ; Testa se bits estão ativos
        AND 10001001b   ; Máscara para bits 1,4 e 8
        CP 10001001b    ; Compara com padrão esperado
        JP z, padrao_ok ; Se igual, padrão encontrado

        ; Padrão não encontrado
        ld a,00h
        out (porta),a
        jp teste_multiplos

padrao_ok:
        out (porta),a
        jp teste_multiplos
;==================================================================================
.end
;**************************Fim******************************************************