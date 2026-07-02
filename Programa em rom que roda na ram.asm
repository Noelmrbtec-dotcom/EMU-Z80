; =================================================================================
; Entendendo funcionamento de processadores (Z80) Zilog
; Autor: Marcos Roberto Braga
; Data: 17/09/2025
; Aluno: Pedro Henrique Cerqueira Braga
; Programa em rom que roda na ram
;**************************Alocação do programa em ROM******************************
porta   = 01h
portb   = 02h
portc   = 10h
; ==================================================================================
; --- Vetor de RESET ---
.org 0000h
    jp inicio_rom
; --- Programa Principal ---
; --- Código principal na ROM ---
.org 0030h
inicio_rom:
    ld sp, FFFFh      ; SP no topo da RAM disponível

    ; Copia este programa para a RAM (2000h em diante)
    ld hl, inicio_rom ; Origem: código na ROM
    ld de, 8000h      ; Destino: RAM
    ld bc, fim_programa - inicio_rom ; Tamanho do código
    ldir              ; Copia bloco

    ; Salta para executar na RAM
    jp 8000h + (inicio_ram - inicio_rom)
    ;jp inicio_ram

; --- Esta parte será executada na RAM ---
inicio_ram:
    ; Programa que pisca LEDS no port 01h(Porta)
    ld a, 55h         ; Padrão 01010101

loop_ram:
    out (porta), a    ; Escreve no port (LEDS)
    cpl               ; Inverte bits (10101010)
    jp loop_ram
fim_programa:
;==================================================================================
.end
;**************************Fim******************************************************