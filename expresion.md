# ¿Qué es una expresión?

Las expresiones nos permiten manipular datos para obtener información nueva.
Pueden ser una combinación de valores y operaciones que, al ser evaluados, devuelven un valor.

Los lenguajes de programación usan los mismos conceptos de las operaciones matemáticas tradicionales, tales como el agrupamiento y la precedencia de operadores.

Algunos elementos que pueden formar parte de una expresión son: valores literales como (2, "hola", 5.7), variables, constantes, operadores y llamadas a funciones.

Una expresión se entiende, básicamente, como una fórmula matemática que involucre a uno o más operandos (x, 2, id, ...) por medio de diversos operadores (\*, and, >>, ...); algunos ejemplos de expresiones serían: 2, 2+3 o (x\*4)/-3.

Como valores se pueden utilizar únicamente números enteros dentro del rango (min_int ... max_int) y el resultado de la expresión siempre quedará truncado dentro de este rango.

Estas expresiones serán evaluadas cuando se ejecute la sentencia que las contiene dentro del programa.

## Operandos para utilizar en una expresión

- [Constantes](constante).
- Valores numéricos.
- Literales (textos entre comillas).
- [Variables](variable), [tablas](array) o [estructuras](struct) de cualquier tipo.
- Cualquier tipo de [función](function) o [proceso](process).
- [Código identificador](id) del proceso.
- Tipo de proceso ([type](type) [nombre](nombre)).

### Operadores para utilizar en una expresión

| Operador | Sinónimo |        |
|:--------:|:--------:|--------|
| +        |          | Suma   |
| -        |          | Resta (o negación de signo) |
| \*       |          | Multiplicación |
| /        |          | División |
| mod      | %        | Módulo |
| \<\<     |          | Rotación a la derecha |
| >>       |          | Rotación a la izquierda |
| not      | !        | Negación binaria y lógica |
| and      | &        | And binario |
| and and  | &&       | And lógico |
| or       | \|       | Or binario |
| or or    | \|\|     | Or lógico |
| xor or   | ^^       | Exclusivo |
| ==       |          | Comparación |
| <>       | !=       | Distinto |
| >        |          | Mayor |
| >=       | =>       | Mayor o igual |
| <        |          | Menor |
| <=       | =<       | Menor o igual |
| offset   | &        | Dirección o desplazamiento |
| ++       |          | Operador de incremento |
| --       |          | Operador de decremento |
| ^        | *        | Operador de indirección |
| ^        | [ ]      | Operador de indirección |
| ( )      |          | Paréntesis |

Pulse sobre [Evaluación de una expresión](expresion) para ver el orden en el que son realizados los cálculos dentro de una expresión y cuándo deben usarse los paréntesis.

### Algunos ejemplos de expresiones válidas

`-33`

`44-2*22`

`id`

`x+1`

`(angle*3)/2-pi/2`

`(x+y)/2`

`abs(x-y)*3-pow(x, 2)`
