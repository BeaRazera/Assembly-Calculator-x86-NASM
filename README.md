[ Português ](README.pt-BR.md) | **English**

# Assembly Calculator (x86 / NASM)

An interactive command-line calculator developed in x86 Assembly (NASM syntax, Linux `int 0x80`), built on top of a base calculator program and extended to loop for new operations, store the calculated result, and reuse it in subsequent calculations.

![Assembly](https://img.shields.io/badge/Assembly-NASM-blue?style=flat-square)
![Platform](https://img.shields.io/badge/Platform-Linux%20x86-lightgrey?style=flat-square)

## Features

- **Continuous Execution:** Returns to the main flow so the user can perform another operation without restarting the program.
- **Result Persistence:** Stores the computed result and its sign (`ultimo_resultado`, `ultimo_sinal`, `tem_resultado`) after each calculation.
- **Previous Result Reuse:** Lets the user reuse the previous result and sign as the first operand (or base) in a new operation.
- **Arithmetic & Exponentiation:** Supports addition (`1`), subtraction (`2`), multiplication (`3`), division (`4`), and exponentiation (`5`).
- **Sign & Output Handling:** Handles `+` and `-` signs (including even/odd exponent sign logic for negative bases) and prints formatted results without leading zeros.

## Concepts Applied

- Linux system calls (`sys_read` / `eax = 3`, `sys_write` / `eax = 4`, `sys_exit` / `eax = 1`) via `int 0x80`.
- ASCII-to-integer parsing and integer-to-ASCII conversion using division by `10`.
- Signed/unsigned arithmetic (`add`, `sub`, `imul`, `div`) and bit testing (`test eax, 1`).
- State tracking and memory organization across `.data` and `.bss`.
- Conditional jumps (`cmp`, `je`, `jne`, `jg`, `jl`, `jnz`) for loops, branches, and error handling.

## How to Run

### Online (No Installation Required)
1. Open the [JDoodle Online NASM Compiler](https://www.jdoodle.com/compile-assembler-nasm-online).
2. Paste the Assembly source code into the editor and run it directly in the browser.

### Locally on Linux
Requires **NASM** and a 32-bit x86 linker (`ld`):

1. Assemble the source file:
   ```bash
   nasm -f elf32 calculator.asm -o calculator.o
