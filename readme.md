# 💾 Disk Scheduling Algorithms Implementation in Assembly

An implementation of FCFS (First Come First Serve) and SSTF (Shortest Seek Time First) disk scheduling algorithms in x86 Assembly language.

## 🔍 Overview

This project implements two popular disk scheduling algorithms:
- First Come First Serve (FCFS)
- Shortest Seek Time First (SSTF)

The program calculates and displays the seek time and sequence for both algorithms based on user input.

## 🛠️ Prerequisites

- NASM (Netwide Assembler)
- GCC (GNU Compiler Collection)
- Linux environment (32-bit support)

## 🚀 How to Run

1. Compile the assembly code:
```bash
nasm -f elf32 disk_sched.asm -o disk_sched.o
```

2. Link the object file:
```bash
gcc -m32 disk_sched.o -o disk_sched -no-pie
```

3. Execute the program:
```bash
./disk_sched
```

## 📥 Input Format

The program accepts the following inputs:
- Number of disk requests (maximum 10)
- Initial head position
- Request positions

### Example Input:
```
Enter the number of requests (max 10): 5
Enter the starting position: 100
Enter request 1: 50
Enter request 2: 180
Enter request 3: 30
Enter request 4: 120
Enter request 5: 90
```

## 🔄 Features

- Supports up to 10 disk requests
- Calculates total seek time for both FCFS and SSTF
- Shows the sequence of disk head movement
- Handles both positive and negative movements

## 📝 Implementation Details

- Written in x86 Assembly
- Uses NASM syntax
- Implements disk scheduling logic using basic assembly instructions
- Utilizes C standard library for I/O operations

