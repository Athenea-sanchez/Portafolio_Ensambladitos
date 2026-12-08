section .data
    msg db "Error faltan arg.", 10, 0
    nl db 10, 0

section .text
    global _start
    extern print_str

_start:
    push ebp
    mov ebp, esp
    sub esp, 4
    mov eax, [ebp + 4]      ; argc
    cmp eax, 2
    jge mostrar_args
    push msg
    call print_str
    add esp, 4
    jmp salir

mostrar_args:
    mov dword [ebp - 4], 0  ; i = 0
.b_w:
    mov eax, [ebp + 4]      ; argc
    cmp [ebp - 4], eax
    jge .e_w
    mov ebx, [ebp - 4]
    mov ecx, [ebp + ebx * 4 + 8] ; argv[i]
    push ecx
    call print_str
    add esp, 4
    push nl
    call print_str
    add esp, 4
    inc dword [ebp - 4]
    jmp .b_w

salir:
.e_w:
    mov eax, 1
    xor ebx, ebx
    int 0x80
