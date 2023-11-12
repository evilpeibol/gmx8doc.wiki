# Cabecera del programa

[program](program) [nombre](nombre);

Todos los programas deben comenzar con la palabra reservada [program](program) seguida del nombre del programa y un símbolo [;](punto_y_coma) (punto y coma). Esta cabecera es obligatoria en todos los programas (antes de la misma únicamente pueden aparecer las [opciones de compilación](opciones_de_compilacion)

En los nombres y las palabras reservadas no se diferencia entre mayúsculas y minúsculas, por lo que son válidas [PROGRAM, program, Program](program), ...

**Ejemplo:** :abcd:

```javascript
// -------------------
// Listado de mi juego
// -------------------

PROGRAM nombre_de_mi_juego;
    BEGIN
        //...
    END
```

**NOTA:**
Hay que tener en cuenta que si se usa [_case_sensitive](case_sensitive) en [COMPILER_OPTIONS](compiler_options), el código anterior no funcionará; en su lugar habrá que emplear el siguiente código, ya que los nombres y palabras reservadas deberán escribirse en minúsculas.

**Ejemplo:** :capital_abcd:

```javascript
// -------------------
// Listado de mi juego
// -------------------

program nombre_de_mi_juego;
    begin
        //...
    end
```