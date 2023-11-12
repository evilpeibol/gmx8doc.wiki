# QSORT

## Definición

**INT** QSRT(**INT** estructura, **INT** campo, **INT** modo)

## Parámetros

**INT** nombre de la estructura

**INT** campo que se va a utilizar como índice

**INT** modo de ordenación

## Retorna

**INT** - 

## Descripción

Ordena o desordena [estructuras de datos](struct).

Se requiere únicamente el \<nombre de la estructura\>, el del \<campo que se va a utilizar como índice\>, y el \<modo de ordenación\>; uno de los indicados a continuación:

| Modo |                                   |
|:---:|:----------------------------------:|
|**0**| Ordenación de menor a mayor (A-Z). |
|**1**| Ordenación de mayor a menor (Z-A). |
|**2**| Desordenación aleatoria (Random).  |

Se puede utilizar como campo índice cualquiera de los datos contenidos en la estructura, bien se trate de un dato numérico, o de una cadena de texto (en cuyo caso se ordenará alfabéticamente).

## Ejemplo ![](../../imagenes/iconos/32/case_sensitive_off.png)

**Nota:** no usar con [_case_sensitive](case_sensitive) activado

```javascript copy
PROGRAM Gemix_ejemplo_qsort;
   GLOBAL
      STRUCT miestructura[9];
         STRING nombre[32];
         puntos;
         x,y;
      END
   BEGIN 
      // Ordena los registros de
      // miestructura, de forma que
      // se sitúen los de mayor
      // puntuación al principio.
      
      qsort(miestructura,puntos,1);
   END
```

## Ejemplo ![](../../imagenes/iconos/32/case_sensitive_on.png)

**Nota:** Válido para [_case_sensitive](case_sensitive)

```copy
program Gemix_ejemplo_qsort;
   global
      struc miestructura[9];
         string nombre[32];
         puntos;
         x,y;
      end
   begin 
      // Ordena los registros de
      // miestructura, de forma que
      // se sitúen los de mayor
      // puntuación al principio.
      
      qsort(miestructura,puntos,1);
   end
```

Este ejemplo muestra la utilización de la función qsort() para ordenar una estructura, que puede representar cualquier tipo de objeto dentro de un programa. Sobrescribe la estructura usando los elementos ordenados.

No es necesario que el campo utilizado como índice (puntos en este caso) sea el primero de la estructura.

**Nota:** La desordenación de una estructura requiere igualmente un campo que diferencie a los distintos registros de la misma. Esta operación puede ser útil para dotar de "aleatoriedad" a un programa (por ejemplo, para "barajar" un conjunto de cartas).

# Otra información

## Módulo al que pertenecen

[GMX_mod_algorithm](GMX_mod_algorithm)

---

Ver: [key()](key) - [Tipos de datos](tipos_de_datos)