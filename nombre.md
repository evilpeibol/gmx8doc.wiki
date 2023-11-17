# Definición de un nombre

Un nombre es una secuencia de caracteres alfanuméricos que se utiliza para identificar un objeto del programa, como puede ser el nombre de un [proceso](process), de una [constante](constant) o de una [variable](variable).

## Pueden formarse con

|              |               Caracteres                    |
|--------------|---------------------------------------------|
| **Símbolos** | _ # ª º $ × £ Ø ø                           |
| **Dígitos** | 0123456789                                   |
| **Letras**  | abcdefghijklmnopqrstuvwxyz                   |
| **Letras (extendido)** | ñ ç æ âäàåá êëèé îïìí ôöòó ûüùú ÿ |

## Siempre que se respeten las siguientes reglas para construir nuevos nombres

- La secuencia de caracteres no debe contener caracteres que no estén en la relación anterior (excepto las letras mayúsculas correspondientes a las minúsculas de la lista).

- Dentro de la secuencia no se pueden poner espacios en blanco, es decir, no es válido como nombre nave enemiga, pues para el compilador se trataría de dos nombres; en este caso se puede declarar el nombre como nave_enemiga.

- Un nombre no puede comenzar por un dígito numérico, es decir, 0a no es un nombre válido. No obstante tras el primer carácter, pueden incluirse en el nombre todos los dígitos necesarios (a0 si es un nombre válido).

- El nombre no debe coincidir con ninguna de las palabras reservadas del lenguaje ni con ninguno de los objetos ([constantes](constant), [variables](variable), etc.) predefinidos en el lenguaje. Para comprobar esto, ver la lista de palabras reservadas y objetos predefinidos, pudiéndose acceder al glosario en cualquier momento. Las palabras reservadas aparecen en mayúsculas y los objetos predefinidos en minúsculas.

- No se diferencian las letras mayúsculas de las minúsculas (ABc y abC son el mismo nombre para el [compilador](compilador)).

- No se puede utilizar un mismo nombre para dos objetos diferentes, por ejemplo, no se puede llamar a una constante valor y, después, declarar un proceso como [process](process) valor([x](x), [y](y));.

---

Ver: [Sintaxis](sintaxis)
