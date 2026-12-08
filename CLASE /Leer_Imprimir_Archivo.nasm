; ==============================================================================
; @brief  Abre el archivo indicado en argv[1] en modo solo lectura, lo lee byte
;         por byte con sys_read, imprime cada carácter en stdout y lo cierra.
;
; Registro de Activación (en _start tras push ebp / mov ebp, esp):
;   [ebp + 12] : argv[1] - Ruta/nombre del archivo (DWord / char*)
;   [ebp + 4]  : argc - Número de argumentos (DWord / int)
;   [ebp + 0]  : ebp anterior
;   [ebp - 4]  : Descriptor de archivo abierto (fd) (DWord / int)
;   [ebp - 5]  : Carácter leído actualmente (Byte / char)
;   [ebp - 6]  : Byte nulo '\0' para imprimir como cadena (Byte)
;
; @return Imprime el contenido del archivo en pantalla y termina con sys_exit.
; ==============================================================================

section .data
    msg_error_1 db "Error fatal: faltan argumentos", 10, 0
    msg_error_2 db "Error: No se pudo abrir el archivo ", 0

section .text
    global _start
    extern print_str

_start:
    push ebp
    mov ebp, esp
    sub esp, 6              ; [ebp-4]=fd, [ebp-5]=char, [ebp-6]=0
    mov byte [ebp - 6], 0
    cmp dword [ebp + 4], 2  ; argc < 2
    jl .error_1

    ; sys_open(argv[1], O_RDONLY)
    mov eax, 5
    mov ebx, [ebp + 12]     ; argv[1]
    mov ecx, 0              ; modo solo lectura
    int 0x80
    mov [ebp - 4], eax      ; guardar descriptor
    test eax, eax
    js .error_apertura

.ciclo_lectura:
    mov eax, 3              ; sys_read
    mov ebx, [ebp - 4]
    lea ecx, [ebp - 5]
    mov edx, 1
    int 0x80
    test eax, eax
    js .error_lectura
    jz .fin_ciclo_lectura
    lea ebx, [ebp - 5]
    push ebx
    call print_str
    add esp, 4
    jmp .ciclo_lectura

.error_lectura:
.fin_ciclo_lectura:
    mov eax, 6              ; sys_close
    mov ebx, [ebp - 4]
    int 0x80
    jmp .salir

.error_apertura:
    push msg_error_2
    call print_str
    add esp, 4
    push dword [ebp + 12]
    call print_str
    add esp, 4
    jmp .salir

.error_1:
    push msg_error_1
    call print_str
    add esp, 4

.salir:
    add esp, 6
    mov esp, ebp
    pop ebp
    mov eax, 1
    xor ebx, ebx
    int 0x80
