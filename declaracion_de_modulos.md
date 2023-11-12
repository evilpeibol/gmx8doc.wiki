# Declaración de módulos

`IMPORT nombre de archivo`

La creación de módulos de funciones para el lenguaje es un tema muy avanzado, sólo apto para programadores con amplia experiencia en el lenguaje C y/o Ensamblador.

Los módulos deben distribuirse con dos archivos: uno, con extensión (DLL en Windows, .SO en Linux) con la librería en sí y, otro, con el mismo nombre pero con extensión TXT que debe ser un archivo de texto, con la explicación del propósito y funcionamiento de la librería; en el mismo deben venir explicadas todas las funciones proporcionadas y el proceso de instalación y utilización de la librería.

Desde el lenguaje se deben importar las librerías o módulos poniendo la palabra reservada IMPORT (tras la cabecera del programa) seguida de la ruta de acceso al archivo (DLL en Windows, .SO en Linux).

**Ejemplo:**
```javascript
PROGRAM mi_juego;

  IMPORT "c:\tmp\3dtrans.dll";

  CONST
    //...
  GLOBAL
    //...
  LOCAL
    //...
  PRIVATE
    //...

  BEGIN
    //...
  END
```

Desde el momento en que las librerías de funciones pueden ser desarrolladas de forma libre, no se garantiza el correcto funcionamiento de Gemix Studio cuando se utilicen librerías externas. Puede ser habitual el funcionamiento incorrecto del trazador de programas cuando en un juego se cargue una librería externa que modifique partes vitales de la librería de funciones o del gestor de procesos de Gemix Studio.

Nota: Las librerías preparadas para otras versiones del lenguaje no funcionarán correctamente en versiones posteriores, debiéndose recompilar previamente estas librerías con los nuevos archivos de declaraciones. Es decir, que el código fuente de las librerías sigue siendo válido, pero antes debe compilarse nuevamente con los nuevos archivos de cabecera (ya que estos contienen las declaraciones de los nuevos datos y estructuras existentes en el lenguaje).

---

[Sintaxis](sintaxis)