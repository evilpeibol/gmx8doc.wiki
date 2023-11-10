# Declaración de datos globales

```javascript
GLOBAL
    declaración de dato;
```

Esta sección de los programas es opcional; es donde se declaran los datos de ámbito [global](global), es decir, los datos que pueden utilizarse desde cualquier punto del programa.

La sección debe comenzar obligatoriamente con la palabra reservada [GLOBAL](global) seguida de una serie de [declaraciones de datos](declaraciones_de_datos) terminadas con un símbolo [;](punto_y_coma) (punto y coma).

En general, se declaran como datos [globales](global) todos aquellos que establecen condiciones generales del juego que afecten a varios procesos; un ejemplo puede ser los puntos obtenidos por el jugador, que podrían almacenarse en la [variable](variable) [global](global) puntuación, de modo que cualquier proceso del juego pudiera incrementarla cuando fuera necesario.

Una declaración de dato [global](global) definirá un único dato que podrá ser utilizado por todos los procesos del programa; en cambio una declaración de dato local definirá un dato de ese [tipo](tipos_de_datos) y con ese [nombre](nombre), para cada uno de los [procesos](process) del programa.

**Ejemplo:**

```javascript
PROGRAM ejemplo;
    GLOBAL
        puntuación=0;
    BEGIN
        //...
    END
```

---

Ver: [Sintaxis](sintaxis) - [Declaración de un dato](declaracion_de_un_dato)