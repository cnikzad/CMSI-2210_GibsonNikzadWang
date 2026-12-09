; makeNBON.nasm

        extern  makeNBO                 ; uint32_t makeNBO(uint32_t value)
        extern  isLittleEndian          ; int isLittleEndian(void)
        extern  printf

        section .data

tests:      dd      0x01020304, 0x12345678, 0xDEADBEEF
            dd      0x000000FF, 0xCAFEBABE, 0xFFFFFFFF
NUM_TESTS   equ     ($ - tests) / 4

hdrFmt:     db      "Host byte order: %s", 10, 10, 0
littleStr:  db      "LITTLE-ENDIAN (makeNBO will swap bytes)", 0
bigStr:     db      "BIG-ENDIAN (makeNBO leaves bytes alone)", 0
testFmt:    db      "Test %d: host value 0x%08X  ->  makeNBO() result 0x%08X", 10, 0
doneFmt:    db      10, "Called makeNBO() %d times.", 10, 0

        section .text
        global  main

main:
        push    rbx                  
        push    r12                   
        push    r13                     

        ; ---- report host byte order using the C function ----
        call    isLittleEndian       
        lea     rsi, [rel bigStr]
        lea     rdx, [rel littleStr]
        test    eax, eax
        cmovnz  rsi, rdx               
        lea     rdi, [rel hdrFmt]
        xor     eax, eax                
        call    printf

        ; ---- loop: call makeNBO() on each test value ----
        xor     ebx, ebx                
.loop:
        cmp     ebx, NUM_TESTS
        jge     .done

        lea     rax, [rel tests]
        mov     r12d, [rax + rbx*4]     

        mov     edi, r12d             
        call    makeNBO                 
        mov     r13d, eax

        ; printf(testFmt, i + 1, value, result)
        lea     rdi, [rel testFmt]
        lea     esi, [rbx + 1]
        mov     edx, r12d
        mov     ecx, r13d
        xor     eax, eax
        call    printf

        inc     ebx
        jmp     .loop

.done:
        lea     rdi, [rel doneFmt]
        mov     esi, NUM_TESTS
        xor     eax, eax
        call    printf

        xor     eax, eax                ; return 0
        pop     r13
        pop     r12
        pop     rbx
        ret

        section .note.GNU-stack noalloc noexec nowrite progbits