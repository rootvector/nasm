# Memory and Memory Addresses

We have mostly worked with CPU registers, But registers have limited storage.

Program also need to store larger amounts of data. That's where RAM (memory) comes in.

### What is a memory address?

Think of RAM as a collection of numbered storage locations.
Each location has an address and stores one bytes.

**Example**

*address*       *stored byte*

0x1000          0x41

0x1001          0x42

0x1002          0x43


In this example the address 0x1000 contains 0x41.

Each address identifies a byte.


### How does NASM access memory?

Look at this example:

```bash
section .data
    number db 25

section .text
global _start

_start:
    mov al, [number]

    mov eax, 60
    xor edi, edi
    syscall
```


In this example:

- `db` reserves one byte and initializes it with 25.

- `[number]` means access the memory at the address represented by `number`.

- `AL` receives the value stored there.

- `mov al, [number]` loads the byte stored at the memory address `number`.


## Little-endian Byte Ordering

Suppose we have 32-bit value:

```bash
0x12345678
```

it contains four bytes:

```bash
12 34 56 78
```

*x86-64 uses little-endian storage, meaning the least significant byte comes first (at the lowest memory address).*

```bash
value: 0x12345678

78          56          34          12
0x1000      0x1001      0x1002      0x1003
```

Lowest address on the left. Each cell represents one byte.

Here:

- `78` is the least significant byte.

- `12` is the most significant byte.

- Memory stores `78 65 34 12`.


**Example**

```bash
section .data
    number dd 0xA1B2C3D4

section .text
global _start

_start:
    mov eax, [rel number]

    mov eax, 60
    xor edi, edi
    syscall

```

Here:

- `dd` reserves and initializes 4 bytes.

- `EAX` receives the complete 32-bit value.


Assemble:

```bash
nasm -f elf64 -g -F dwarf memory.asm -o memory.o
ld memory.o -o memory
```

Inspect the data section:

```bash
objdump -s -j .data memory
```

*Note:*

In 64-bit mode, NASM supports different ways to address memory.

```bash
mov eax, [number]
```

uses an absolute address by default. NASM warns that relying on this implicit behaviour is deprecated.

For a normal Linux x86-64 program, prefer RIP-relative addressing for accessing static data:

```bash
mov eax, [rel number]
```

- `rel` tells NASM to calculate the address relative to the instruction pointer (RIP).

**Let's inspect the actual memory.**

```bash
gdb ./bin/memory

break _start
run
x/4xb &number
```

**Expected memory bytes:**

```bash
0xd4  0xc3  0xb2  0xa1
```

**Then inspect the complete 32-bit value:**

```bash
x/wx &number

expected:

0xa1b2c3d4
```



## Memory Addressing: Registers and Pointers

Now let's understand something important: a register can also hold a memory address.

This is the foundation of pointers in assembly.

Consider:

```bash
section .data
    number dd 100

section .text
global _start

_start:
    lea rbx, [rel number]
    mov eax, [rbx]

    mov eax, 60
    xor edi, edi
    syscall
```

Now understand the two important instructions:

```bash 
lea rbx, [rel number]
```

Loads the address of `number` into RBX.

```bash
mov eax, [rbx]
```

Reads four bytes from the memory address stored in RBX.

- RBX points to the memory location of number

- EAX loaded value


**Importand distinction**

Instruction                     Meaning

`lea rbx, [rel number]`         load address

`mov eax, [rbx]`                load value from address

`mov eax, 100`                  load immediate value


## Indexed Memory Addressing

Now we'll learn how to access different memory locations using a register and an offset.

Consider:

```bash
section .data
    numbers dd 10, 20, 30, 40
```

Each dd element occupies 4 bytes.

Array memory layout:

+0          10

+4          20

+8          30

+12         40

offsets relative to the beginning of the array.


Suppose:

```bash
lea rbx, [rel numbers]
mov eax, [rbx + 8]
```

eax contain the value 30. because each element occupies 4 bytes.

*check out the example `array.asm`*



## Stack Memory

The stack is a region of memory used to temporarily store data, function information, return addresses, and more.

The stack follows LIFO - Last In, First Out.

On most architectures the stack pointer moves toward lower memory addresses as frames are pushed, while heap grows upward towards higher addresses.

