# Los bloques process

Existen dos tipos de bloques de código (además del [código principal](codigo_principal)): los bloques [process](process) (que se detallan a continuación), y los bloques [function](declaracion_de_funciones).

```javascript
process nombre(parámetros)
private
   dato_privado;
begin
   sentencia;
    // ...
end
```

Un proceso debe comenzar con la palabra reservada [process](process) seguida de su nombre y sus [parámetros](parametros) de llamada entre paréntesis. Los [parámetros](parametros) son una lista de datos en los que el proceso va a recibir diferentes valores. Los paréntesis son obligatorios incluso cuando el proceso no tenga parámetros.

Tras esta cabecera puede venir, de forma opcional, una sección [private](private) donde se declaren datos que va a utilizar exclusivamente el proceso.

Y, por último, se especificará el código para el proceso, que es una secuencia de sentencias entre las palabras reservadas [begin](begin) y [end](end).

Un proceso se corresponde, normalmente, con un tipo de objeto del juego, como puede ser una nave, una explosion, un disparo, etc., y dentro del código del proceso se suele implementar un bucle dentro del cual se fijarán todos los valores necesarios de visualización de dicho objeto (gráfico, coordenadas, etc.) y después, mediante la sentencia [frane](frame), se dará la orden para visualizar el objeto con los atributos establecidos.

**Ejemplo:**

```javascript
program mi_juego;
private
    id2;
begin
    id2=mi_proceso(160, 100)
    // ...
end

process mi_proceso(x, y)
private
    n;
begin
    graph=1;
    from n=0 to 99;
        x=x+2;
        y=y+1;
        frame;
    end
end
```

Como se puede observar en este ejemplo, cuando se llama a un proceso éste devuelve su [código identificador](id) (que en el ejemplo se guarda en la variable [private](private) del programa principal id2); si se quiere implementar un proceso al estilo de las funciones de otros lenguajes, que devuelva un resultado numérico, entonces se debe utilizar la sentencia [return](return)(valor) y no utilizar la sentencia [frame](frame) dentro del proceso, pues ésta retorna al proceso padre (llamante), devolviendo el [código identificador](id) del proceso como valor de retorno.

---

Ver: [Sintaxis](sintaxis) - [Los bloques function](function)