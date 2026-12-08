section .data
    msg_error_1  db "Error: Faltan args", 0
    msg_error_2  db "Error: No se pudo abrir", 0

section .text
    global _start

_start:
    ;--- Prólogo ---
    push ebp
    mov ebp, esp
    sub esp, 17

    ;--- Registro activación ---
    ; ebp-4  // File [4 bytes]
    ; ebp-5  // c [1 byte]
    ; ebp-9  // lneas [4 bytes]
    ; ebp-13 // words [4 bytes]
    ; ebp-17 // chars [4 bytes]

    ;--- Val_argc < 2 ---
    cmp dword [ebp+8], 2
    jl  error_1

    ;--- sys_open ---
    mov eax, 5
    mov ebx, [ebp+12]   ; argv[1]
    mov ecx, 0
    int 0x80
    mov [ebp-4], eax
    test eax, eax
    js  error_apertura

    ;--- Contadores = 0 ---
    mov dword [ebp-9], 0
    mov dword [ebp-13], 0
    mov dword [ebp-17], 0

.ciclo_lectura:
    ;--- sys_read ---
    mov eax, 3
    mov ebx, [ebp-4]    ; // leemos Ale
    lea ecx, [ebp-5]    ; // Div c
    mov edx, 1          ; // 1 byte
    int 0x80

    cmp eax, 0
    je  fin_lec

    ;--- Cargar AL el c ---
    mov al, byte [ebp-5]

    ;--- switch al fallo ---
    ;--- caso '\n': ---
    cmp al, 10
    jne si_espacio
    inc dword [ebp-9]
    inc dword [ebp-13]
    inc dword [ebp-17]
    jmp .ciclo_lectura

si_espacio:
    ;--- caso ' ': ---
    cmp al, ' '
    jne si_tab
    inc dword [ebp-13]
    inc dword [ebp-17]
    jmp .ciclo_lectura

si_tab:
    ;--- es el mismo a si_espacio ---
    cmp al, 9
    jne default
    inc dword [ebp-13]
    inc dword [ebp-17]
    jmp .ciclo_lectura

default:
    inc dword [ebp-17]
    jmp .ciclo_lectura

fin_lec:
    ;--- sys_close ---
    mov eax, 6
    mov ebx, [ebp-4]
    int 0x80

    ;--- sys_exit ---
    mov eax, 1
    mov ebx, 0
    int 0x80

error_apertura:
    push msg_error_2
    call print_str
    add esp, 4
    mov eax, -1
    mov esp, ebp
    pop ebp
    ret                 ; -> ret -1 por error

error_1:
    push msg_error_1
    call print_str
    add esp, 4
    mov eax, -1
    mov esp, ebp
    pop ebp
    ret
