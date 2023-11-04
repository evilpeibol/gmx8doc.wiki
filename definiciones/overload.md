# Overload

Overload, en español: Sobrecarga. Un término relativo a la sobrecarga de funciones. Empleado para especificar más de una función con el mismo nombre en el mismo ámbito. Estas funciones se denominan funciones sobrecargadas o sobrecargas. Las funciones sobrecargadas permiten proporcionar una semántica diferente para una función, dependiendo de los tipos y el número de argumentos.

Por ejemplo, considere una función **Abs**() que toma un argumento **INT32**. Esta función puede realizar tareas muy diferentes a una función que toma un argumento de tipo **FLOAT**. La sobrecarga le impide tener que usar nombres como *Abs_float()* o *Abs_int()*.

En tiempo de compilación, el compilador elige qué sobrecarga usar en función de los tipos y el número de argumentos pasados por el autor de la llamada. Si llama a ***Abs(-1.0)***, se invoca la función ***FLOAT Abs(FLOAT x)***. Si llama a ***Abs(1)***, se invoca la sobrecarga ***INT32 Abs(INT32 x) o INT64 Abs(INT64 x)*** dependiendo de si está ejecutándose en un sistema operativo de 32 o de 64 bits.

