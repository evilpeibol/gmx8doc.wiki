# Declaración de una variable

[tipo](tipos_de_datos) [nombre](nombre)

(o bien, si se quiere inicializar)

[tipo](tipos_de_datos) [nombre](nombre) [=](asignacion) [constante](constant)

Se pueden declarar variables numéricas de varios tipos, en cualquiera de las secciones de declaración [global](global), [local](local) o [private](private).

Para declarar una variable debe indicarse el tipo ([int](int), [word](word) o [byte](byte)) seguido del nombre para la variable y, en caso de quererse inicializar, un símbolo de asignación ([=](asignacion)) precediendo al valor de la variable.

Tipos de variables:

[int](int) - Variables numéricas enteras entre -2147483648 y +2147483647 ([min_int](min_int) ... [max_int](max_int)). 

La palabra reservada [int](int) puede omitirse, ya que todos los datos serán de este tipo por defecto (enteros de 32 bit con signo).

[word](word) - Variables numéricas enteras entre 0 y 65535 (enteros de 16 bit sin signo).

[byte](byte) - Variables numéricas enteras entre 0 y 255 (enteros de 8 bit sin signo).

[pointer](pointer) - Punteros a diferentes tipos de datos.

**Nota:** Las cadenas de texto (datos de tipo [string](string) se consideran tablas de datos (de caracteres), en lugar de simples variables (ver la [declaración de una tabla]).

**Ejemplos de declaración de variables:**

`mi_dato=-1;` - Variable tipo [int](int), inicializada a -1.

`int a=0,b;` - Dos variables tipo [int](int), inicializadas a 0.

`word conta=10;` - Variable tipo [wors](word), inicializada a 10.

`byte b1,b2=32;` - Variables tipo [byte](byte), b1 a 0 y b2 a 32.

**Consideraciones finales:**

1. Si no se indica el tipo de la variable, esta será [int](int).
2. Si no se indica el valor de la variable, esta será inicializada a 0.
3. Se debe poner el símbolo punto y coma tras cada declaración.
4. Se pueden separar varios nombres de dato (del mismo tipo) por comas.

**Nota:** Siguen siendo válidas las declaraciones de datos según se hacían en DIV2 (sin indicar nunca el tipo). En este caso, todas las variables serán de tipo [int](int).

---

Ver: [Sintaxis](sintaxis) - [Declaración de un dato](declaracion_de_un_dato)