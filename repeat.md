# Repeat

```gemix
repeat
    <sentencia> ;
    ...
until ( <condición> )
```

La sentencia repeat (**repeat** ... [**until**](until)( ... )) es una sentencia que implementa un bucle, es decir, que es capaz de repetir un grupo de sentencias un número determinado de veces.

Para implementar este bucle se debe comenzar con la palabra reservada repeat, seguida de las sentencias que se quieren repetir una o más veces y el final de la sentencia se determinará poniendo la palabra reservada [until](until) seguida de la condición que se debe cumplir para que se de por finalizada la sentencia.

Cuando se ejecute una sentencia repeat se ejecutarán primero las sentencias interiores (las que están entre el repeat y el [until](until)) y, tras hacerlo, se comprobará la condición especificada en el [until](until) y si ésta continúa siendo falsa, se volverán a ejecutar las sentencias interiores. El proceso se repetirá hasta que la condición del [until](until) resulte cierta, continuando entonces la ejecución del programa tras esta sentencia.

Cada vez que se ejecutan las sentencias interiores se dice que se ha realizado una iteración del bucle. La sentencia repeat ... [until](until) (literalmente traducida como **repetir** ... **hasta** (que se cumpla la) <condición>) siempre ejecutará las sentencias interiores al menos una vez, ya que comprueba la condición siempre tras ejecutarlas.

## Ejemplo

```gemix copy
program mi_juego;
begin
    x=0;
    repeat
        x=x+10;
        frame;
    until (x>320)
end
```

En este ejemplo se pondrá la variable local [x](x) (coordenada [x](x) del proceso) a cero y, después, se le sumarán 10 a [x](x), y se dará un FRAME hasta que [x](x) sea un número mayor que 320.

Una sentencia [break](break) dentro de un bucle repeat lo finalizará de forma inmediata, continuando el programa por la sentencia siguiente a dicho bucle.

Una sentencia [continue](continue) dentro de un bucle repeat forzará al programa a realizar la comprobación del [until](until) inmediatamente y, si ésta es falsa, volverá a ejecutar las sentencias interiores desde el principio (tras la palabra reservada repeat). Si la condición resulta cierta, la sentencia [continue](continue) finalizará el bucle.

Las sentencias interiores a un bucle repeat pueden ser tantas como se quieran y de cualquier tipo incluyendo, por supuesto, nuevos bucles repeat.

---

Ver: [Sintaxis](sintaxis)
