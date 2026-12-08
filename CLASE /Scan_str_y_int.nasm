; ==============================================================================
; @brief  scan_str: Lee hasta 'len' bytes desde stdin y los guarda en &str.
;         scan_int: Lee una cadena en un buffer local y la convierte a entero.
;
; Registro de Activación (scan_str):
;   [ebp + 12] : Longitud máxima a leer (len) (DWord / int)
;   [ebp + 8]  : Dirección del buffer destino (&str) (DWord / char*)
;   [ebp + 4]  : Dirección de retorno
;   [ebp + 0]  : ebp anterior
;
; Registro de Activación (scan_int):
;   [ebp + 8]  : Dirección de la variable entera destino (&num) (DWord / int*)
;   [ebp + 4]  : Dirección de retorno
;   [ebp + 0]  : ebp anterior
;   [ebp - 12] : Buffer temporal char[12] para lectura
;
; @return scan_str retorna bytes leídos en EAX; scan_int guarda el entero en *num.
; ==============================================================================
scan_str:
    push ebp
    mov ebp, esp
    mov eax, 3          ; sys_read
    mov ebx, 0          ; stdin
    mov ecx, [ebp+8]    ; &str
    mov edx, [ebp+12]   ; len
    int 0x80
    mov esp, ebp
    pop ebp
    ret

scan_int:
    push ebp
    mov ebp, esp
    sub esp, 12
    push dword 12
    lea eax, [ebp-12]
    push eax
    call scan_str
    add esp, 8
    lea eax, [ebp-12]
    push eax
    push dword [ebp+8]
    call str_to_int
    mov esp, ebp
    pop ebp
    ret
