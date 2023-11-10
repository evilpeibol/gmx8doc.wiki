# Los bloques PROCESS

Existen dos tipos de bloques de código (además del [código principal](codigo_principal)): los bloques [PROCESS](process) (que se detallan a continuación), y los bloques [FUNCTION](declaracion_de_funciones).

```javascript
PROCESS nombre(parámetros)
   PRIVATE
      dato_privado;
   BEGIN
      sentencia;
    ...
   END
```

Un proceso debe comenzar con la palabra reservada [PROCESS](process) seguida de su nombre y sus [parámetros](parametros) de llamada entre paréntesis. Los [parámetros](parametros) son una lista de datos en los que el proceso va a recibir diferentes valores. Los paréntesis son obligatorios incluso cuando el proceso no tenga parámetros.

Tras esta cabecera puede venir, de forma opcional, una sección [PRIVATE](private) donde se declaren datos que va a utilizar exclusivamente el proceso.

Y, por último, se especificará el código para el proceso, que es una secuencia de sentencias entre las palabras reservadas [BEGIN](begin) y [END](end).

Un proceso se corresponde, normalmente, con un tipo de objeto del juego, como puede ser una nave, una explosion, un disparo, etc., y dentro del código del proceso se suele implementar un bucle dentro del cual se fijarán todos los valores necesarios de visualización de dicho objeto (gráfico, coordenadas, etc.) y después, mediante la sentencia [FRAME](frame), se dará la orden para visualizar el objeto con los atributos establecidos.

**Ejemplo:**

```javascript
PROGRAM mi_juego;
    PRIVATE
        id2;
    BEGIN
        id2=mi_proceso(160, 100)
        // ...
    END

PROCESS mi_proceso(x, y)
    PRIVATE
        n;
    BEGIN
        graph=1;
        FROM n=0 to 99;
            x=x+2;
            y=y+1;
            FRAME;
        END
    END
```

Como se puede observar en este ejemplo, cuando se llama a un proceso éste devuelve su [código identificador](id) (que en el ejemplo se guarda en la variable [PRIVATE](private) del programa principal id2); si se quiere implementar un proceso al estilo de las funciones de otros lenguajes, que devuelva un resultado numérico, entonces se debe utilizar la sentencia [RETURN](return)(valor) y no utilizar la sentencia [FRAME](frame) dentro del proceso, pues ésta retorna al proceso padre (llamante), devolviendo el [código identificador](id) del proceso como valor de retorno.

---

Ver: [Sintaxis](sintaxis) - [Los bloques FUNCTION](function)