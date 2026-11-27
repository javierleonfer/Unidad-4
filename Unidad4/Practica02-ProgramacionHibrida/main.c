// ============================================================
// Unidad 4 - Practica 02: Programacion hibrida (C + MASM)
// main.c -> llama al procedimiento Sumar escrito en Sumar.asm
// ============================================================
#include <stdio.h>

/* Llamado del procedimiento */
/* Sumar.asm */
int __stdcall Sumar(int primero, int segundo);

int main(void)
{
    int primero = 20;
    int segundo = 13;

    int resultado = Sumar(primero, segundo);
    printf("Resultado: %d\n", resultado);

    return 0;
}
