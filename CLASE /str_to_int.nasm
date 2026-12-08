; ==============================================================================
; @brief  Lee una cadena numérica desde la entrada estándar (stdin), valida si
;         tiene signo negativo '-' y convierte los caracteres ASCII a un valor
;         entero almacenado en memoria.
;
; Registro de Activación:
;   [ebp + 8]  : (Referencia en apunte) len
;   [ebp + 12] : (Referencia en apunte) num
;   (Usa variables globales en .data y .bss: num, signo, msg, numstr)
;
; @return Almacena el número convertido en la variable 'num' y finaliza.
; ==============================================================================
section .data
    num dd 0
    signo db 1
    msg db "Ingrese número", 10
    len equ $-msg

section .bss
    numstr resb 12      ; bloques de 1 byte

section .text
    global _start

_start:
    ; sys_write (imprimir mensaje)
    mov eax, 4
    mov ebx, 1          ; stdout
    mov ecx, msg        ; dirección del mensaje
    mov edx, len        ; longitud
    int 0x80

    ; sys_read (leer entrada)
    mov eax, 3
    mov ebx, 0          ; stdin
    mov ecx, numstr     ; dirección donde guardar lo leído
    mov edx, 12         ; límite de caracteres
    int 0x80

    ; Validación del signo negativo
    cmp byte [numstr], '-'
    jge sin_signo
    neg byte [signo]

sin_signo:
    mov dword [num], 0
    mov ebx, numstr     ; dirección base de la cadena
    ; ciclo recorriendo con índice esi:
    cmp byte [ebx + esi], 10 ; '\n'
    je fin
    mov al, [ebx + esi]
    sub al, '0'         ; convierte carácter ASCII a su valor numérico
    ; ... (continuación del ciclo)
