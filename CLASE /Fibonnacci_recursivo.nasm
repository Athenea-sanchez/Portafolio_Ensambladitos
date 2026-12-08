fibonacci:
    push ebp
    mov ebp, esp
    mov eax, [ebp + 8]      ; num
    cmp eax, 0
    jne .if2
    mov eax, 0
    mov esp, ebp
    pop ebp
    ret

.if2:
    cmp eax, 1
    jne .rec
    mov eax, 1
    mov esp, ebp
    pop ebp
    ret

.rec:
    mov eax, [ebp + 8]
    dec eax                 ; num - 1
    push eax
    call fibonacci
    add esp, 4
    push eax                ; guarda fib(n - 1)

    mov eax, [ebp + 8]
    sub eax, 2              ; num - 2
    push eax
    call fibonacci
    add esp, 4              ; eax = fib(n - 2)

    pop ebx                 ; ebx = fib(n - 1)
    add eax, ebx            ; eax = fib(n - 1) + fib(n - 2)
    mov esp, ebp
    pop ebp
    ret
