# Continue

Una sentencia continue dentro de un bucle forzará al programa a finalizar la iteración actual del mismo y comenzar la siguiente.

Se denomina iteración a cada ejecución del grupo de sentencias interior a un bucle (las sentencias entre un [loop](loop) y su [end](end), por ejemplo).

No se puede poner esta sentencia más que dentro de los siguientes bucles:

`loop ... end`

Un continue dentro de este bucle saltará al [loop](loop).

`from .. to .. step .. ... end`

Un continue dentro de este bucle realizará el incremento ([step](step)) y, si no se ha pasado el valor indicado en el [to](to), continuará el programa al inicio del bucle.

`repeat ... until (..)`

Un continue dentro de este bucle saltará al [until](until).

`while ( .. ) ... end`

Un continue dentro de este bucle saltará al [while](while).

`for ( .. ; .. ; .. ) ... end`

Un continue dentro de este bucle realizará el incremento y la comparación; si ésta última resulta cierta continuará el programa al inicio del bucle, si resulta falsa el programa continuará tras el [end](end) del [for](for).

En caso de haber varios bucles anidados (unos dentro de otros) la sentencia continue tendrá efecto únicamente en el bucle más interior de ellos.

## Ejemplo

```gemix copy
program ejemplo;
    begin
        for (x=0, y=0;x<10;x++)
            if (x<5) continue; end
            y++;
        end
    end
```

En este ejemplo, tras ejecutarse el bucle completo, x valdrá 10 e y valdrá 5, pues mientras x es menor que 5 la sentencia continue impide que se ejecute la sentencia y++;.

## Importante

La sentencia continue no es válida dentro de sentencias [if](if), ni [switch](switch) (ni las secciones [case](case) de esta sentencia), ni sentencias [clone](clone) (ya que estas sentencias no implementan bucles y, por tanto, no realizan iteraciones).

---

Ver: [Sintaxis](sintaxis)
