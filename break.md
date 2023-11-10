# Sentencia BREAK

Una sentencia BREAK dentro de un bucle lo finalizará de forma inmediata, continuando el programa por la sentencia siguiente a dicho bucle. No se puede poner esta sentencia más que dentro de los 
siguientes bucles:


* [loop](loop) ... [end](end)

* [from](from) .. [to](to) .. [step](step) .. ... [end](end)

* [repeat](repeat) ... [until](until) ( .. )

* [while](while) ( .. ) ... [end](end)

* [for](for) ( .. ; .. ; .. ) ... [end](end)


Un [BREAK](break) provocará que el programa continúe ejecutándose tras el [END](end) o [UNTIL](until) del bucle más cercano a la sentencia.

En caso de haber varios bucles anidados (unos dentro de otros) la sentencia [BREAK](break) saldrá únicamente del bucle más interior de ellos.

**Ejemplo:**

```javascript
PROGRAM ejemplo_break;
    BEGIN
        LOOP
            REPEAT
                IF (key(_esc)) BREAK; END
                //...
            UNTIL (x==0);
        //...
        END
    END
```

En este ejemplo la sentencia BREAK saldrá del [REPEAT](repeat) ... [UNTIL](until) (cuando se pulse la tecla ESC), pero no del [LOOP](loop) ... [END](end).

Importante

La sentencia [BREAK](break) no es válida para finalizar sentencias IF, ni [SWITCH](switch) (ni las secciones [CASE](case) de esta sentencia), ni sentencias [CLONE](clone).

[BREAK](break) sólo puede finalizar las sentencias que implementan un bucle.

---

Ver: [Sintaxis](sintaxis)