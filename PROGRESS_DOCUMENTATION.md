# Day 1 – Setting Up the OS Development Environment

## Tools Installed

We configured three essential tools for OS development:

- **NASM (Netwide Assembler):** An assembler used to convert Assembly language code into machine code.
- **Make:** A build automation tool used to automate compilation and other build tasks.
- **QEMU:** A virtual machine emulator used to run and test our operating system without requiring physical hardware.

## Files Made
1. **src/main.asm** Our core logic
2. **Makefile** Our building script

## `main.asm`

### BIOS Boot Process

We learned about the legacy BIOS boot process:

- When a computer boots using legacy BIOS, the BIOS loads the boot sector into memory at address `0x7C00` (conventionally).
- The boot sector must be exactly **512 bytes**.
- The last two bytes must contain the boot signature `0xAA55`.

```asm
dw 0xAA55
```

Because x86 uses little-endian byte ordering, this value is stored in memory as:

```text
55 AA
```

The BIOS checks this signature to determine whether the boot sector is valid.

### Assembly Execution

Unlike high-level languages such as Java or C++, basic Assembly code does not have a predefined `main()` function.

The CPU executes instructions sequentially, starting from the designated execution address.

### CPU Instructions

- **HLT (Halt):** Stops the CPU from executing further instructions until an interrupt or other applicable event occurs.

Example:

```asm
hlt
```

## `Makefile`

We learned the basic syntax of a Makefile:

```makefile
target: prerequisites
	command
```

- **Target:** The file or task we want to build.
- **Prerequisites:** Dependencies required by the target.
- **Command:** The command executed to produce the target.

## Compiler

Basic NASM command:

```bash
nasm main.asm -f bin -o main.bin
```

Explanation:

- `main.asm`: Input Assembly source file.
- `-f bin`: Generates a raw binary file without an object-file format.
- `-o main.bin`: Specifies the output filename.

## Virtual

We used QEMU to emulate a computer with a floppy disk image:

```bash
qemu-system-i386 -fda main.bin
```

- `qemu-system-i386`: Starts an emulated 32-bit x86 machine.
- `-fda`: Attaches the specified file as a floppy disk image.

## Summary

By the end of Day 1, we:

- Installed NASM, Make, and QEMU.
- Learned the basics of the legacy BIOS boot process.
- Understood the significance of memory address `0x7C00`.
- Learned about the `0xAA55` boot signature.
- Understood sequential Assembly execution and the `HLT` instruction.
- Learned basic Makefile syntax.
- Compiled Assembly code into a raw binary.
- Ran our initial OS image using QEMU.



# Day 2 – Preparing Assembly

## What We Did?

We spent our whole good day learning some basic things which are essential for our journey of this.

## What Did We Learn?

Many of the basic commands such as :

### Operations

- Addition, `add`

	```asm
	add ax, bx
	```

	It addes bx to ax

	[Similarly Subtraction, `sub`]

- Multiplication, `mul`

	```asm
	mul cx
	```
	It multiplies ax to cx
	See how we didn't provide ax as its the by defaut variable for this one 

	Note: If this multiply overflows it will go to as `dx:ax`

### Memory

- `section .data`

	We use this to init our custom variables into ram probably due to best practice.

	Syntax for variables

	```asm
	name db 'Hello', 0
	```

	Here name is custom variable name,
	db is flag for size
	then value
	here 0 is just for terminator for string `'\0'`

	#### How do we access this variable?

	For address we use `name`

	For value we use `[name]`

- Size Flags
	- `db`: 8 bits
	- `dw`: 16 bits
	- `dd`: 32 bits

	Note: 8 bits = 1 byte

### Conditional Statements

- Compare

	```asm
	cmp ax, bx
	```

	Note: these doesn't modify the `ax` or `bx` but changes `zf` and `cf` flags

	`zf` tells if equal or not

	`cf` tells if smaller or greater

- Result of Compare

	We use jump statements for result evaluation
	
	use short jumps

	`je`: jump if equals

	`ja`: jump if above (unsigned)
	
	`jb`: jump if below (unsigned)

	`jg`: jump if greater (signed)
	
	`jl`: jump if smaller (signed)

	`jz`: jump if zero 
	
	`jne`: jump if not equal

	`jge`: jump if greater or equal

	Note: Similarly any combiation

### Loop `loop`

	```asm
	Test:
		loop Test
	```

	It does what name suggests

	Note: it decrements `cx`, And will loop untill `cx != 0`

	So don't forget to set cx before hand its like for loops `i`

### `si` Index

	It is just a another registorer but coneviently used for indexes

### Misc Tools

- `lodsb`

	It is short for

	```asm
	mov al, [si]
	inc si
	```

### BIOS Functions

Bios provides us with various functions one of which we learned today i.e write out on video memory

- Output

	```asm
	mov ah, 0x0E		;Means load BIOS functions
	int 0x10			;Means call print function out of many of its functions
	```

	here `int 0x10` prints the value of `al`

- Input
	```asm
	mov ah, 0x00
	int 0x16
	```

	here `int 0x16` reads the value in `al`

## Summary
- We learned various things that will help us in our progress.
- I will update the above documentation as we learn more.

# Day 3 – Printing Hello World

We will implement our knowledge of `Day 2` to achieve toadays goal that is to print something on our OS.

## Summary
- We were able to achieve our goal with everything we learned