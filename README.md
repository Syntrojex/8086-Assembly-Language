<div align="center">

# ⚙️ 8086 Assembly Language

**Intel 8086 Assembly Programming | FAST NUCES BS-SE**

![Assembly](https://img.shields.io/badge/Language-8086_Assembly-6E4C13?style=for-the-badge)
![NASM](https://img.shields.io/badge/Assembler-NASM-00599C?style=for-the-badge)
![Topics](https://img.shields.io/badge/Topics-9-16a34a?style=for-the-badge)
![Programs](https://img.shields.io/badge/Programs-40%2B-blue?style=for-the-badge)

</div>

---

## 📖 About

This repository contains a collection of Intel 8086 Assembly Language programs developed during my **Computer Organization and Assembly Language (COAL)** course at FAST NUCES, along with additional personal practice.

The goal is to build a strong understanding of low-level programming by exploring how the processor handles instructions, registers, memory, arithmetic, and data. It includes practical implementations of fundamental Assembly concepts, problem-solving exercises, and experiments with different 8086 instructions.

Programs are organized into topic-based folders, making it easier to explore individual concepts, follow learning progress, and revisit implementations for revision.

---

## 🗂️ Topics Covered

| # | Folder | Topics & Concepts |
|---|---|---|
| 01 | [Basic Operations](./1_Basic-Operations/) | Arithmetic instructions, register operations, swapping numbers, memory access, little-endian storage, instruction validation |
| 02 | [Mathematical Operations](./2_Mathematical-Operations/) | Factorial, power calculation, Fibonacci sequence, division, squares, temperature measurement |
| 03 | [Arrays & Memory](./3_Arrays-and-Memory/) | Array traversal, indexed addressing, frequency counting, maximum and minimum, array reversal, statistics |
| 04 | [Searching & Sorting](./4_Searching-and-Sorting/) | Binary search and selection sort |
| 05 | [Stack Operations](./5_Stack-Operations/) | Stack instructions, pushing and popping values, arithmetic using the stack |
| 06 | [String Operations](./6_String-Operations/) | String manipulation, character arrays, comparison, substring operations, string reversal |
| 07 | [Bit Operations](./7_Bit-Operations/) | Bit masking, bit flipping, and Hamming weight (set-bit counting) |
| 08 | [Set Operations](./8_Set-Operations/) | Set intersection and set difference |
| 09 | [Video Memory](./9_Video-Memory/) | Direct video memory access, character printing, colors, screen clearing, rectangles, and animation |

---

## 🛠️ Tools & Environment

The programs in this repository use the following tools and environment:

- **NASM** — Assembling 8086 Assembly source files.
- **DOSBox** — Providing a DOS environment to execute `.COM` programs.
- **AFD** — Debugging programs and observing registers, memory, and instruction execution.

---

## ▶️ Assemble & Run

Use NASM to generate the executable `.COM` file and its listing file:

```bash
nasm "program.asm" -o "program.com" -l "program.lst"
```

Run the generated `.COM` file through DOSBox. AFD can be used to step through instructions and inspect register and memory values during execution.

---

## 🎯 Learning Goals

- Understand the 8086 architecture and instruction set.
- Practice working with general-purpose registers and memory.
- Develop logic using arithmetic, bitwise, and control instructions.
- Learn different memory addressing techniques.
- Work with arrays, strings, and stack operations.
- Explore low-level screen output through video memory.
- Strengthen problem-solving skills through practical Assembly programs.

---

<div align="center">

**Exploring low-level programming, one instruction at a time.**

### Crafted with ❤️ by [Syntrojex](https://github.com/Syntrojex) (Muhammad Mustafa)

</div>
