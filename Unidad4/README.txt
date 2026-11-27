UNIDAD 4 - PROGRAMACIÓN DE DISPOSITIVOS
Lenguajes de Interfaz - Dr. José Luis Medina Jiménez
Alumno: León Fernández Alexis Javier

Todas las prácticas están hechas en MASM (ensamblador x86 de 32 bits) con la
biblioteca Irvine32, en Visual Studio.


====================================================================
CÓMO COMPILAR
====================================================================

1. Crear un proyecto vacío en Visual Studio (o usar el proyecto de Irvine32
   que se usa en clase).
2. Clic derecho en el proyecto > Dependencias de compilación >
   Personalizaciones de compilación > marcar "masm".
3. Tener configurada la biblioteca Irvine32 (Irvine32.inc e Irvine32.lib).
4. Poner la plataforma en x86 (no x64).
5. Agregar los archivos de la práctica en "Archivos de código fuente".
   - Práctica 01 y 03: solo el archivo main.asm.
   - Práctica 02: main.c y Sumar.asm juntos en el mismo proyecto.
6. Compilar y ejecutar con Ctrl + F5.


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

Sintaxis usada:
  INCLUDE Irvine32.inc   Agrega la biblioteca Irvine32 al programa.
  .data                  Inicio de la sección de variables.
  .code                  Inicio de la sección de instrucciones.
  BYTE                   Variable de 1 byte. Se usa para guardar textos.
  "texto", 0             Cadena de texto; el 0 marca dónde termina.
  main PROC / main ENDP  Inicio y fin del procedimiento principal.
  END main               Fin del archivo; indica que el programa empieza en main.
  mov destino, origen    Copia un valor (mover).
  call nombre            Llama a un procedimiento.
  OFFSET variable        Dirección de memoria de una variable.
  exit                   Termina el programa.
  eax, edx               Registros de 32 bits.
  dl, dh                 Partes de 8 bits del registro EDX.
  1110b                  Número escrito en binario (la b del final).

Procedimientos de Irvine32:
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

Si sale un error de "unresolved external symbol _Sumar@8", revisar que
Sumar.asm esté en el proyecto y que en main.c diga __stdcall.

Sintaxis de ensamblador (Sumar.asm):
  OPTION casemap:none    Distingue mayúsculas de minúsculas, para que el
                         nombre "Sumar" sea igual al que usa C.
  PROC PUBLIC            Procedimiento que pueden usar otros archivos.
  primero:SDWORD         Parámetro entero de 32 bits con signo (igual que int).
  add destino, origen    Suma: destino = destino + origen.
  ret                    Regresa al lugar desde donde se llamó.
  END                    Fin del archivo (sin main, porque main está en C).

Sintaxis de C (main.c):
  #include <stdio.h>     Agrega la biblioteca para usar printf.
  int                    Número entero.
  __stdcall              Forma de pasar los datos: los parámetros van por la
                         pila y el resultado regresa en EAX.
  printf("%d", x)        Imprime en pantalla; %d se cambia por el número.
  return 0               Termina el programa sin errores.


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
