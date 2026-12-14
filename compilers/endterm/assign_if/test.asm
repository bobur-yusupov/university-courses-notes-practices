global main
extern read_unsigned, write_unsigned
extern read_boolean, write_boolean
segment .bss
label0: resd 1
label1: resd 1

segment .text
main:
mov eax, 0
mov [label1], eax
mov eax, 10
push eax
mov eax, [label1]
pop ebx
cmp eax, ebx
setl al
cmp al, 1
jne near label3
mov eax, 10

label3:
mov eax, 0
push eax
mov eax, [label0]
pop ebx
cmp eax, ebx
setg al
cmp al, 1
jne near label5
mov eax, [label0]

label5:
xor eax, eax
mov eax, 10
push eax
mov eax, [label0]
pop ebx
cmp eax, ebx
sete al
push eax
call write_boolean
add esp,4
xor eax, eax
mov eax, 10
push eax
mov eax, [label1]
pop ebx
cmp eax, ebx
sete al
push eax
call write_boolean
add esp,4

ret
