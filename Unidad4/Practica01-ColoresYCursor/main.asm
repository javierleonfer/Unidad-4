; ============================================================
; Unidad 4 - Practica 01: Colores y movimiento del cursor
; Lenguaje ensamblador (MASM + Irvine32)
; ============================================================
INCLUDE Irvine32.inc

.data
aviso        BYTE "Presiona una tecla para avanzar.", 0
textoInicial BYTE "ABCD", 0
reemplazo    BYTE "XY", 0

.code
main PROC
    ; Manipulacion de color de consola y texto
    ; Texto amarillo (1110b) sobre fondo azul (0001b)
    ; Equivale a: yellow + (blue*16)
    mov eax, 1110b + (0001b*16)
    call SetTextColor
    call Clrscr                 ; limpia la pantalla con el nuevo color

    mov edx, OFFSET aviso
    call WriteString
    call ReadChar               ; espera una tecla

    ; Mover el cursor a columna 64, fila 2
    mov dl, 64                  ; DL = columna (X)
    mov dh, 2                   ; DH = fila (Y)
    call Gotoxy

    mov edx, OFFSET textoInicial
    call WriteString            ; imprime "ABCD"
    call ReadChar

    ; Mover el cursor a columna 65, fila 2 (sobre la "B")
    mov dl, 65
    mov dh, 2
    call Gotoxy

    ; Cambiar a texto negro sobre fondo blanco
    mov eax, black + (white*16)
    call SetTextColor
    call ReadChar

    mov edx, OFFSET reemplazo
    call WriteString            ; sobrescribe "BC" con "XY" -> "AXYD"
    call ReadChar

    exit
main ENDP

END main
