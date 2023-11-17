# If

```gemix
if ( <condición> )
    <sentencia> ;
    ...
end
```

(o bien)

```gemix
if ( <condición> )
    <sentencia> ;
    // ...
else
    <sentencia> ;
    // ...
end
```

La sentencia if sirve para ejecutar un bloque de sentencias opcionalmente, cuando se cumpla una condición. En la segunda variante que aparece arriba, se ejecutará además otro bloque de sentencias (dentro de la sección [else](else)) cuando la condición no se cumpla.

Se muestra, a continuación, un programa con varias sentencias if.

## Ejemplo

```gemix copy
program ejemplo;
begin
    if (key(_esc))
        exit("Adios!", 0);
    end
    if (x>100 AND x<220)
        y=y+4;
    else
        y=y-8;
    end
    if (size>0)
        size=size-1;
    end
    if (timer[5]>1000)
        z=1;
    else
        z=-1;
    end
    // ...
end
```

Es posible anidar sentencias if sin ningún límite, es decir, se pueden poner más sentencias if dentro de la parte que se ejecuta cuando se cumple la condición (parte if) o dentro de la que se ejecuta cuando la condición no se cumple (parte [else](else)).

---

Ver: [Sintaxis](sintaxis)
