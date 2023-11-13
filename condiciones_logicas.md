# Definición de una condición

Las condiciones son [expresiones](expresion) que normalmente son como las siguientes:

  * x<320
  * size==100 and graph>10
  * y==0 OR (x>=100 and x<=200)


En general, cualquier [expresión](expresion) es válida como condición. En el lenguaje se interpretan todas las [expresiones](expresion) **impares** como ciertas y todas las **pares** como falsas.

**Ejemplo:**

```javascript
program ejemplo;
begin
    if (20*2+1)
        x=x+1;
    end
end
```

En este ejemplo la [sentencia](sentencia) `x=x+1;` se ejecutará siempre, pues la expresión `20*2+1` vale *41*, que es un número impar. Todos los operadores disponibles son válidos dentro de una condición.

Todos los [códigos identificadores](id) de procesos son números impares, es decir, todos son ciertos. Es posible, por tanto, implementar condiciones como la siguiente (suponiendo que id2 se haya declarado como variable, y disparo es un tipo de proceso del programa).

```javascript
  id2=get_id(type disparo);
  while (id2)
      id2.size=id2.size-1;
      id2=get_id(type disparo);
  end
```

En la condición (id2) se comprueba si la función [get_id()](get_id) ha devuelto un [código identificador](id), pues éste será siempre un número impar y la condición será evaluada como cierta (si [get_id()](get_id)(get_id) no encuentra (más) identificadores de procesos "tipo disparo", entonces devolverá 0 (que es un número par) interpretándose la condición como falsa, y terminando la sentencia [while](while).

Las sentencias anteriores decrementarían la variable [size](size) (tamaño) de todos los procesos de tipo disparo que hubiera en el programa.

---

Ver: [Sintaxis](sintaxis) - [Definición de una expresión](expresion)