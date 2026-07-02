; =================================================================================
; Entendendo funcionamento de processadores (Z80) Zilog
; Autor: Marcos Roberto Braga
; Data: 17/09/2025
; Aluno: Pedro Henrique Cerqueira Braga
; Manipula elementos em tabela
;**************************Alocação do programa em ROM******************************
porta   = 01h
portb   = 02h
portc   = 10h
; ==================================================================================
; --- Vetor de RESET ---
    org 0000h
    jp inicio
; ==================================================================================
; --- Vetor de Interrupção ---
    org 0038h
    reti
; ==================================================================================
    org 0066h
    retn
; ==================================================================================
; --- Dados em ROM ---
    org 0100h
tabela_dados:
    db 11h, 22h, 33h, 44h, 55h, 66h, 77h, 88h

estrutura_origem:
    db 0AAh, 0BBh, 0CCh, 0DDh, 0EEh, 0FFh
; ==================================================================================
; --- Área de trabalho em RAM ---
    org 8000h
buffer_destino:
    ds 10h                    ; Reserva 16 bytes

estrutura_destino:
    ds 8                      ; Reserva 8 bytes
; ==================================================================================
; --- Programa Principal ---
    org 0030h
inicio:
    ld sp, FFFFh              ; Inicializa stack pointer
    ; ******************************************************************
    ; EXEMPLO 1: Cópia simples usando IX e IY como ponteiros
    ; ******************************************************************
    ld ix, tabela_dados       ; IX aponta para origem
    ;halt
    ld iy, buffer_destino     ; IY aponta para destino
    ld b, 8                   ; 8 bytes para copiar
    ;halt

loop_copia_simples:
    ld a, (ix + 0)            ; Lê byte da origem
    ld (iy + 0), a            ; Escreve byte no destino
    inc ix                    ; Próxima posição origem
    inc iy                    ; Próxima posição destino
    djnz loop_copia_simples   ; Repete até B=0
    ;halt

    ; ******************************************************************
    ; EXEMPLO 2: Manipulação de array com índice variável
    ; ******************************************************************
    ld ix, tabela_dados       ; IX = base do array
    ld iy, buffer_destino     ; IY = base do destino
    ld b, 4                   ; Número de elementos
    ld c, 0                   ; Índice inicial
    ;halt

loop_array:
    ; Calcula offset: origem[índice*2]
    ld a, c                   ; A = índice
    add a, a                  ; A = índice * 2
    ;halt
    ld e, a
    ld d, 0                   ; DE = offset
    ;halt

    push ix
    pop hl                    ; HL = base do array
    add hl, de                ; HL = base + offset
    ld a, (hl)                ; Lê elemento
    ;halt

    ; Escreve no destino[índice]
    ld e, c
    ld d, 0                   ; DE = índice
    push iy
    pop hl                    ; HL = base destino
    add hl, de                ; HL = base + índice
    ld (hl), a                ; Armazena elemento
    ;halt

    inc c                     ; Próximo índice
    ;halt
    djnz loop_array           ; Repete
    halt

;==================================================================================
.end
;**************************Fim******************************************************