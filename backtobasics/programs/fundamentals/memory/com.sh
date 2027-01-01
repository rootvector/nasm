nasm -f elf64 -g -F dwarf $1 -o obj/$2.o

ld obj/$2.o -o bin/$2
