# Sentencia CONTINUE

Una sentencia [CONTINUE](continue) dentro de un bucle forzará al programa a finalizar la iteración actual del mismo y comenzar la siguiente.

Se denomina iteración a cada ejecución del grupo de sentencias interior a un bucle (las sentencias entre un [LOOP](loop) y su [END](end), por ejemplo).

No se puede poner esta sentencia más que dentro de los siguientes bucles:

`LOOP ... END`

* Un [CONTINUE](continue) dentro de este bucle saltará al [LOOP](loop).

`FROM .. TO .. STEP .. ... END`

* Un [CONTINUE](continue) dentro de este bucle realizará el incremento ([STEP](step)) y, si no se ha pasado el valor indicado en el [TO](to), continuará el programa al inicio del bucle.

`REPEAT ... UNTIL (..)`

* Un [CONTINUE](continue) dentro de este bucle saltará al [UNTIL](until).

`WHILE ( .. ) ... END`

* Un [CONTINUE](continue) dentro de este bucle saltará al [WHILE](while).

`FOR ( .. ; .. ; .. ) ... END`

Un [CONTINUE](continue) dentro de este bucle realizará el incremento y la comparación; si ésta última resulta cierta continuará el programa al inicio del bucle, si resulta falsa el programa continuará tras el [END](end) del [FOR](for).

En caso de haber varios bucles anidados (unos dentro de otros) la sentencia [CONTINUE](continue) tendrá efecto únicamente en el bucle más interior de ellos.

**Ejemplo:**

```javascript
PROGRAM ejemplo;
    BEGIN
        FOR (x=0, y=0;x<10;x++)
            IF (x<5) CONTINUE; END
            y++;
        END
    END
```

En este ejemplo, tras ejecutarse el bucle completo, x valdrá 10 e y valdrá 5, pues mientras x es menor que 5 la sentencia [CONTINUE](continue) impide que se ejecute la sentencia y++;.

**Importante**

La sentencia [CONTINUE](continue) no es válida dentro de sentencias [IF](if), ni [SWITCH](switch) (ni las secciones [CASE](case) de esta sentencia), ni sentencias [CLONE](clone) (ya que estas sentencias no implementan bucles y, por tanto, no realizan iteraciones).

---

Ver: [Sintaxis](sintaxis)