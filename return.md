# Sentencia RETURN

La sentencia return finaliza el proceso actual de forma inmediata, como si se llegara al [END](end) de su [BEGIN](begin).

Esta sentencia en el código principal lo finalizará, pero si quedan procesos vivos éstos se seguirán ejecutando. Para terminar un programa y todos sus [procesos](process) se puede utilizar, por ejemplo, la función [exit()](exit).

Un return dentro de un proceso lo finalizará, matando a dicho proceso.

## Ejemplo 01

```gemix copy
program mi_juego;
begin
    loop
        key (key(_esc))
            return;
        end
        frame;
    end
end
```

En este ejemplo, al pulsarse la tecla de escape (ESC) se ejecutará la sentencia return, finalizando el programa.

Uso de return para retornar un valor

Es posible construir procesos con un comportamiento similar a las funciones de otros lenguajes de programación, que reciban una serie de parámetros y devuelvan un valor. Por ejemplo, un proceso que reciba dos valores numéricos y devuelva el mayor de ambos.

Para ello, se debe utilizar esta sentencia con la siguiente sintaxis:

return(<[expresión](expresion)>)

También es importante no utilizar la sentencia [frame](frame) dentro del proceso, pues ésta retornará inmediatamente al proceso llamante. Cuando el compilador encuentra la sentencia [frame](frame) dentro de un [process](process) lo cataloga directamente como proceso, descartando su posible uso como función.

Importante: Para poder retornar un valor con la sentencia return después de haber ejecutado una o varias sentencias [frame](frame), se debe construir un bloque de tipo [function](function).

A continuación se muestra el ejemplo antes propuesto: una implementación de la función matemática max que devuelve el mayor de sus dos parámetros.

### Ejemplo 02

```gemix copy
program mi_juego;
begin
    x=max(2, 3)+max(5, 4);
end

process max(a, b)
begin
    if (a>b)
        return(a);
    else
        return(b);
    end
end
```

Tras ejecutarse este programa, la variable [x](x) del proceso principal valdrá 8 (3+5).

#### Nota

Por defecto, si se utiliza la [sentencia](sentencia) return sin la expresión entre paréntesis o la sentencia [frame](frame) en un proceso, el valor de retorno del mismo será su [código identificador](id) de [proceso](process).

---

Ver: [Sintaxis](sintaxis)
