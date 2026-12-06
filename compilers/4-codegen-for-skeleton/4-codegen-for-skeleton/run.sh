#!/bin/bash
set -e
[ -f io.o ] || gcc -m32 -c io.c -o io.o
./while "$1" > out.asm
nasm -f elf32 out.asm -o out.o
gcc -m32 -no-pie -z noexecstack out.o io.o -o out
./out