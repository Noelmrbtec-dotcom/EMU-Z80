; =================================================================================
; Entendendo funcionamento de processadores (Z80) Zilog
; Autor: Marcos Roberto Braga
; Data: 17/09/2025
; Aluno: Pedro Henrique Cerqueira Braga
; Cópia de bloco para ram
;**************************Alocação do programa em ROM******************************
porta   = 01h
portb   = 02h
portc   = 10h
; ==================================================================================
; --- Vetor de RESET ---
.org 0000h
     jp inicio
 ; --- Dados FIXOS em ROM ---
.org 0100h
origem_rom:
        DB 10h, 20h, 30h, 40h, 50h ,60h ,70h ,80h   ; Dados origem na ROM

; --- Área de destino na RAM ---
.org 8000h
destino_ram:
        DS 8                           ; Reserva 5 bytes na RAM
;===================================================================================
; --- Programa principal ---
.org 0030h
inicio:
        ; Inicializa stack pointer
        LD SP, 3FFFh

        ; Configura ponteiros para cópia ROM → RAM
        LD HL, origem_rom      ; HL aponta para início dos dados na ROM
        LD DE, destino_ram     ; DE aponta para início da área destino na RAM
        LD BC, 8               ; BC = número de bytes a copiar (8 bytes)
        ; Executa cópia em bloco - MAIS EFICIENTE
        LDIR                   ; Copia (HL) → (DE), incrementa HL/DE, decrementa BC
                               ; Repete até BC = 0

fim:
        HALT                   ; Para a execução
;==================================================================================
.end
;**************************Fim******************************************************