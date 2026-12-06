global main
extern read_unsigned, write_unsigned
extern read_boolean, write_boolean
segment .bss
label2: resd 1
label3: resd 1
label0: resd 1
label1: resd 1

segment .text
main:
mov eax, 5
mov [label0], eax
inc dword [label0]
mov eax, [label0]
mov [label1], eax
mov eax, [label1]
push eax
call write_unsigned
add esp,4
mov eax, [label0]
push eax
call write_unsigned
add esp,4
mov eax, 10
mov [label2], eax
dec dword [label2]
mov eax, [label2]
mov [label3], eax
mov eax, [label2]
push eax
call write_unsigned
add esp,4
mov eax, [label3]
push eax
call write_unsigned
add esp,4

ret