In x86-64, the `RSP` register (Stack Pointer) tracks the current top of the stack.

1. Push - Store data on the stack

```bash
mox rax, 100
push rax
```

What happens?

- RAX contains 100.

- `push rax` decreases RSP by 8 bytes.

- The value 100 is stored on the stack

2. POP - Retrieve data from the stack

```bash
pop rax
```

What happens?

- The value at the top of the stack is retrieved.

- It is placed into RBX.

- RSP increases by 8 bytes.


After push rax:

Top of stack rsp points here.

After pop:

RSP moves back up by 8 bytes.


Consider:

```bash
mov rax, 50
mov rbx, 75

push rax
push rbx

pop rcx
pop rdx
```

Here:

- RAX contains 50

- RBX contains 75

- PUSH RAX push value of RAX into top of the stack (reduce the stack pointer RSP by 8 bytes).

- PUSH RBX save as RAX

- POP RCX pop the value from the stack where the stack pointer is pointing in this case on the value 75 which will gets stored in RCX.

- POP RDX now the value 75 is already poped and the stack was pointing on value 50 so RDX cotains 50 after execution of this instruction.


**Why do we need a stack?**

The original function may need to preserve some values while the called function performs its work.

The stack helps preserve those values.

For example:

```bash
mov rax, 100
push rax

mov rax, 500

pop rbx             ; rbx contain the value 100
```

The original value was preserved on the stack.

Notice that POP does not erase the original register values. It only loads the stack value into its destination register.


## CALL and RET

These instructions are fundamental to function calls.

- `CALL` transters execution to a function and saves the return address on the stack.

- 'RET` retrives that return address and returns execution to the caller.


**Exaple**

```bash
section .text
global _start

_start:
    mov rax, 10

    call my_function            ; call the my_function and saves the return address on the stack.

    mov rbx, 20

    mov eax, 60
    xor edi, edi
    syscall

my_function:
    mov rcx, 30
    ret                         ; Return address and returns execution to the caller.
```



## Function Arguments

How do we send data to a function?

Consider:

```bash
section .text
global _start

_start:
    mov rdi, 10             ; RDI contains the first argument: 10
    mov rsi, 20             ; RSI contains the second argument: 20

    call add_numbers        ; call the add_numbers function and pass the args RDI and RSI
                            ; add_numbers(rdi, rsi, rdx, rcx, r8, r9)
                            ;              1st, 2nd, 3rd, 4th, 5th, 6th
                            ; Why these registers?
                            ; Under the Linux x86-64 System V ABI, integer/pointer function arguments are normally passed.
    nop                     ; No operation instruction stop the value from changing
    
    mov eax, 60
    xor edi, edi
    syscall

add_numbers:
    mov rax, rdi            ; moves rdi value into rax, rax = rdi now rax contains the value 10
    add rax, rsi            ; add the value of rax and rsi and stores it into rax, rax = rax + rsi
    ret                     ; return to the caller and save the return address to a stack
```


**Why these registers?**

add_numbers(rdi, rsi, rdx, rcx, r8, r9)
            1st, 2nd, 3rd, 4th, 5th, 6th


Under the Linux x86-64 System V ABI, integer/pointer function arguments are normally passed.

Integer return values are normally placed in RAX


## Preserve Register across function calls

There is one important rule in the System V AMD64 calling convention.

Registers are divided into two groups:

Caller-saved registers

The called function may change these. If the caller needs their original values, it must save them.

- RAX
- RCX
- RDX
- RSI
- RDI
- R8–R11


Callee-saved registers

The called function must restore these to their original values before returning, if it modifies them.

- RBX
- RBP
- R12–R15

RSP must also be restored to its appropriate value before returning.


*Example*

```bash
section .text
global _start

_start:
    mov rbx, 100                ; rbx = 100
    mov rdi, 20                 ; rdi = 20

    call my_function            ; call the function

    nop

    mov eax, 60
    xor edi, edi
    syscall

my_function:
    push rbx                    ; push the value of rbx into stack

    mov rbx, 500                ; now rbx = 500
    mov rax, rdi                ; rax = 20
    add rax, 10                 ; add rax + 10, rax = 30

    pop rbx                     ; return back the rbx original value so, rbx = 100
    ret
```


