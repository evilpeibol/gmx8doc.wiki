# Switch

```gemix
switch ( <expresión> )
    [case](case) <rango de valores> :
        <sentencia> ;
        ...
    end
    ...
    default :
        <sentencia> ;
        ...
    end
end
```

Una sentencia switch consta de una serie de secciones [case](case) y, opcionalmente, una sección [default](default).

Cuando se ejecuta una sentencia switch, primero se evalúa la expresión y después, si el resultado está dentro del rango de valores contemplados en la primera sección [case](case), se ejecutarán las sentencias de la misma y se dará por finalizada la sentencia. En caso de no estar el resultado de la expresión en el primer [case](case) se pasará a comprobarlo con el segundo [case](case), el tercero, etc. Y, por último, si existe una sección [default](default) y el resultado de la expresión no ha coincidido con ninguna de las secciones [case](case), entonces se ejecutarán las sentencias de la sección [default](default).

## Ejemplo

```gemix
program mi_juego;
begin
    switch (x)
        case 1:
            x=-1;
        end
        case 2:
            x=-2;
        end
        case 3:
            x=-3;
        end
        case 99:
            x=-99;
        end
        default:
            x=0;
        end
    end
end
```

La sentencia switch de este programa cambiará de signo la variable [x](x) si ésta vale 1, 2, 3 o 99; en caso contrario la pondrá a 0.

Rango de valores de una sección case

En una sección [case](case) se puede especificar un valor, un rango de valores (mínimo .. máximo), o una lista de valores y/o rangos separados por comas (,). Por ejemplo, la [sentencia](sentencia) anterior se podría haber expresado como:

```gemix
  switch (x)
      case 1..3, 99:
          x=-x;
      end
      default:
          x=0;
      end
  end
```

Una vez ejecutada una de las secciones [case](case) de una sentencia switch ya no se ejecutarán más secciones, aunque éstas especifiquen también el resultado de la [expresión](expresion), por ejemplo, en la siguiente sentencia:

```gemix
  switch (2+2)
      case 3..5:
          x=x+1;
      end
      case 2, 4, 6:
          y=y-1;
      end
  end
```

Se ejecutará la sección `x=x+1;` y después se finalizará la sentencia, no ejecutándose la sección `y=y-1;` pues, aunque el resultado de la expresión evaluada (4) está contemplado en ella, también lo está en la sección anterior, (ya que 4 está dentro del rango 3..5).

No es necesario ordenar las secciones [case](case) según sus valores (de menor a mayor, o de mayor a menor), pero sí es imprescindible que la sección [default](default) (en caso de haberla) sea la última sección. No puede haber más que una sección [default](default).

Es posible anidar sentencias switch sin ningún límite, es decir, se pueden poner nuevas sentencias switch dentro de una sección [case](case) (y cualquier otro tipo de sentencia).

---

Ver: [Sintaxis](sintaxis)
