; ==============================================================================
; @brief  Verifica que se hayan pasado al menos 2 argumentos por línea de
;         comandos (argc >= 2) e imprime cada cadena de argv[] en pantalla.
;
; Registro de Activación (en _start tras push ebp / mov ebp, esp):
;   [ebp + 12] : argv[1] (Primer argumento del usuario) (DWord / char*)
;   [ebp + 8]  : argv[0] (Nombre del ejecutable) (DWord / char*)
;   [ebp + 4]  : argc (Cantidad de argumentos) (DWord / int)
;   [ebp + 0]  : ebp anterior
;   [ebp - 4]  : Índice contador del ciclo (i) (DWord / int)
;
; @return Imprime cada argumento seguido de salto de línea y termina con sys_exit.
; ==============================================================================
section .data
    nl db 10
    msg db "Error faltan arg.", 10

section .text
    global _start
    extern print_str

_start:
    push ebp
    mov ebp, esp
    sub esp, 4

    mov eax, [ebp+4]    ; eax = argc
    cmp eax, 2
    jge mostrar_args

    push msg
    call print_str
    add esp, 4
    mov eax, 1
    int 0x80

mostrar_args:
    mov dword [ebp-4], 0 ; i = 0
b_w:
    mov eax, [ebp+4]
    cmp [ebp-4], eax
    jge e_w
    mov ebx, [ebp-4]
    mov ecx, [ebp + ebx*4 + 8]
    push ecx
    call print_str
    add esp, 4
    push nl
    call print_str
    add esp, 4
    inc dword [ebp-4]
    jmp b_w

e_w:
    mov eax, 1
    xor ebx, ebx
    int 0x80
