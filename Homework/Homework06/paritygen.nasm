global paritygen
extern printf

section .data
    format db "%d", 10, 0

section .text
paritygen:
    mov eax, ecx        ; Input byte
    mov edx, 0          ; Count of ones
    mov r8d, 8          ; Number of bits in a byte

count_bits:
    mov r9d, eax
    and r9d, 1          ; Get the rightmost bit
    add edx, r9d        ; Add the bit to the count
    shr eax, 1          ; Shift right
    dec r8d             ; Decrease remaining bits
    cmp r8d, 0
    jne count_bits

    and edx, 1          ; Check if count is odd
    cmp edx, 0
    je even_count

    mov edx, 0
    jmp print_result

even_count:
    mov edx, 1

print_result:
    sub rsp, 40
    lea rcx, [rel format]
    call printf
    add rsp, 40
    ret