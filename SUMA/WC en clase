section .data
    msg_error_1 db "Error: faltan arg.", 10, 0
    msg_error_2 db "Error: No se pudo abrir", 10, 0

section .text
    global _start

_start:
    push ebp
    mov ebp, esp
    sub esp, 24             ; [ebp-4]=fd, [ebp-5]=c, [ebp-12]=lines, [ebp-16]=words, [ebp-20]=chars
    cmp dword [ebp + 4], 2
    jl .error_1

    ; sys_open
    mov eax, 5
    mov ebx, [ebp + 12]
    mov ecx, 0
    int 0x80
    mov [ebp - 4], eax
    test eax, eax
    js .error_apertura

    ; Contadores a 0
    mov dword [ebp - 12], 0
    mov dword [ebp - 16], 0
    mov dword [ebp - 20], 0
