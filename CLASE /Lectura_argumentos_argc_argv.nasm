; ==============================================================================
; @brief  Verifica que el programa reciba al menos 2 argumentos en línea de
;         comandos (argc >= 2) e imprime cada argumento en pantalla con salto.
;
; Registro de Activación (en _start tras push ebp):
;   [ebp + 12] : argv[1] (primer argumento de usuario)
;   [ebp + 8]  : argv[0] (nombre del ejecutable)
;   [ebp + 4]  : argc (cantidad de argumentos)
;   [ebp + 0]  : ebp anterior
;   [ebp - 4]  : Variable local contador de índice (i)
;
; @param  [ebp + 4]  : argc (entero)
; @param  [ebp + 8+] : Arreglo de punteros argv[]
; @return Imprime cada argumento en stdout y finaliza con sys_exit.
; ==============================================================================
global _start

section .data
    nl db 10              ; '\n'

section .text
_start:
    push ebp
    mov ebp, esp
    sub esp, 4

    mov eax, [ebp + 4]    ; eax = argc
    cmp eax, 2
    jge mostrar_args
    push msg
    call print_str
    add esp, 4

    mov eax, 1
    int 0x80

mostrar_args:
    mov dword [ebp - 4], 0

.b-w:
    cmp eax, [ebp - 4]
    jge .e-w
    mov ebx, [ebp - 4]
    lea ecx, [ebp + ebx * 4 + 4]
    push ecx
    call print_str
    add esp, 4
    push nl
    call print_str
    add esp, 4
    inc dword [ebp - 4]
    pop eax
    jmp .b-w

.e-w:
    mov eax, 1
    xor ebx, ebx
    int 0x80
