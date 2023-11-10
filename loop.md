# Sentencia LOOP

```javascript
LOOP
    <sentencia> ;
    ...
END
```

La sentencia [LOOP](loop) (bucle) es una sentencia que implementa un bucle infinito, es decir, que repite indefinidamente un grupo de [sentencias](sentencia).

Para implementar este bucle se debe comenzar con la palabra reservada [LOOP](loop), seguida de las sentencias que se quieren repetir continuamente y la palabra reservada [END](end) al final.

Cuando en un programa se encuentre una sentencia [LOOP](loop) ... [END](end) se ejecutarán a partir de entonces, una y otra vez, todas las sentencias interiores a dicho bucle.

Para finalizar un bucle [LOOP](loop) se puede utilizar la sentencia [BREAK](break) que, al ejecutarse dentro de un bucle de este tipo, forzará al programa a seguir a continuación del [END](end).

Cada vez que se ejecutan las sentencias interiores se dice que se ha realizado una iteración del bucle. La sentencia [CONTINUE](continue), dentro de un bucle, finalizará la iteración actual y comenzará la siguiente, el programa continuará ejecutándose tras la palabra reservada [LOOP](loop).

**Ejemplo:**

```javascript
PROGRAM ejemplo;
    BEGIN
        x=0;
        LOOP
            IF (key(_esc))
                BREAK;
            END
            x=x+1;
            FRAME;
        END
    END
```

En este ejemplo se pondrá la variable [local](local) [x](x) (coordenada x del proceso) a cero y, después, se le sumará 1 y se dará un [FRAME](frame) continuamente. Si se pulsa la tecla de escape (ESC) se ejecutará la sentencia [BREAK](break), finalizando el bucle [LOOP](loop).

Las sentencias interiores a un bucle [LOOP](loop) pueden ser tantas como se quieran y de cualquier tipo incluyendo, por supuesto, nuevos bucles [LOOP](loop).

---

Ver: [Sintaxis](sintaxis)