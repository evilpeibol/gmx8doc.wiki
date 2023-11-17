# Sintaxis de un programa

## [Opciones de compilación ![Icono de compilar](imagenes/iconos/32/compilar-flaticon.png)](opciones_de_compilacion)

COMPILER_OPTIONS opción_1, opción2;

**Ejemplo:**

```gemix
COMPILER_OPTIONS _max_process=64,_no_id_check;
```

## [Cabecera del programa ![Icono de cabecera](imagenes/iconos/32/cabecera-flaticon.png)](program)

program nombre_del_programa;

**Ejemplo:**

```gemix
program mi_juego;
```

## [Declaración de módulos :link:](declaracion_de_modulos)

## [Declaración de constantes :link:](constant)

**Ejemplo:**

```gemix
constant 
   nombre_de_la_constante1;
   nombre_de_la_constante2;
```

## [Declaración de datos globales :link:](global)

**Ejemplo:**

```gemix
global 
   nombre_de_la_variable;
   nombre_de_la_variable;
```

## [Declaración de datos locales :link:](local)

**Ejemplo:**

```gemix
local
   nombre_de_la_variable1;
   nombre_de_la_variable;
```

## [Declaración de datos privados :link:](private)

**Ejemplo:**

```gemix
private
   nombre_de_la_variable1;
   nombre_de_la_variable2;
```

## [Código principal :link:](codigo_principal)

## [Declaración de procesos :link:](process)

## [Declaración de funciones :link:](function)

Todos los programas deben respetar la estructura anterior con una única excepción, y es que pueden ponerse [comentarios explicativos](comentarios) en cualquier punto del programa
