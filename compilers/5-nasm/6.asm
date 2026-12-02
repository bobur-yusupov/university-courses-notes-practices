global main
extern read_unsigned
extern write_unsigned

section .text
main:
    call read_unsigned
    mov ebx, eax

    call read_unsigned
    cmp eax, ebx
    ja above
    mov eax, ebx
    jmp above

above:
    push eax
    call write_unsigned
    add esp, 4
    ret
