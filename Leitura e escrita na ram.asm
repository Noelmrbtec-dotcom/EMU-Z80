; =================================================================================
; Entendendo funcionamento de processadores (Z80) Zilog
; Autor: Marcos Roberto Braga
; Data: 17/09/2025
; Aluno: Pedro Henrique Cerqueira Braga
; Leitura e escrita na ram
;**************************Alocação do programa em ROM******************************
porta   = 01h
portb   = 02h
portc   = 10h
; ==================================================================================
; --- Vetor de RESET ---
.org 0000h
    jp teste_simples
;===================================================================================
; --- Programa Principal ---
.org 0030h
teste_simples:
    ld sp, FFFFh
    ; === ESCRITA RAM ===
    ld hl, 8010h        ; Endereço RAM
    ld (hl), 55h        ; Escreve 55h
    ; === LEITURA RAM ===
    ld a, (hl)          ; Lê de volta
    out (porta),a
    ; === ESCRITA + LEITURA CONTINUA ===
loop:
    ld hl, 8011h
    ;ld hl, 0010h       ; Area de rom(Bloqueado no emulador Z80/PIC)
    ld (hl), 12h        ; Escreve
    ld a, (hl)          ; Lê
    out (porta),a
    ld hl, 8012h
    ld (hl), 34h        ; Escreve
    ld a, (hl)          ; Lê
    out (porta),a
    halt
    jp loop
;==================================================================================
.end
;**************************Fim******************************************************