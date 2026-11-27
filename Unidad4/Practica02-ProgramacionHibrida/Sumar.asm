; ============================================================
; Unidad 4 - Practica 02: Programacion hibrida (C + MASM)
; Sumar.asm -> procedimiento que se llama desde main.c
; ============================================================
INCLUDE Irvine32.inc        ; ya define .model flat, stdcall

OPTION casemap:none         ; distingue mayusculas/minusculas
                            ; (C las distingue: "Sumar" debe coincidir)
.data

.code
; Sumar(primero, segundo) -> resultado en EAX
Sumar PROC PUBLIC primero:SDWORD, segundo:SDWORD
    mov eax, primero        ; EAX = primero
    add eax, segundo        ; EAX = primero + segundo
    ret                     ; STDCALL: MASM lo convierte en "ret 8"
Sumar ENDP

END
