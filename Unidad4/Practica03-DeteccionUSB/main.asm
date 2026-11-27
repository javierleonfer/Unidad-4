; clase de DR.Medina 8-9hrs 
; LEON FERNANDEZ ALEXIS JAVIER ; Unidad 4 - Practica 03: Deteccion de USB
; Muestra las unidades logicas disponibles (A:\ ... Z:\)
; usando la API de Windows GetLogicalDrives.

; ....TRANSCRIPCION TAL CUAL DE CLASE
INCLUDE Irvine32.inc
GetLogicalDrives PROTO STDCALL      ; funcion de kernel32 (Windows)

.data
titulo   BYTE "UNIDADES DISPONIBLES", 0
aviso    BYTE "CONECTE O RETIRE LA USB Y PRESIONE UNA TECLA PARA ACTUALIZAR", 13, 10, 0
salida   BYTE "PRESIONE ESC PARA TERMINAR", 0
msjError BYTE "ERROR: NO SE PUDIERON LEER LAS UNIDADES", 0
unidad   BYTE "A:\", 0              ; se cambia la letra en cada vuelta
mascara  DWORD ?                    ; bits de unidades (bit 0 = A, bit 1 = B, ...)

.code
main PROC
Inicio:
    call Clrscr
    mov  edx, OFFSET titulo
    call WriteString
    call Crlf

    ; EAX = mascara de bits con las unidades presentes
    ; (si regresa 0, hubo error)
    INVOKE GetLogicalDrives
    cmp  eax, 0
    je   ErrorLectura

    mov  mascara, eax
    mov  unidad, 'A'                ; empezamos por la unidad A

Revisar:
    test mascara, 1                 ; ¿el bit 0 esta encendido?
    jz   Siguiente                  ; no -> esa unidad no existe, saltarla

    mov  edx, OFFSET unidad         ; si -> imprimir "X:\"
    call WriteString
    call Crlf

Siguiente:
    shr  mascara, 1                 ; pasar el siguiente bit a la posicion 0
    inc  unidad                     ; siguiente letra
    cmp  unidad, 'Z'
    jbe  Revisar                    ; repetir hasta la Z

;....AGREGADOS X ESTUDIANTE
Actualizar:
    call Crlf
    mov  edx, OFFSET aviso
    call WriteString
    mov  edx, OFFSET salida
    call WriteString
    call ReadChar                   ; AL = tecla presionada
    cmp  al, 27                     ; 27 = ESC
    jne  Inicio                     ; otra tecla -> volver a leer unidades
    jmp  Fin

ErrorLectura:
    mov  edx, OFFSET msjError
    call WriteString
    call Crlf
    call ReadChar

Fin:
    exit
main ENDP

END main
