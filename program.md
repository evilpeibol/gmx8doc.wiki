# Cabecera del programa ![](imagenes/iconos/32/cabecera.png)

`program nombre;`

Todos los programas deben comenzar con la palabra reservada [program](program) seguida del [nombre](nombre) y un símbolo [;](punto_y_coma) (punto y coma).

Esta cabecera es obligatoria en todos los programas. Antes de la misma, únicamente pueden aparecer las [opciones de compilación](opciones_de_compilacion) `compiler_options`.

### Ejemplo:
```javascript
compiler_options _max_process=64,_no_id_check;

program nombre_del_programa;
```

# Los nombres y las palabras reservadas

Los nombres y las palabras reservadas no diferencian entre mayúsculas y minúsculas, por lo que son válidas [PROGRAM, program, Program](program), ...

### Ejemplo: :capital_abcd:

```javascript
// -------------------
// Listado de mi juego
// -------------------

PROGRAM nombre_de_mi_juego;
    BEGIN
        //...
    END
```

# Todo cambia con _case_sensitive

[compiler_options](compiler_options) permite hacer cambios en el funcionamiento del compilador, si se usa la opción [_case_sensitive](case_sensitive) el código anterior no funcionará; en su lugar habrá que emplear el siguiente código (ya que los nombres y palabras reservadas si diferenciarán entre mayúsculas y minúsculas.

Con `_case_sensitive` activado **los nombres y palabras reservadas deberán ser escritas siempre en minúscula**.

### Ejemplo: :abcd: :white_check_mark: Válido para [_case_sensitive](case_sensitive) :white_check_mark:

```javascript
// -------------------
// Listado de mi juego
// -------------------

program nombre_de_mi_juego;
    begin
        //...
    end
```