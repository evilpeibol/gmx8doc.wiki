# PUNTO DE CONTROL

Los puntos de control solo se pueden aplicar a imágenes con el formato [MAP](map) se definen dentro del editor gráfico [MAP EDITOR](map_editor).

Los puntos de control son simplemente puntos que pueden localizarse dentro de un gráfico, para diferentes funciones.

Se permiten situar hasta 1000 puntos diferentes dentro de un gráfico, cada uno será identificado por su número (del 0 al 999).

El único punto de control que utiliza el sistema es el punto de control número 0 (el primero); éste es el punto que define cuál es el centro virtual del gráfico y que tiene múltiples aplicaciones dentro del lenguaje.

Cuando no se defina el punto de control número 0, el sistema actuará como si el centro virtual del gráfico fuera el centro real del mismo (un punto situado en la mitad del ancho y la mitad del alto del gráfico).

**Nota:** Una vez definidos los puntos de control, para que éstos tengan efecto dentro de un programa, debe grabarse un archivo [MAP](map) o incluir el gráfico en un fichero [FPG](fpg), que también soporta puntos de control. 