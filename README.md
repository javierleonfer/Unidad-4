UNIDAD 4 - PROGRAMACIÓN DE DISPOSITIVOS
8-9HRS Lenguajes de Interfaz - Dr. José Luis Medina Jiménez
Alumno: León Fernández Alexis Javier 23171137

====================================================================
PRÁCTICA 01 - COLORES Y MOVIMIENTO DEL CURSOR
Archivo: main.asm
====================================================================

¿Qué hace?
Pone la consola con letra amarilla y fondo azul. Escribe "ABCD" en una
posición de la pantalla, luego mueve el cursor encima de la "B", cambia el
color a negro sobre blanco y escribe "XY". En pantalla queda "AXYD".
Entre cada paso espera a que se presione una tecla.

Al compilar y ejecutar debe mostrar:
  1. Pantalla con fondo azul y letra amarilla con el texto:
       Presiona una tecla para avanzar.
  2. Al presionar una tecla aparece "ABCD" más a la derecha (columna 64,
     fila 2).
  3. Después de dos teclas más, "XY" se escribe encima de "BC" en negro
     sobre blanco. Queda:
       AXYD
  4. Con otra tecla termina.


Procedimientos :
  SetTextColor   Cambia el color. EAX = color de letra + (color de fondo * 16).
  Clrscr         Limpia la pantalla.
  WriteString    Escribe el texto cuya dirección está en EDX.
  ReadChar       Espera a que se presione una tecla.
  Gotoxy         Mueve el cursor. DL = columna, DH = fila.
  Crlf           Salto de línea.

Colores: yellow = amarillo, blue = azul, black = negro, white = blanco.


====================================================================
PRÁCTICA 02 - PROGRAMACIÓN HÍBRIDA (C + ENSAMBLADOR)
Archivos: main.c y Sumar.asm
====================================================================

¿Qué hace?
El programa en C tiene dos números (20 y 13) y llama a un procedimiento
escrito en ensamblador para sumarlos. Ensamblador regresa el resultado y C
lo imprime: "Resultado: 33".

Al compilar y ejecutar debe mostrar:
  Resultado: 33

Si sale un error de "unresolved external symbol _Sumar@8", VA revisar que Sumar.asm esté en el proyecto y que en main.c diga __stdcall.




====================================================================
PRÁCTICA 03 - DETECCIÓN DE USB
Archivo: main.asm
====================================================================

¿Qué hace?
Muestra la lista de unidades que hay en la computadora (C:\, D:\, etc.).
Si se conecta o se quita una USB y se presiona una tecla, la lista se
actualiza. Con ESC se termina el programa.

Windows regresa las unidades como una "máscara" de bits: el bit 0 es la
unidad A, el bit 1 es la B, el bit 2 es la C, y así hasta la Z. Si el bit
vale 1, esa unidad existe.

Al compilar y ejecutar debe mostrar (las letras dependen de cada computadora):
  UNIDADES DISPONIBLES
  C:\
  D:\

  CONECTE O RETIRE LA USB Y PRESIONE UNA TECLA PARA ACTUALIZAR
  PRESIONE ESC PARA TERMINAR

Si se conecta una USB y se presiona una tecla, aparece una letra nueva
(por ejemplo E:\). Si se quita, desaparece.

Sintaxis usada:
  PROTO STDCALL          Declara una función de Windows para poder usarla.
  INVOKE función         Llama a una función (forma corta de call).
  GetLogicalDrives       Función de Windows que regresa en EAX la máscara
                         de unidades.
  DWORD                  Variable de 4 bytes (32 bits).
  ?                      Variable sin valor inicial.
  13, 10                 Salto de línea dentro de un texto.
  'A'                    Un solo carácter.
  Etiqueta:              Nombre de un punto del código al que se puede saltar.
  cmp a, b               Compara dos valores.
  test a, 1              Revisa si el bit 0 está encendido.
  shr variable, 1        Recorre los bits una posición a la derecha.
  inc variable           Suma 1.
  jmp etiqueta           Salta siempre.
  je  etiqueta           Salta si son iguales.
  jne etiqueta           Salta si no son iguales.
  jz  etiqueta           Salta si el resultado fue cero.
  jbe etiqueta           Salta si es menor o igual.
