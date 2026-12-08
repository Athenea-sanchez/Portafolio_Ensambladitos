; ==============================================================================
; @brief  Imprime la cadena "Hola mundo" seguida de un salto de línea en la
;         salida estándar y finaliza la ejecución del programa.
;
; Registro de Activación:
;   (Usa EAX = número de syscall, EBX =código de salida,
;    ECX = dirección de msg, EDX = longitud len)
;
; @param  Ninguno
; @return Termina el proceso mediante int 0x80.
; ==============================================================================
section .data
    msg db "Hola mundo", 10
    len equ $ - msg

section .text
    global _start

_start:
    mov eax, 4        ; syscall write
    mov ebx, 1        ; stdout (salida estándar)
    mov ecx, msg      ; dirección del mensaje
    mov edx, len      ; longitud de cadena
    int 0x80          ; interrupción del kernel

    mov eax, 0        ; syscall exit / return 0 
    mov ebx, 0
    int 0x80