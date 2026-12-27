# Lesson 01 — Computer and x86-64 Fundamentals

> **Track:** RootVector NASM x86-64 Assembly  
> **Architecture:** x86-64 (AMD64)  
> **Environment:** Ubuntu on WSL2  
> **Status:** Introduced; original practical checkpoint verification is pending.

## Learning objectives

- Understand the basic role of the CPU.
- Distinguish CPU registers from RAM.
- Understand bits, bytes, and fixed-width values.
- Recognize the x86-64 architecture and the purpose of assembly language.
- Know the basic tools used in this course.

## 1. What is a CPU?

The **Central Processing Unit (CPU)** executes program instructions. At a simplified level, it repeatedly:

1. Fetches an instruction.
2. Decodes what the instruction means.
3. Executes the operation.
4. Continues with the next instruction, unless control flow changes.

The CPU contains several important components, including execution units, registers, and caches. We will study these in more detail as the course progresses.

## 2. Registers and RAM

A **register** is a small, very fast storage location inside the CPU. Registers hold values, addresses, and intermediate results that instructions need.

**RAM** is the computer's main working memory. It stores program instructions and data while programs are running.

| Registers | RAM |
|---|---|
| Inside the CPU | Main memory outside the CPU |
| Very small amount of storage | Much larger capacity |
| Extremely fast access | Higher latency than registers |
| Hold immediate operands, addresses, and intermediate values | Holds program data and instructions |

A register can hold the address of a location in RAM. The program can then access data at that address.

## 3. Bits and bytes

- A **bit** is one binary digit: `0` or `1`.
- A **byte** is 8 bits.
- A **bit width** is the number of bits used to represent a value.

Examples:

```text
1 bit:   1
8 bits:  00000101
16 bits: 0000000000000101
```

A fixed-width value has a limited number of possible bit patterns. With 8 bits there are \(2^8 = 256\) patterns.

## 4. What is x86-64?

x86-64 (also called AMD64) is a 64-bit extension of the x86 instruction-set architecture. This course uses:

- **Architecture:** x86-64
- **Assembler:** NASM
- **Operating environment:** Ubuntu on WSL2
- **Executable format:** 64-bit ELF
- **Linker:** `ld`

The 64-bit architecture includes 64-bit general-purpose registers and a 64-bit instruction pointer.

## 5. What is Assembly language?

Assembly language is a human-readable representation of machine instructions. An assembler translates NASM source code into machine code.

Example:

```asm
mov rax, 5
```

This instruction moves the immediate value 5 into the 64-bit RAX register.

Assembly gives direct control over operations such as moving values, arithmetic, memory access, branches, and system calls. It also requires the programmer to manage details that higher-level languages often hide.

## 6. Course tools

| Tool | Purpose |
|---|---|
| `uname -m` | Reports the machine architecture |
| `lscpu` | Displays CPU information |
| `nasm` | Assembles `.asm` source files |
| `ld` | Links object files into executables |
| `gdb` | Debugs and inspects execution |
| `objdump` | Displays disassembly and object information |
| `readelf` | Inspects ELF metadata |
| `strace` | Observes Linux system calls |

Useful initial checks:

```bash
uname -m
lscpu
nasm -v
ld --version
gdb --version
```

On an x86-64 Linux environment, `uname -m` commonly reports `x86_64`.

## 7. Checkpoint

Be able to explain, in your own words:

- [ ] What the CPU does.
- [ ] What a register is.
- [ ] How a register differs from RAM.
- [ ] What a bit and a byte are.
- [ ] What x86-64 means.
- [ ] What NASM does.
- [ ] What the assembler and linker each produce/do.
- [ ] Run and explain the environment-inspection commands.

## Progress record

- [x] CPU, registers, bits/bytes, and x86-64 introduced.
- [ ] Original Lesson 1 practical checkpoint fully verified.

**Status note:** The concepts were introduced, but do not mark Lesson 1 fully complete until the checkpoint is repeated and verified.
