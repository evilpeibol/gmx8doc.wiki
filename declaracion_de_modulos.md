# Declaración de módulos

`import nombre de archivo`

La creación de módulos de funciones para el lenguaje es un tema muy avanzado, sólo apto para programadores con amplia experiencia en el lenguaje C y/o Ensamblador.

Los módulos deben distribuirse con dos archivos:

1. El propio módulo: con extensión [dll](dll) en Windows o [so](so) en Linux.

2. Archivo de texto [txt](txt) con el mismo nombre, y en su interior la explicación del propósito y funcionamiento del módulo. Deben venir explicadas todas las funciones proporcionadas: como el proceso de instalación y utilización del módulo.

Desde el lenguaje se deben importar las librerías o módulos poniendo la palabra reservada [import](import) tras la cabecera del programa, seguida de la ruta de acceso al archivo ([dll](dll) en Windows, [so](so) en Linux).

**Ejemplo:**
```javascript
program mi_juego;
  import "c:\tmp\3dtrans.dll";
  const
    //...
  global
    //...
  local
    //...
  private
    //...
  begin
    //...
  end
```

Desde el momento en que los módulos de funciones pueden ser desarrollados de forma libre, no se garantiza el correcto funcionamiento de Gemix Studio cuando se utilicen módulos externos. Puede ser habitual el funcionamiento incorrecto del trazador de programas cuando en un juego se cargue una librería externa que modifique partes vitales de la librería de funciones o del gestor de procesos de Gemix Studio.

**Nota:** Los módulos preparados para otras versiones del lenguaje no funcionarán correctamente en versiones posteriores, debiéndose recompilar previamente estos módulos con los nuevos archivos de declaraciones. Es decir, que el código fuente de los módulos sigue siendo válido, pero antes debe compilarse nuevamente con los nuevos archivos de cabecera (ya que estos contienen las declaraciones de los nuevos datos y estructuras existentes en el lenguaje).

---

[Sintaxis](sintaxis)