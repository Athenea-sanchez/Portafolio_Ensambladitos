; ==============================================================================
; @brief  Clon del comando 'wc' de Linux: abre el archivo recibido en argv[1],
;         cuenta sus líneas, palabras y caracteres totales, e imprime los tres
;         contadores en pantalla.
;
; Registro de Activación (en _start tras push ebp / mov ebp, esp):
;   [ebp + 12] : argv[1] - Nombre del archivo de entrada (DWord / char*)
;   [ebp + 4]  : argc - Número de argumentos (DWord / int)
;   [ebp + 0]  : ebp anterior
;   [ebp - 4]  : Descriptor de archivo abierto (fd) (DWord / int)
;   [ebp - 5]  : Carácter actual leído desde el archivo (c) (Byte / char)
;   [ebp - 12] : Contador de líneas (lines) (DWord / int)
;   [ebp - 16] : Contador de palabras (words) (DWord / int)
;   [ebp - 20] : Contador de caracteres (chars) (DWord / int)
;
; @return Imprime "lines words chars" en stdout y finaliza mediante sys_exit.
; ==============================================================================
section .data
    msg_error_1 db "Error: faltan argumentos", 10
    len_err_1 equ $-msg_error_1

    msg_error_2 db "Error: No se pudo abrir el archivo", 10
    len_err_2 equ $-msg_error_2

    sep db " "
    nl db 10

section .bss
    buf_num resb 16

section .text
    global _start

_start:
    push ebp
    mov ebp, esp
    sub esp, 24

    cmp dword [ebp+4], 2
    jl error_1

    ; sys_open(argv[1], O_RDONLY = 0)
    mov eax, 5
    mov ebx, [ebp+12]
    mov ecx, 0
    int 0x80
    mov [ebp-4], eax
    test eax, eax
    js error_apertura

    ; Inicializar contadores a 0
    mov dword [ebp-12], 0 ; lines
    mov dword [ebp-16], 0 ; words
    mov dword [ebp-20], 0 ; chars
    xor esi, esi        ; bandera en_palabra (0 = fuera, 1 = dentro)

ciclo_lectura:
    mov eax, 3          ; sys_read
    mov ebx, [ebp-4]
    lea ecx, [ebp-5]
    mov edx, 1
    int 0x80

    cmp eax, 0
    jle fin_lectura

    inc dword [ebp-20]  ; chars++
    mov al, [ebp-5]

    cmp al, 10          ; '\n'
    je es_salto_linea
    cmp al, 32          ; ' '
    je es_separador
    cmp al, 9           ; '\t'
    je es_separador

    cmp esi, 1
    je ciclo_lectura
    mov esi, 1
    inc dword [ebp-16]  ; words++
    jmp ciclo_lectura

es_salto_linea:
    inc dword [ebp-12]  ; lines++
    xor esi, esi
    jmp ciclo_lectura

es_separador:
    xor esi, esi
    jmp ciclo_lectura

fin_lectura:
    mov eax, 6          ; sys_close
    mov ebx, [ebp-4]
    int 0x80

    push dword [ebp-12]
    call imprimir_uint
    add esp, 4
    call imprimir_espacio

    push dword [ebp-16]
    call imprimir_uint
    add esp, 4
    call imprimir_espacio

    push dword [ebp-20]
    call imprimir_uint
    add esp, 4
    call imprimir_salto

    mov esp, ebp
    pop ebp
    mov eax, 1
    xor ebx, ebx
    int 0x80

error_1:
    mov eax, 4
    mov ebx, 1
    mov ecx, msg_error_1
    mov edx, len_err_1
    int 0x80
    mov eax, 1
    mov ebx, 1
    int 0x80

error_apertura:
    mov eax, 4
    mov ebx, 1
    mov ecx, msg_error_2
    mov edx, len_err_2
    int 0x80
    mov eax, 1
    mov ebx, 1
    int 0x80

imprimir_uint:
    push ebp
    mov ebp, esp
    push ebx
    push ecx
    push edx
    push esi

    mov eax, [ebp+8]
    lea esi, [buf_num + 15]
    mov byte [esi], 0
    mov ecx, 0

    cmp eax, 0
    jne convertir_loop
    dec esi
    mov byte [esi], '0'
    inc ecx
    jmp escribir_num

convertir_loop:
    cmp eax, 0
    je escribir_num
    xor edx, edx
    mov ebx, 10
    div ebx
    add dl, '0'
    dec esi
    mov [esi], dl
    inc ecx
    jmp convertir_loop

escribir_num:
    mov eax, 4
    mov ebx, 1
    mov edx, ecx
    mov ecx, esi
    int 0x80

    pop esi
    pop edx
    pop ecx
    pop ebx
    mov esp, ebp
    pop ebp
    ret

imprimir_espacio:
    mov eax, 4
    mov ebx, 1
    mov ecx, sep
    mov edx, 1
    int 0x80
    ret

imprimir_salto:
    mov eax, 4
    mov ebx, 1
    mov ecx, nl
    mov edx, 1
    int 0x80
    ret
