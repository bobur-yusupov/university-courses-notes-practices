global main
extern write_unsigned

section .text
main:
    mov eax, 7
    mov ebx, 9

    add eax, ebx              ; eax <- eax + ebx
    add eax, 10               ; eax <- eax + 10

    push eax
    call write_unsigned
    add esp, 4

    mov eax, 0
    ret
