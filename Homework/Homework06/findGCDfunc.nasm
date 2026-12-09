default rel

global findGCD

section .text
findGCD:
    mov rax, rdi
    mov rcx, rsi

gcdloop:
    xor rdx, rdx
    div rcx
    mov rax, rcx
    mov rcx, rdx
    cmp rdx, 0
    jne gcdloop

done:
    ret
