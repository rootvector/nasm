# Lesson 04 — CPU Flags, Registers, Arithmetic, and Control Flow

> **Track:** RootVector NASM x86-64 Assembly  
> **Architecture:** x86-64 (AMD64)  
> **Environment:** Ubuntu on WSL2  
> **Status:** In progress — concepts practised; final practical checkpoint not yet passed.

## Learning objectives

- Explain the purpose of RFLAGS and the main status flags.
- Inspect flags and registers with GDB.
- Understand the RAX/EAX/AX/AH/AL register family.
- Explain `SUB` and `CMP`.
- Trace `JMP` and conditional jumps.
- Choose signed and unsigned conditional jumps correctly.

## 1. RFLAGS and status flags

The x86-64 RFLAGS register contains status and control bits. Important status flags:

| Flag | Bit | Meaning |
|---|---:|---|
| CF | 0 | Carry out on addition; borrow indication on subtraction |
| PF | 2 | Set if the low result byte has even parity |
| AF | 4 | Auxiliary carry/borrow between bit 3 and bit 4 |
| ZF | 6 | Set when the result is zero |
| SF | 7 | Copies the result's most significant bit |
| OF | 11 | Set when signed arithmetic overflows |

CF is primarily useful for unsigned arithmetic/comparisons; OF indicates signed overflow. SF alone is not enough to decide every signed comparison.

### Example: zero result

```asm
mov al, 5
sub al, 5
```

Result: AL = 0; CF = 0, OF = 0, ZF = 1, SF = 0.

### Example: unsigned carry

```asm
mov al, 255
add al, 1
```

Result: AL = `0x00`; CF = 1, ZF = 1, OF = 0, SF = 0.

### Example: signed overflow

```asm
mov al, 127
add al, 1
```

Result: AL = `0x80`; CF = 0, OF = 1, SF = 1, ZF = 0.

### Example: signed and unsigned interpretations

```asm
mov al, 120
add al, 20
```

The result is `0x8C` (`10001100`): unsigned 140, signed -116. Flags: CF = 0, OF = 1, SF = 1, ZF = 0.

## 2. Inspecting flags with GDB

Build a debug executable:

```bash
nasm -f elf64 -g -F dwarf flags.asm -o flags.o
ld flags.o -o flags
gdb ./flags
```

Useful GDB commands:

```gdb
break _start
run
si
info registers eflags
p/t $eflags
```

Extract individual bits:

```gdb
p (($eflags >> 0) & 1)    # CF
p (($eflags >> 6) & 1)    # ZF
p (($eflags >> 7) & 1)    # SF
p (($eflags >> 11) & 1)   # OF
```

Inspect flags immediately after the instruction being studied. A later arithmetic or logical instruction may change them.

`si` steps one machine instruction. `NOP` means no operation and does not change ordinary data or arithmetic flags. NOP does not pause a program by itself; GDB pauses because it is stepping or has reached a breakpoint.

Example:

```asm
section .text
global _start

_start:
    mov al, 5
    sub al, 5
    nop

    mov eax, 60
    xor edi, edi
    syscall
```

## 3. General-purpose register sizes

x86-64 has 16 general-purpose 64-bit registers. The RAX family:

| Name | Width | Part |
|---|---:|---|
| RAX | 64 bits | Full register |
| EAX | 32 bits | Low 32 bits |
| AX | 16 bits | Low 16 bits |
| AH | 8 bits | Bits 8–15 |
| AL | 8 bits | Low 8 bits |

Important write behaviour:

- Writing EAX clears the upper 32 bits of RAX (zero-extension).
- Writing AX, AH, or AL does not clear the other bits of RAX.

Example:

```asm
mov rax, 0x123456789ABCDEF0
mov al, 0x11
```

After the second instruction:

```text
RAX = 0x123456789ABCDE11
EAX = 0x9ABCDE11
AX  = 0xDE11
AL  = 0x11
```

Then `mov eax, 60` makes RAX equal to `0x000000000000003C`.

Other common registers include RBX, RCX, RDX, RSI, RDI, RSP, and RBP. RSP is the stack pointer. RBP is often used as a frame pointer, but register roles can depend on the instruction and calling convention.

Registers are small, fast CPU storage. RAM is main memory. A register can contain a value or a memory address.

## 4. The `SUB` instruction

Syntax:

```asm
sub destination, source
```

Operation:

```text
destination = destination - source
```

Example:

```asm
mov al, 15
mov bl, 5
sub al, bl
```

Result:

- AL = 10
- BL = 5 (unchanged)
- ZF = 0
- CF = 0
- SF = 0
- OF = 0

Example with unsigned borrow:

```asm
mov al, 5
sub al, 10
```

Result bits: `11111011` (`0xFB`, signed -5). CF = 1, ZF = 0, SF = 1, OF = 0.

