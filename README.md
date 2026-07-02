# Z80-PIC - Emulador Completo do Zilog Z80 para PIC18F6722

## Um emulador de CPU Z80 com 100% das instruções implementadas, temporização exata por T-states e debug completo do barramento. Executado em um microcontrolador PIC de 8 bits.Tasm compiler para rom.

[![Platform](https://img.shields.io/badge/platform-PIC18F6722-blue)](https://www.microchip.com/en-us/product/PIC18F6722)
[![CPU](https://img.shields.io/badge/CPU-Zilog%20Z80-red)]()
[![Instructions](https://img.shields.io/badge/Instructions-244%20%2B%20Extensions-brightgreen)]()
[![Completeness](https://img.shields.io/badge/Completeness-100%25-success)]()
[![License](https://img.shields.io/badge/license-MIT-blue)](LICENSE)

---

## Visão Geral

O **Z80-PIC** é um emulador completo do microprocessador **Zilog Z80** implementado em um microcontrolador **PIC18F6722** de 8 bits. O projeto implementa **todas as 244 instruções** do Z80, incluindo todas as extensões de prefixo (CB, ED, DD, FD), com temporização exata baseada em T-states conforme o datasheet original do Z80.

O sistema inclui um **sistema de debug completo** que expõe o estado do barramento (MREQ, IOREQ, RD, WR, M1, CS_ROM, CS_RAM), todos os registradores internos (A, F, B, C, D, E, H, L, IX, IY, PC, SP), registradores alternativos (A', F', B', C', D', E', H', L'), flags (C, N, PV, H, Z, S), registradores de sistema (I, R, IFF1, IFF2, IM) e modo de interrupção.

---

## Características Principais

### Completude de Instruções: 100%

O emulador implementa a totalidade do conjunto de instruções do Z80:

- **Instruções de Carga (LD):** Todos os modos de endereçamento — registrador, imediato, indireto, absoluto, indexado (IX+d, IY+d)
- **Instruções Aritméticas:** ADD, ADC, SUB, SBC, AND, OR, XOR, CP — todas com registrador, imediato e memória (HL)
- **Incremento/Decremento:** INC e DEC para registradores 8-bit, pares 16-bit, memória (HL), IX e IY
- **Instruções 16-bit:** ADD HL,rr; ADD IX,rr; ADD IY,rr; SBC HL,rr
- **Rotações e Shifts:** RLCA, RRCA, RLA, RRA, RLC, RRC, RL, RR, SLA, SRA, SRL, RLD, RRD
- **Saltos e Chamadas:** JP, JR, CALL, RET, DJNZ — absolutos, relativos, condicionais, indiretos
- **Stack:** PUSH, POP, EX (SP) para todos os pares incluindo IX e IY
- **Entrada/Saída:** IN, OUT, INI, INIR, IND, INDR, OUTI, OTIR, OUTD, OTDR
- **Instruções de Bloco:** LDI, LDIR, LDD, LDDR, CPI, CPIR, CPD, CPDR
- **Controle:** NOP, HALT, DI, EI, CPL, NEG, CCF, SCF, DAA
- **Prefixo CB:** RLC, RRC, RL, RR, SLA, SRA, SRL, BIT, SET, RES — todos os registradores e (HL)
- **Prefixo DD/FD:** Todas as instruções indexadas com IX e IY
- **Prefixo ED:** IN r,(C), OUT (C),r, instruções de bloco, NEG, RETI, RETN, IM x, LD A,I/R, LD I/R,A, RLD, RRD, SBC HL,rr
- **Reinicialização:** RST 00h a RST 38h
- **Troca:** EX DE,HL; EX AF,AF'; EXX
- **Matriz LD r,r completa:** Todos os 64 opcodes 0x40-0x7F (LD B,B até LD A,A e HALT em 0x76)

### Temporização Exata por T-States

Cada instrução é executada com o número exato de T-states conforme especificado no datasheet do Z80. Tabelas de temporização completas estão implementadas tanto para simulação em Proteus quanto para execução em hardware real.

### Sistema de Debug Completo

O emulador fornece visibilidade total do estado interno do Z80:

- **Barramento:** MREQ, IOREQ, RD, WR, M1, CS_ROM, CS_RAM, BUSACK, RFSH, HALT, BUSREQ, WAIT
- **Registradores Principais:** A, F, B, C, D, E, H, L
- **Registradores Alternativos:** A', F', B', C', D', E', H', L'
- **Registradores Índice:** IX, IY
- **Registradores de Sistema:** PC, SP, I, R, IFF1, IFF2, IM
- **Flags:** Carry (C), Add/Subtract (N), Parity/Overflow (PV), Half Carry (H), Zero (Z), Sign (S)

### Sistema de Interrupções

- **INT:** Interrupção mascarável
- **NMI:** Interrupção não-mascárável
- **Modos de Interrupção:** IM 0, IM 1, IM 2
- **Flip-Flops:** IFF1 e IFF2 para controle de habilitação
- **Retorno:** RETI (retorno de interrupção) e RETN (retorno de NMI)

### Controle de Barramento

Sinais completos do barramento Z80 são emulados:

- **MREQ + RD:** Leitura de memória
- **MREQ + WR:** Escrita de memória
- **IOREQ + RD:** Leitura de I/O
- **IOREQ + WR:** Escrita de I/O
- **M1:** Sinal de fetch de instrução (ciclo de busca)
- **CS_ROM:** Chip Select para ROM (0x0000-0x7FFF)
- **CS_RAM:** Chip Select para RAM (0x8000-0xFFFF)
- **RFSH:** Sinal de refresh para memória dinâmica
- **HALT:** Processador em estado de parada
- **BUSREQ/BUSACK:** Solicitação e concessão do barramento
- **WAIT:** Solicitação de ciclo de espera

---

## Conjunto de Instruções

### Legenda

| Símbolo | Significado |
|:---|:---|
| r | Registrador 8-bit (A, B, C, D, E, H, L) |
| rr | Par de registradores (BC, DE, HL, SP, IX, IY) |
| n | Valor imediato 8-bit |
| nn | Valor imediato 16-bit (little-endian) |
| cc | Condição (NZ, Z, NC, C, PO, PE, P, M) |
| e | Deslocamento relativo 8-bit com sinal |
| (rr) | Endereçamento indireto via par |
| (nn) | Endereçamento absoluto |
| b | Número do bit (0-7) |
| d | Deslocamento com sinal (-128 a +127) |

### Codificação de Registradores

| Código | Registrador r | Par rr | Condição cc |
|:---:|:---|:---|:---|
| 0 | B | BC | NZ |
| 1 | C | DE | Z |
| 2 | D | HL | NC |
| 3 | E | SP | C |
| 4 | H | — | PO |
| 5 | L | — | PE |
| 6 | (HL) | — | P |
| 7 | A | — | M |

### Instruções de Carga (LD)

| Instrução | Opcode | Descrição |
|:---|:---|:---|
| LD r, n | 06+r*8, n | Carrega registrador com valor imediato |
| LD r, r | 40+r1*8+r2 | Copia entre registradores |
| LD rr, nn | 01+rr*16, nn | Carrega par com valor 16-bit |
| LD A, (rr) | 0A+rr*16 | Carrega A com memória indireta |
| LD (rr), A | 02+rr*16 | Armazena A em memória indireta |
| LD A, (nn) | 3A, nn | Carrega A com memória absoluta |
| LD (nn), A | 32, nn | Armazena A em memória absoluta |
| LD SP, HL | F9 | Copia HL para SP |
| LD SP, IX | DD F9 | Copia IX para SP |
| LD SP, IY | FD F9 | Copia IY para SP |
| LD IX, nn | DD 21, nn | Carrega IX com valor 16-bit |
| LD IY, nn | FD 21, nn | Carrega IY com valor 16-bit |
| LD (HL), n | 36, n | Carrega memória (HL) com valor imediato |
| LD (IX+d), n | DD 36, d, n | Carrega memória (IX+d) com valor imediato |
| LD (IY+d), n | FD 36, d, n | Carrega memória (IY+d) com valor imediato |
| LD r, (IX+d) | DD 46+r*8, d | Carrega registrador com memória (IX+d) |
| LD r, (IY+d) | FD 46+r*8, d | Carrega registrador com memória (IY+d) |
| LD (IX+d), r | DD 70+r, d | Armazena registrador em memória (IX+d) |
| LD (IY+d), r | FD 70+r, d | Armazena registrador em memória (IY+d) |
| LD (nn), IX | DD 22, nn | Armazena IX em memória absoluta |
| LD (nn), IY | FD 22, nn | Armazena IY em memória absoluta |
| LD IX, (nn) | DD 2A, nn | Carrega IX da memória absoluta |
| LD IY, (nn) | FD 2A, nn | Carrega IY da memória absoluta |
| LD A, (IX+d) | DD 7E, d | Carrega A com memória (IX+d) |
| LD A, (IY+d) | FD 7E, d | Carrega A com memória (IY+d) |
| LD (IX+d), A | DD 77, d | Armazena A em memória (IX+d) |
| LD (IY+d), A | FD 77, d | Armazena A em memória (IY+d) |
| LD IX, HL | DD 60, DD 69 | Copia HL para IX |
| LD HL, IX | DD 66, DD 6F | Copia IX para HL |

### Matriz LD r,r (0x40-0x7F)

A matriz completa de 64 opcodes para transferência entre registradores, incluindo a instrução HALT no opcode 0x76.

| | B | C | D | E | H | L | (HL) | A |
|:---|:---:|:---:|:---:|:---:|:---:|:---:|:---:|:---:|
| **B** | 40 | 41 | 42 | 43 | 44 | 45 | 46 | 47 |
| **C** | 48 | 49 | 4A | 4B | 4C | 4D | 4E | 4F |
| **D** | 50 | 51 | 52 | 53 | 54 | 55 | 56 | 57 |
| **E** | 58 | 59 | 5A | 5B | 5C | 5D | 5E | 5F |
| **H** | 60 | 61 | 62 | 63 | 64 | 65 | 66 | 67 |
| **L** | 68 | 69 | 6A | 6B | 6C | 6D | 6E | 6F |
| **(HL)** | 70 | 71 | 72 | 73 | 74 | 75 | 76 (HALT) | 77 |
| **A** | 78 | 79 | 7A | 7B | 7C | 7D | 7E | 7F |

### Instruções Aritméticas

| Instrução | Opcode | Descrição |
|:---|:---|:---|
| ADD A, r | 80+r | Soma registrador a A |
| ADD A, n | C6, n | Soma valor imediato a A |
| ADD A, (HL) | 86 | Soma memória (HL) a A |
| ADC A, r | 88+r | Soma com carry |
| ADC A, n | CE, n | Soma imediato com carry |
| ADC A, (HL) | 8E | Soma memória (HL) com carry |
| SUB A, r | 90+r | Subtrai registrador de A |
| SUB A, n | D6, n | Subtrai valor imediato de A |
| SUB (HL) | 96 | Subtrai memória (HL) de A |
| SBC A, r | 98+r | Subtrai com carry |
| SBC A, n | DE, n | Subtrai imediato com carry |
| SBC A, (HL) | 9E | Subtrai memória (HL) com carry |
| AND A, r | A0+r | AND lógico com registrador |
| AND A, n | E6, n | AND lógico com imediato |
| AND (HL) | A6 | AND lógico com memória (HL) |
| OR A, r | B0+r | OR lógico com registrador |
| OR A, n | F6, n | OR lógico com imediato |
| OR (HL) | B6 | OR lógico com memória (HL) |
| XOR A, r | A8+r | XOR lógico com registrador |
| XOR A, n | EE, n | XOR lógico com imediato |
| XOR (HL) | AE | XOR lógico com memória (HL) |
| CP A, r | B8+r | Compara com registrador |
| CP A, n | FE, n | Compara com valor imediato |
| CP (HL) | BE | Compara com memória (HL) |
| DAA | 27 | Ajuste decimal acumulador |

### Instruções 16-bit

| Instrução | Opcode | Descrição |
|:---|:---|:---|
| ADD HL, BC | 09 | Soma BC a HL |
| ADD HL, DE | 19 | Soma DE a HL |
| ADD HL, HL | 29 | Soma HL a HL (dobro) |
| ADD HL, SP | 39 | Soma SP a HL |
| ADD IX, BC | DD 09 | Soma BC a IX |
| ADD IX, DE | DD 19 | Soma DE a IX |
| ADD IX, IX | DD 29 | Soma IX a IX |
| ADD IX, SP | DD 39 | Soma SP a IX |
| ADD IY, BC | FD 09 | Soma BC a IY |
| ADD IY, DE | FD 19 | Soma DE a IY |
| ADD IY, IY | FD 29 | Soma IY a IY |
| ADD IY, SP | FD 39 | Soma SP a IY |
| SBC HL, BC | ED 42 | Subtrai BC com carry de HL |
| SBC HL, DE | ED 52 | Subtrai DE com carry de HL |
| SBC HL, HL | ED 62 | Subtrai HL com carry de HL |
| SBC HL, SP | ED 72 | Subtrai SP com carry de HL |

### Incremento/Decremento

| Instrução | Opcode | Descrição |
|:---|:---|:---|
| INC r | 04+r*8 | Incrementa registrador 8-bit |
| DEC r | 05+r*8 | Decrementa registrador 8-bit |
| INC rr | 03+rr*16 | Incrementa par 16-bit |
| DEC rr | 0B+rr*16 | Decrementa par 16-bit |
| INC (HL) | 34 | Incrementa memória (HL) |
| DEC (HL) | 35 | Decrementa memória (HL) |
| INC IX | DD 23 | Incrementa IX |
| DEC IX | DD 2B | Decrementa IX |
| INC IY | FD 23 | Incrementa IY |
| DEC IY | FD 2B | Decrementa IY |

### Rotações e Shifts

| Instrução | Opcode | Descrição |
|:---|:---|:---|
| RLCA | 07 | Rotação left circular A |
| RRCA | 0F | Rotação right circular A |
| RLA | 17 | Rotação left através carry |
| RRA | 1F | Rotação right através carry |
| RLC r | CB 00+r | Rotação left circular (prefixo CB) |
| RRC r | CB 08+r | Rotação right circular (prefixo CB) |
| RL r | CB 10+r | Rotação left através carry (prefixo CB) |
| RR r | CB 18+r | Rotação right através carry (prefixo CB) |
| SLA r | CB 20+r | Shift left aritmético |
| SRA r | CB 28+r | Shift right aritmético |
| SRL r | CB 38+r | Shift right lógico |
| RLD | ED 6F | Rotação left decimal |
| RRD | ED 67 | Rotação right decimal |

### Operações de Bit (Prefixo CB)

| Instrução | Opcode | Descrição |
|:---|:---|:---|
| BIT b, r | CB 40+b*8+r | Testa bit em registrador |
| SET b, r | CB C0+b*8+r | Seta bit em registrador |
| RES b, r | CB 80+b*8+r | Reseta bit em registrador |
| BIT b, (HL) | CB 46+b*8 | Testa bit em memória (HL) |
| SET b, (HL) | CB C6+b*8 | Seta bit em memória (HL) |
| RES b, (HL) | CB 86+b*8 | Reseta bit em memória (HL) |

### Saltos e Chamadas

| Instrução | Opcode | Descrição |
|:---|:---|:---|
| JP nn | C3, nn | Salto absoluto |
| JP cc, nn | C2+cc*8, nn | Salto condicional absoluto |
| JR e | 18, e | Salto relativo |
| JR NZ, e | 20, e | Salto relativo se não zero |
| JR Z, e | 28, e | Salto relativo se zero |
| JR NC, e | 30, e | Salto relativo se não carry |
| JR C, e | 38, e | Salto relativo se carry |
| JP (HL) | E9 | Salto indireto via HL |
| JP (IX) | DD E9 | Salto indireto via IX |
| JP (IY) | FD E9 | Salto indireto via IY |
| DJNZ e | 10, e | Decrementa B e salta se não zero |
| CALL nn | CD, nn | Chamada de subrotina |
| CALL cc, nn | C4+cc*8, nn | Chamada condicional |
| CALL NZ, nn | C4, nn | Chamada se não zero |
| CALL Z, nn | CC, nn | Chamada se zero |
| CALL NC, nn | D4, nn | Chamada se não carry |
| CALL C, nn | DC, nn | Chamada se carry |

### Retorno

| Instrução | Opcode | Descrição |
|:---|:---|:---|
| RET | C9 | Retorno de subrotina |
| RET cc | C0+cc*8 | Retorno condicional |
| RET NZ | C0 | Retorno se não zero |
| RET Z | C8 | Retorno se zero |
| RET NC | D0 | Retorno se não carry |
| RET C | D8 | Retorno se carry |
| RETI | ED 4D | Retorno de interrupção |
| RETN | ED 45 | Retorno de NMI |

### Stack

| Instrução | Opcode | Descrição |
|:---|:---|:---|
| PUSH AF | F5 | Empilha AF |
| PUSH BC | C5 | Empilha BC |
| PUSH DE | D5 | Empilha DE |
| PUSH HL | E5 | Empilha HL |
| PUSH IX | DD E5 | Empilha IX |
| PUSH IY | FD E5 | Empilha IY |
| POP AF | F1 | Desempilha AF |
| POP BC | C1 | Desempilha BC |
| POP DE | D1 | Desempilha DE |
| POP HL | E1 | Desempilha HL |
| POP IX | DD E1 | Desempilha IX |
| POP IY | FD E1 | Desempilha IY |
| EX (SP), HL | E3 | Troca HL com topo da stack |
| EX (SP), IX | DD E3 | Troca IX com topo da stack |
| EX (SP), IY | FD E3 | Troca IY com topo da stack |

### Entrada/Saída (I/O)

| Instrução | Opcode | Descrição |
|:---|:---|:---|
| IN A, (n) | DB, n | Entrada para A de porta imediata |
| IN r, (C) | ED 40+r*8 | Entrada para registrador via porta C |
| IN B, (C) | ED 40 | Entrada para B via C |
| IN C, (C) | ED 48 | Entrada para C via C |
| IN D, (C) | ED 50 | Entrada para D via C |
| IN E, (C) | ED 58 | Entrada para E via C |
| IN H, (C) | ED 60 | Entrada para H via C |
| IN L, (C) | ED 68 | Entrada para L via C |
| IN A, (C) | ED 78 | Entrada para A via C |
| OUT (n), A | D3, n | Saída de A para porta imediata |
| OUT (C), r | ED 41+r*8 | Saída de registrador via porta C |
| OUT (C), B | ED 41 | Saída de B via C |
| OUT (C), C | ED 49 | Saída de C via C |
| OUT (C), D | ED 51 | Saída de D via C |
| OUT (C), E | ED 59 | Saída de E via C |
| OUT (C), H | ED 61 | Saída de H via C |
| OUT (C), L | ED 69 | Saída de L via C |
| OUT (C), A | ED 79 | Saída de A via C |

### Instruções de Bloco

| Instrução | Opcode | Descrição |
|:---|:---|:---|
| LDI | ED A0 | Load e incremento |
| LDIR | ED B0 | Load, incremento e repetição |
| LDD | ED A8 | Load e decremento |
| LDDR | ED B8 | Load, decremento e repetição |
| CPI | ED A1 | Compara e incremento |
| CPIR | ED B1 | Compara, incremento e repetição |
| CPD | ED A9 | Compara e decremento |
| CPDR | ED B9 | Compara, decremento e repetição |
| INI | ED A2 | Entrada e incremento |
| INIR | ED B2 | Entrada, incremento e repetição |
| IND | ED AA | Entrada e decremento |
| INDR | ED BA | Entrada, decremento e repetição |
| OUTI | ED A3 | Saída e incremento |
| OTIR | ED B3 | Saída, incremento e repetição |
| OUTD | ED AB | Saída e decremento |
| OTDR | ED BB | Saída, decremento e repetição |

### Controle e Sistema

| Instrução | Opcode | Descrição |
|:---|:---|:---|
| NOP | 00 | Não operação |
| HALT | 76 | Para CPU |
| DI | F3 | Desabilita interrupções |
| EI | FB | Habilita interrupções |
| CPL | 2F | Complementa A (NOT) |
| NEG | ED 44 | Negação de A (complemento de 2) |
| CCF | 3F | Complementa flag carry |
| SCF | 37 | Seta flag carry |
| EX DE, HL | EB | Troca DE com HL |
| EX AF, AF' | 08 | Troca AF com AF' |
| EXX | D9 | Troca registradores alternativos |
| IM 0 | ED 46 | Modo de interrupção 0 |
| IM 1 | ED 56 | Modo de interrupção 1 |
| IM 2 | ED 5E | Modo de interrupção 2 |
| LD A, I | ED 57 | Carrega A com I |
| LD A, R | ED 5F | Carrega A com R |
| LD I, A | ED 47 | Carrega I com A |
| LD R, A | ED 4F | Carrega R com A |

### Reinicialização (RST)

| Instrução | Opcode | Endereço |
|:---|:---|:---|
| RST 00h | C7 | 0x0000 |
| RST 08h | CF | 0x0008 |
| RST 10h | D7 | 0x0010 |
| RST 18h | DF | 0x0018 |
| RST 20h | E7 | 0x0020 |
| RST 28h | EF | 0x0028 |
| RST 30h | F7 | 0x0030 |
| RST 38h | FF | 0x0038 |

---

## Sistema de Flags

O Z80 utiliza um registrador de flags (F) com 6 bits significativos:

| Flag | Bit | Máscara | Nome | Descrição |
|:---|:---:|:---:|:---|:---|
| C | 0 | 0x01 | Carry | Transporte em operações aritméticas |
| N | 1 | 0x02 | Add/Subtract | Indica se a última operação foi subtração |
| PV | 2 | 0x04 | Parity/Overflow | Paridade ou overflow conforme a operação |
| H | 4 | 0x10 | Half Carry | Transporte do bit 3 para o bit 4 |
| Z | 6 | 0x40 | Zero | Resultado zero |
| S | 7 | 0x80 | Sign | Sinal do resultado (bit 7) |

---

## Registradores

### Registradores Principais

| Registrador | Tamanho | Descrição |
|:---|:---:|:---|
| A | 8 bits | Acumulador |
| F | 8 bits | Flags |
| B, C | 8 bits cada | Registradores de uso geral (par BC) |
| D, E | 8 bits cada | Registradores de uso geral (par DE) |
| H, L | 8 bits cada | Registradores de uso geral (par HL) |

### Registradores Alternativos

| Registrador | Descrição |
|:---|:---|
| A', F', B', C', D', E', H', L' | Conjunto alternativo (trocado via EX AF,AF' e EXX) |

### Registradores de Sistema

| Registrador | Tamanho | Descrição |
|:---|:---:|:---|
| PC | 16 bits | Program Counter |
| SP | 16 bits | Stack Pointer |
| IX | 16 bits | Registrador índice X |
| IY | 16 bits | Registrador índice Y |
| I | 8 bits | Registrador de vetor de interrupção |
| R | 8 bits | Registrador de refresh de memória |
| IFF1 | 1 bit | Flip-flop de habilitação de interrupção 1 |
| IFF2 | 1 bit | Flip-flop de habilitação de interrupção 2 |
| IM | 2 bits | Modo de interrupção (0, 1, 2) |

---

## Estados do Barramento

O barramento do Z80 pode estar em um dos seguintes estados:

| Estado | Sinais Ativos | Descrição |
|:---:|:---|:---|
| 0 | — | IDLE — Nenhuma operação |
| 1 | MREQ + RD | Leitura de memória |
| 2 | MREQ + WR | Escrita de memória |
| 3 | IOREQ + RD | Leitura de I/O |
| 4 | IOREQ + WR | Escrita de I/O |

### Sinais de Controle do Barramento

| Sinal | Descrição |
|:---|:---|
| MREQ | Memory Request — acesso à memória em andamento |
| IOREQ | I/O Request — acesso a I/O em andamento |
| RD | Read — ciclo de leitura |
| WR | Write — ciclo de escrita |
| M1 | Machine Cycle 1 — ciclo de busca de instrução |
| CS_ROM | Chip Select ROM — endereço entre 0x0000-0x7FFF |
| CS_RAM | Chip Select RAM — endereço entre 0x8000-0xFFFF |
| RFSH | Refresh — sinal de refresh para DRAM |
| HALT | Processador parado (instrução HALT executada) |
| BUSREQ | Bus Request — solicitação externa do barramento |
| BUSACK | Bus Acknowledge — barramento liberado |
| WAIT | Solicitação de ciclo de espera |

---

## Exemplo de Debug

O sistema de debug fornece saída detalhada do estado do barramento durante a execução:
BUS: MREQ=0 IOREQ=1 RD=0 WR=1 M1=0 CS_ROM=0 CS_RAM=1
SET_ADDRESS: 0000 -> PORTB:00 PORTC:00
START_MEM_READ: BUS: MREQ=0 IOREQ=1 RD=0 WR=1 M1=0 CS_ROM=0 CS_RAM=1
END_MEM_READ: BUS: MREQ=1 IOREQ=1 RD=1 WR=1 M1=1 CS_ROM=1 CS_RAM=1


A primeira linha mostra o estado do barramento durante a busca do opcode. MREQ=0 e RD=0 indicam uma leitura de memória ativa. M1=0 confirma que é um ciclo de fetch de instrução. CS_ROM=0 indica que a ROM está selecionada (endereço abaixo de 0x8000).

A segunda linha mostra o endereço sendo colocado no barramento (0x0000) através das portas B e C do PIC. A terceira linha confirma o início da leitura com os mesmos sinais. A quarta linha mostra o fim da leitura, com todos os sinais retornando ao estado inativo (MREQ=1, RD=1, M1=1).

---

## Resumo do Projeto

 Z80-PIC v2.2 

 CPU Emulada: Zilog Z80 
 Plataforma: PIC18F6722 (8 bits) 
 Instruções: 244 + Extensões 
 Completude: 100% 
 Prefixos: CB, ED, DD, FD 
 Temporização: T-states exatos 
 Debug: Barramento + Registradores + Flags 
 Interrupções: INT, NMI, IM 0/1/2, RETI, RETN 
 Barramento: MREQ, IOREQ, RD, WR, M1, CS, RFSH

---

## Autor

**Marcos Roberto Braga**

E-mail: noelmrb_tec@yahoo.com

Instituto Informal de Educação, Ciência e Tecnologia

Departamento de Engenharia Eletrônica e Sistemas Embarcados

---

## Licença

Este projeto está licenciado sob a licença MIT.

---

> *"Emular um Z80 em um PIC de 8 bits não é apenas um exercício técnico. É uma declaração de que o passado da computação merece ser preservado, compreendido e executado ciclo por ciclo, T-state por T-state, com precisão absoluta."*

---

**O Z80 vive. Em um PIC. Com 100% das instruções.**
