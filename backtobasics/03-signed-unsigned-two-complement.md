# Lesson 03 — Signed and Unsigned Integers, Two's Complement, and Overflow

> **Track:** RootVector NASM x86-64 Assembly  
> **Phase:** Computer and number-system foundations  
> **Environment:** Ubuntu on WSL2  
> **Status:** Core concepts and checkpoint passed; flag behaviour was revisited in Lesson 4.

## Learning objectives

- Distinguish signed and unsigned interpretations.
- Calculate representable ranges for fixed-width integers.
- Understand two's-complement negative numbers.
- Explain wraparound and overflow.
- Distinguish carry (CF) from signed overflow (OF).

## 1. Fixed-width values

A register or operand has a defined width. An 8-bit value contains exactly eight bits.

There are \(2^8 = 256\) possible bit patterns.

How those patterns are interpreted depends on whether the program treats the value as signed or unsigned.

## 2. Unsigned 8-bit range

All eight bits contribute to a non-negative value.

Range:

```text
0 to 255
```

Examples:

| Bits | Unsigned value |
|---|---:|
| `00000000` | 0 |
| `00000001` | 1 |
| `01111111` | 127 |
| `10000000` | 128 |
| `11111111` | 255 |

## 3. Signed 8-bit range: two's complement

In x86, signed integers are commonly represented using two's complement.

For an 8-bit signed integer, the range is:

```text
-128 to +127
```

The most significant bit is the sign bit in this interpretation:

- MSB 0: non-negative.
- MSB 1: negative.

The same bits can mean different things:

| 8-bit pattern | Unsigned interpretation | Signed interpretation |
|---|---:|---:|
| `00000000` | 0 | 0 |
| `01111111` | 127 | 127 |
| `10000000` | 128 | -128 |
| `11111111` | 255 | -1 |
| `11111010` | 250 | -6 |
| `11001000` | 200 | -56 |

The CPU stores the bit pattern; it does not store a separate signed/unsigned label with it.

## 4. Finding a negative value using two's complement

To form the 8-bit two's-complement representation of a negative number:

1. Write the positive magnitude in 8-bit binary.
2. Invert every bit.
3. Add 1.

Example: represent -3.

```text
+3:       00000011
Invert:   11111100
Add 1:    11111101

-3 = 11111101
```

More examples:

| Decimal | 8-bit two's-complement |
|---:|---|
| -1 | `11111111` |
| -3 | `11111101` |
| -7 | `11111001` |
| -10 | `11110110` |

## 5. Wraparound and unsigned carry

An 8-bit destination can store only the low 8 bits of an arithmetic result. Any carry beyond bit 7 is not retained in the 8-bit destination.

Example:

```text
255 + 1 = 256 mathematically

  11111111
+ 00000001
-----------
1 00000000

Stored 8-bit result: 00000000
Carry out: 1
```

The result wraps to zero in AL. For this addition, CF = 1.

Another example:

```text
250 + 10 = 260
260 modulo 256 = 4
```

Stored result is 4, with an unsigned carry.

## 6. Signed overflow

Signed overflow occurs when the mathematical signed result is outside the range representable by the destination width.

For signed 8-bit values, the range is -128 to +127.

Example:

```asm
mov al, 127
add al, 1
```

The stored bit pattern becomes:

```text
01111111 + 00000001 = 10000000
```

The bit pattern `10000000` represents -128 as signed, but the mathematical result was +128. Therefore signed overflow occurs: OF = 1.

In this example, CF = 0. This shows that CF and OF are not interchangeable.

## 7. Carry Flag versus Overflow Flag

| Flag | Main interpretation |
|---|---|
| CF — Carry Flag | Unsigned carry out on addition; unsigned borrow indication on subtraction |
| OF — Overflow Flag | Signed result exceeded the representable range |

Example: 8-bit `127 + 1`:

- Result bits: `10000000`
- CF = 0
- OF = 1

Example: 8-bit `255 + 1`:

- Result bits: `00000000`
- CF = 1
- OF = 0

## 8. Signedness is chosen by the operation/context

For example:

```asm
mov al, 200
```

This loads the bit pattern `11001000` (`0xC8`). The CPU does not automatically decide that it is unsigned.

The same pattern can be interpreted as:

- Unsigned: 200
- Signed: -56

Later, the program's comparison instruction determines which interpretation is intended. For example, `JA` is for unsigned above, while `JG` is for signed greater-than.

## 9. Checkpoint

- [x] State the unsigned 8-bit range: 0 to 255.
- [x] State the signed 8-bit two's-complement range: -128 to +127.
- [x] Explain that the same bits can have signed and unsigned interpretations.
- [x] Form negative values using invert-and-add-one.
- [x] Explain 8-bit wraparound.
- [x] Distinguish CF from OF.

**Lesson 3 status: Passed.**
