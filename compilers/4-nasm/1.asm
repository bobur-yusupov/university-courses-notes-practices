global main
extern write_unsigned

section .text
main:
    mov eax, 7                    ; move 5 to register eax. Always from right to left
    mov eax, 9

    push eax                      ; hand the value in eax to the function
    call write_unsigned           ; run the print function
    add esp, 4                    ; clean up after the call

    mov eax, 0                    ; put 0 into eax which means "finished with no errors"
    ret                           ; end the program
