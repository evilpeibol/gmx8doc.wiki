# Overload

Overload, en español: **Sobrecarga**. Un término relativo a la sobrecarga de funciones. Empleado para especificar más de una función con el mismo nombre en el mismo ámbito. Estas funciones se denominan funciones sobrecargadas o sobrecargas. Las funciones sobrecargadas permiten proporcionar una semántica diferente para una función, dependiendo de los tipos y el número de argumentos.

Por ejemplo, considere una función [abs()](abs) que toma un argumento [int32](int32). Esta función puede realizar tareas muy diferentes a una función que toma un argumento de tipo [float](float). La sobrecarga le impide tener que usar nombres como *abs_float()* o *abs_int()*.

En tiempo de compilación, el compilador elige qué sobrecarga usar en función de los tipos y el número de argumentos pasados por el autor de la llamada. Si llama a **_abs(-1.0)_**, se invoca la función **_float abs(float x)_**. Si llama a ***abs(1)***, se invoca la sobrecarga **_int32 abs(int32 x) o int64 abs(int64 x)_** dependiendo de si está ejecutándose en un sistema operativo de 32 o de 64 bits.