Example with signed overflow:

```asm
mov al, 128
sub al, 1
```

If interpreted as signed, the operation is -128 - 1 = -129, outside the signed 8-bit range. The stored result is `0x7F` (signed +127). CF = 0, SF = 0, OF = 1, ZF = 0.

## 5. The `CMP` instruction

`CMP` performs a subtraction for the purpose of updating flags, but it discards the result. It does not change either compared operand.

```asm
mov al, 8
mov bl, 12
cmp al, bl
```

After CMP:

- AL remains 8.
- BL remains 12.
- ZF = 0.
- CF = 1 (unsigned borrow).
- A signed `JL` or unsigned `JB` would be taken.

### CMP versus SUB

| Instruction | Updates flags | Stores subtraction result in destination |
|---|---|---|
| `CMP destination, source` | Yes | No |
| `SUB destination, source` | Yes | Yes |

CMP itself does not select signedness. The conditional jump used afterward determines the interpretation.

## 6. Unconditional jump: `JMP`

`JMP` always transfers execution to its target label. It does not test flags.

```asm
mov al, 10
jmp skip
mov al, 20       ; skipped

skip:
mov bl, 5
```

Final: AL = 10, BL = 5.

## 7. Conditional jumps

Conditional jumps test flags. They are often used after CMP.

### Equality and zero aliases

| Instruction | Meaning | Condition |
|---|---|---|
| JE | Jump if equal | ZF = 1 |
| JZ | Jump if zero | ZF = 1 |
| JNE | Jump if not equal | ZF = 0 |
| JNZ | Jump if not zero | ZF = 0 |

JE and JZ behave identically. JNE and JNZ behave identically. After CMP, JE/JNE are often natural names; after arithmetic, JZ/JNZ may be more descriptive.

### Signed comparisons

| Instruction | Meaning | Condition |
|---|---|---|
| JG | Signed greater than | ZF = 0 and SF = OF |
| JGE | Signed greater than or equal | SF = OF |
| JL | Signed less than | SF != OF |
| JLE | Signed less than or equal | ZF = 1 or SF != OF |

Equality counts for JGE and JLE, but not JG and JL.

### Unsigned comparisons

| Instruction | Meaning | Condition |
|---|---|---|
| JA | Unsigned above | CF = 0 and ZF = 0 |
| JAE | Unsigned above or equal | CF = 0 |
| JB | Unsigned below | CF = 1 |
| JBE | Unsigned below or equal | CF = 1 or ZF = 1 |

### Signed versus unsigned families

| Comparison | Signed | Unsigned |
|---|---|---|
| Greater / above | JG | JA |
| Greater or equal | JGE | JAE |
| Less / below | JL | JB |
| Less or equal | JLE | JBE |

Example: AL = 200 (`0xC8`), BL = 100 (`0x64`).

- Unsigned: 200 > 100, so JA is taken.
- Signed: -56 is not greater than 100, so JG is not taken.

## 8. Control-flow tracing examples

### JE not taken, then JMP

```asm
mov al, 10
mov bl, 5
cmp al, bl
je equal

mov cl, 1
jmp finish

equal:
mov cl, 2

finish:
mov dl, 9
```

Since 10 is not equal to 5, JE is not taken. CL becomes 1. JMP skips the `mov cl, 2`. DL becomes 9.

### JNE not taken

```asm
mov al, 7
mov bl, 7
cmp al, bl
jne different

mov cl, 5
jmp finish

different:
mov cl, 9

finish:
```

Since the values are equal, ZF = 1 and JNE is not taken. CL becomes 5.

## 9. Progress and remaining work

Practised successfully:

- [x] Main status flags and their meanings.
- [x] GDB commands for inspecting flags.
- [x] RAX/EAX/AX/AH/AL sizes and write behaviour.
- [x] Signed and unsigned interpretations.
- [x] SUB result and flag prediction.
- [x] CMP versus SUB.
- [x] JMP tracing.
- [x] JE, JNE, JZ, JNZ.
- [x] Signed jumps JG, JGE, JL, JLE.
- [x] Unsigned jumps JA, JAE, JB, JBE — concepts introduced and practised.

Still to do:

- [ ] Finish current exercise: AL = 5, BL = 10, CMP; identify which of JA, JAE, JB, JBE jump.
- [ ] Complete a mixed exercise combining CMP, JMP, and conditional jumps.
- [ ] Build and run a NASM control-flow program independently.
- [ ] Inspect registers and flags in GDB for the practical program.
- [ ] Pass the final explanation checkpoint.

**Lesson 4 is not complete yet.**

**Next in the broader roadmap:** bitwise operations, masks, shifts, memory addresses, and little-endian byte order remain. Later, revisit and deepen branches and control flow in the roadmap's CPU execution/control-flow phase.
