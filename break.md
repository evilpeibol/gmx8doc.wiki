# Break

Una sentencia break dentro de un bucle lo finalizará de forma inmediata, continuando el programa por la sentencia siguiente a dicho bucle. No se puede poner esta sentencia más que dentro de los siguientes bucles:

* [loop](loop) ... [end](end)

* [from](from) .. [to](to) .. [step](step) .. ... [end](end)

* [repeat](repeat) ... [until](until) ( .. )

* [while](while) ( .. ) ... [end](end)

* [for](for) ( .. ; .. ; .. ) ... [end](end)

Un [break](break) provocará que el programa continúe ejecutándose tras el [end](end) o [until](until) del bucle más cercano a la sentencia.

En caso de haber varios bucles anidados (unos dentro de otros) la sentencia [break](break) saldrá únicamente del bucle más interior de ellos.

## Ejemplo

```gemix copy
program ejemplo_break;
begin
    loop
        repeat
            if (key(_esc)) break; end
            // ...
        until (x==0);
    // ...
    end
end
```

En este ejemplo la sentencia break saldrá del [repeat](repeat) ... [until](until) (cuando se pulse la tecla ESC), pero no del [loop](loop) ... [end](end).

Importante

La sentencia [break](break) no es válida para finalizar sentencias if, ni [switch](switch) (ni las secciones [case](case) de esta sentencia), ni sentencias [clone](clone).

[break](break) sólo puede finalizar las sentencias que implementan un bucle.

---

Ver: [Sintaxis](sintaxis)
