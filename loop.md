# Loop

```gemix
loop
    <sentencia> ;
    ...
end
```

La sentencia loop (bucle) es una sentencia que implementa un bucle infinito, es decir, que repite indefinidamente un grupo de [sentencias](sentencia).

Para implementar este bucle se debe comenzar con la palabra reservada loop, seguida de las sentencias que se quieren repetir continuamente y la palabra reservada [end](end) al final.

Cuando en un programa se encuentre una sentencia loop ... [end](end) se ejecutarán a partir de entonces, una y otra vez, todas las sentencias interiores a dicho bucle.

Para finalizar un bucle loop se puede utilizar la sentencia [break](break) que, al ejecutarse dentro de un bucle de este tipo, forzará al programa a seguir a continuación del [end](end).

Cada vez que se ejecutan las sentencias interiores se dice que se ha realizado una iteración del bucle. La sentencia [continue](continue), dentro de un bucle, finalizará la iteración actual y comenzará la siguiente, el programa continuará ejecutándose tras la palabra reservada loop.

**Ejemplo:**

```gemix copy
program ejemplo;
begin
    x=0;
    loop
        if (key(_esc))
            break;
        end
        x=x+1;
        frame;
    end
end
```

En este ejemplo se pondrá la variable [local](local) [x](x) (coordenada x del proceso) a cero y, después, se le sumará 1 y se dará un [frame](frame) continuamente. Si se pulsa la tecla de escape (ESC) se ejecutará la sentencia [break](break), finalizando el bucle loop.

Las sentencias interiores a un bucle loop pueden ser tantas como se quieran y de cualquier tipo incluyendo, por supuesto, nuevos bucles loop.

---

Ver: [Sintaxis](sintaxis)
