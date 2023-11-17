# Llamada a un proceso

[nombre_del_proceso](nombre)(<lista de parámetros>)

Una llamada a un proceso se hace poniendo el nombre del proceso (su nombre), seguido de una lista con tantas expresiones separadas por comas (,), como parámetros tenga el proceso, entre paréntesis (()). Los paréntesis son obligatorios aun cuando el proceso no tenga parámetros de llamada.

Una llamada a un proceso siempre devolverá un valor, que depende de cual de las siguientes acciones realice primero el proceso llamado.

- Si ejecuta la sentencia [frame](frame) el proceso retornará su [código identificador](id).

- Si el proceso ejecuta la sentencia [return](return)([<expresión>](expresion)) retornará el resultado de dicha [expresión](expresion).

- Si el proceso termina, bien porque llegue el [end](end) de su [begin](begin) o porque ejecute una sentencia [return](return) sin expresión, el proceso retornará el código identificador que tuvo, pero como el proceso ha finalizado (muerto), se debe tener en cuenta que dicho [código identificador](id) puede ser ahora utilizado por cualquier otro proceso que se cree a partir de ahora.

El valor de retorno puede ignorarse, asignarse a una [variable](variable) o bien utilizarse dentro de una [expresión](expresion).

## Ejemplo

```gemix copy
program mi_juego;
private
    id2;
begin
    mi_proceso(0, 0);
    id2=mi_proceso(320, 200);
    // ...
end

process mi_proceso(x, y)
begin
    loop
        frame;
    end
end
```

En este ejemplo el proceso principal mi_juego realiza dos llamadas al proceso mi_proceso, que recibe dos parámetros en sus variables locales [x](x) e [y](y).

Como el proceso ejecuta la sentencia [frame](frame) devolverá su [código identificador](id).

Se puede observar cómo el valor devuelto en la primera llamada al proceso es despreciado (no se utiliza para nada), y cómo en la segunda se asigna el código identificador de mi_proceso(320, 200) a la variable privada del proceso principal id2.

Cuando se realiza una llamada a un proceso se detiene momentáneamente la ejecución del proceso actual y se pasa a ejecutar el código del proceso llamado, hasta que este retorne por uno de los tres casos enumerados (hasta que termine o ejecute una sentencia [frame](frame) o [return](return)).

Si el proceso ha terminado con una sentencia [frame](frame) se visualizará en la siguiente imagen según los valores establecidos en sus variables locales ([x](x), [y](y), [graph](graph), ...) y, en la preparación de la siguiente imagen, dicho proceso continuará ejecutándose a partir de la [sentencia](sentencia) [frame](frame).

---

Ver: [Sintaxis](sintaxis) - [Parámetros de un proceso](process)
