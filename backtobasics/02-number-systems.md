# Lesson 02 — Binary, Decimal, and Hexadecimal Number Systems

> **Track:** RootVector NASM x86-64 Assembly  
> **Phase:** Computer and number-system foundations  
> **Environment:** Ubuntu on WSL2  
> **Status:** Core learning and conversion checkpoint passed.

## Learning objectives

- Understand binary, decimal, and hexadecimal.
- Convert between the three number systems.
- Understand bit width and why hexadecimal is useful to programmers.
- Read hexadecimal values used in registers and debugging output.

## 1. Binary (base 2)

Binary uses two symbols: `0` and `1`. Digital systems represent information using combinations of bits.

A bit is one binary digit. A byte contains 8 bits.

Each binary position represents a power of two:

| Position (right to left) | Power | Value |
|---:|---:|---:|
| 7 | 2⁷ | 128 |
| 6 | 2⁶ | 64 |
| 5 | 2⁵ | 32 |
| 4 | 2⁴ | 16 |
| 3 | 2³ | 8 |
| 2 | 2² | 4 |
| 1 | 2¹ | 2 |
| 0 | 2⁰ | 1 |

To convert binary to decimal, add the place values whose bits are `1`.

Example:

```text
00000101
= 4 + 1
= 5
```

Another example:

```text
00001010
= 8 + 2
= 10
```

## 2. Decimal (base 10)

Decimal uses ten symbols: `0` through `9`.

Each position represents a power of ten. For example:

```text
352 = (3 × 100) + (5 × 10) + (2 × 1)
```

## 3. Hexadecimal (base 16)

Hexadecimal uses sixteen symbols:

```text
0 1 2 3 4 5 6 7 8 9 A B C D E F
```

The letters represent values 10 through 15:

| Hex digit | Decimal |
|---|---:|
| A | 10 |
| B | 11 |
| C | 12 |
| D | 13 |
| E | 14 |
| F | 15 |

The prefix `0x` commonly indicates a hexadecimal literal.

Hexadecimal place values are powers of 16:

| Position | Power | Value |
|---:|---:|---:|
| 3 | 16³ | 4096 |
| 2 | 16² | 256 |
| 1 | 16¹ | 16 |
| 0 | 16⁰ | 1 |

Example:

```text
0x2A = (2 × 16) + 10
     = 32 + 10
     = 42
```

## 4. Why programmers use hexadecimal

Long binary strings are difficult for humans to read. Hexadecimal is a compact way to represent the same bits.

One hexadecimal digit represents exactly four bits:

| Binary | Hex |
|---|---|
| 0000 | 0 |
| 0001 | 1 |
| 1010 | A |
| 1111 | F |

Example:

```text
Binary:      1111 0000
Hexadecimal:    F    0

11110000 = 0xF0
```

This is especially useful when inspecting register values, memory, addresses, and machine code.

## 5. Conversion methods

### Binary to decimal

Add the powers of two for every bit set to 1.

```text
00101010
= 32 + 8 + 2
= 42
```

### Decimal to binary

Repeatedly divide by 2 and record the remainders from bottom to top, or build the number from powers of two.

Example:

```text
25 = 16 + 8 + 1
   = 00011001 (8-bit binary)
```

### Hexadecimal to decimal

Multiply each digit by its power-of-16 place value and add.

```text
0x64 = (6 × 16) + 4
     = 96 + 4
     = 100
```

### Decimal to hexadecimal

Repeatedly divide by 16. Read the remainders from bottom to top. Remainders 10–15 become A–F.

Example:

```text
127 ÷ 16 = 7 remainder 15
15 = F

127 decimal = 0x7F
```

### Binary to hexadecimal

Group bits into groups of four, starting from the right. Convert each group to one hex digit.

```text
01111111
0111 1111
  7    F

= 0x7F
```

## 6. Useful verified examples

| Decimal | Binary (8-bit) | Hexadecimal |
|---:|---|---|
| 10 | `00001010` | `0x0A` |
| 16 | `00010000` | `0x10` |
| 25 | `00011001` | `0x19` |
| 31 | `00011111` | `0x1F` |
| 42 | `00101010` | `0x2A` |
| 63 | `00111111` | `0x3F` |
| 100 | `01100100` | `0x64` |
| 127 | `01111111` | `0x7F` |
| 128 | `10000000` | `0x80` |
| 183 | `10110111` | `0xB7` |
| 202 | `11001010` | `0xCA` |
| 255 | `11111111` | `0xFF` |

## 7. Connection to NASM

```asm
mov rax, 42
mov rbx, 0x2A
```

Both instructions load the same numeric value, written in different source notations. The CPU ultimately stores bits.

## 8. Checkpoint and progress

- [x] Explain binary, decimal, and hexadecimal.
- [x] Convert binary to decimal.
- [x] Convert decimal to hexadecimal.
- [x] Convert binary to hexadecimal.
- [x] Explain why one hex digit corresponds to four bits.
- [x] Explain why hexadecimal is easier to read than long binary strings.

**Lesson 2 status: Passed.**
