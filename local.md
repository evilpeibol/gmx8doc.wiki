# Declaración de datos locales

```javascript
LOCAL
    declaración_de_dato;
```

Esta sección de los programas es opcional, ya que es donde se declaran los datos de ámbito local, es decir, los datos que tendrán todos los procesos del programa, cada uno con sus propios valores ([como las variables locales predefinidas](variables_locales_predefinidas) [x](x) e [y](y) determinan las coordenadas de todos los procesos).

La sección debe comenzar obligatoriamente con la palabra reservada [LOCAL](local) seguida de una serie de [declaraciones de datos](declaraciones_de_datos) terminadas con un símbolo [;](punto_y_coma) (punto y coma).

En general, se declaran como datos locales todos aquellos que se consideren informaciones importantes de los procesos, o sea, aquellos que pueda interesar consultar o modificar desde otros [procesos](process).

Un ejemplo puede ser la energía que le queda a un proceso (puede ser una nave, un disparo, el protagonista, etc.); esta información podría almacenarse en la variable local energía de modo que cualquier proceso pudiera acceder o modificar la energía de los demás (por ejemplo, cuando [colisionara](collision) con ellos les podría quitar energía).

**Ejemplo:**

```javascript
PROGRAM ejemplo;
    LOCAL
        energía=0;
    BEGIN
        //...
    END
```

Si un dato declarado como [local](local) va a utilizarse únicamente dentro de un [proceso](process), entonces se puede definir como un [dato privado](private) (dentro de la sección [PRIVATE](declaracion_de_datos_privados) de dicho [proceso](process)).

---

Ver: [Sintaxis](sintaxis) - [Declaración de un dato](declaracion_de_un_dato)