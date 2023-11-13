# Array

Un array es una manera de poder guardar datos del mismo tipo o clase (Enteros, carácteres, booleanos, etc.). Es posible el acceso a cada elemento de un array a través de un número entero que se denomina índice (pueden existir 2 o más índices según la dimensionalidad del array).

# Declaración de una tabla

[tipo](tipos_de_datos) [nombre](nombre) [[constante]](constante)

(o bien, si se quiere inicializar la tabla)

[tipo](tipos_de_datos) [nombre](nombre) [constante](constante) [ ] = lista de constantes

(o bien, si se inicializar sin definir su longitud)

[tipo](tipos_de_datos) [nombre](nombre) [ ] = lista de constantes

También se pueden declarar tablas de varios tipos y en cualquier sección ([global](global), [local](local) o [private](private)). Para declarar una tabla debe indicarse el tipo ([int](int), [word](word), [byte](byte) o [string](string)) el nombre, la longitud entre corchetes ((símbolos [ ])) y, en caso de quererse inicializar, un símbolo de asignación ([=](asaignacion)) precediendo a la lista de constantes.

**Nota:** La longitud de la tabla se expresa como el valor máximo de su índice, es decir, todas las tablas van de la posición 0 a la posición indicada entre los corchetes. Por ejemplo, una tabla declarada como mi_tabla[9], será una tabla de longitud 10 (de 10 posiciones, desde mi_tabla[0] hasta mi_tabla[9]).

### Varios ejemplos de declaración de tablas:**

```javascript
Mitabla[3];
```
- Tabla **[int](int)** de 4 elementos (de Mitabla[0] a Mitabla[3]).

```javascript
int tab[]=1,2,3,4,5;
```
- Tabla **[int](int)** de 5 elementos (de tab[0] a tab[4]).

```javascript
word tword[1];
```
- Tabla **[word](word)** de 2 elementos.

```javascript
byte tbyte[3]=11,22;
```
- Tabla **[byte](byte)** de 4 elementos (inicializada a 11,22,0,0).

```javascript
string p;
```
- Cadena de texto de hasta 256 caracteres (inicializada a "").

```javascript
string q[32]= "hola";
``` 
- Cadena de texto de hasta 33 caracteres (inicializada a "hola").

### Consideraciones sobre las tablas:**

1. Si no se indica el tipo de la tabla, esta será de tipo [int](int).
2. Si se inicializa la tabla (con una lista de constantes), puede omitirse la longitud entre corchetes.
3. Se debe poner un [;](punto_y_coma) (punto y coma) tras cada declaración.
4. Si no se define la longitud de la tablas tipo [string](string), estas serán de 256 elementos (del [0] al [255]).
5. Si no se define la lista de constantes, los elementos estarán inicializados a 0.

Se permite acceder al elemento 0 simplemente con el nombre de la tabla, como si fuera una variable; es decir, para el compilador `mi_tabla[0]` será lo mismo que mi_tabla.

**Nota:** No será posible obtener el [offset](offset) de un elemento de una tabla [bute](byte), [word](word) o [string](string) (como `offset byte[1]`), para acceder a este elemento externamente se deberá utilizar, en todo caso, los datos de tipo [pointer](pointer).

### Las tablas multidimensionales.

Se pueden declarar tablas [int](int), [word](word) o [byte](byte) de 1, 2 o 3 dimensiones. Tanto la declaración de estas como el acceso a las mismas se debe hacer separando las dimensiones con comas. Por ejemplo, la siguiente declaración:

 ```javascript
 byte tabla[255,255];
 ```

Definiría tabla de tipo [byte](byte) (para todos sus elementos) de 2 dimensiones, con un total de 65536 elementos (256*256).

**Nota:** Las tablas de tipo [word](word) y [byte](byte) pueden significar un importante ahorro de memoria, respecto a las tablas de tipo [int](int) (ocupan 2 y 4 veces menos, respectivamente). Pero serán más rápidas las operaciones con datos de tipo [int](int).

---

Ver: [Sintaxis](sintaxis) - [Declaración de un dato](declaracion_de_un_dato)
