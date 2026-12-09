default rel

global _main
extern _scanf
extern _printf

section .data
inputNumbers: db "%lu %lu", 0
outputAnswer: db "%lu", 10, 0

section .bss
num1: resq 1
num2: resq 1

section .text
main: 
    push rbp
    lea rdi, [inputNumbers]
    lea rsi, [num1]
    lea rdx, [num2]
    xor rax, rax
    call scanf
    mov rax, [num1]
    mov rcx, [num2]

gcdloop:
    xor rdx, rdx
    div rcx
    mov rax, rcx
    mov rcx, rdx
    cmp rdx, 0
    jne gcdloop

done:
    lea rdi, [outputAnswer]
    mov rsi, rax
    xor rax, rax
    call printf
    xor rax, rax
    pop rbp
    ret
