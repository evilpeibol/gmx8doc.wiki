# Declaración de un dato

En una declaración de dato pueden manifestarse tres tipos diferentes de objetos:

* [Declaración de una variable](variable)

* [Declaración de un array (o tabla)](array)

* [Declaración de una estructura](struct)

En general, una variable almacenará un simple valor numérico, una tabla una lista de valores numéricos, mientras que una estructura almacenará una lista de registros de varios campos (como una lista de fichas con diversa información).

## Todos los datos se declaran con un nombre propio

A partir de ese momento, será el medio por el cual se acceda o se modifique la información que dicho dato contiene.

## Nota

En esta versión del lenguaje se han incluido diferentes [tipos de datos](tipos_de_datos), aunque continúan siendo válidas las declaraciones de datos de la versión anterior.

## Cada dato pertenecerá a un ámbito determinado

Según su declaración se haga dentro de la sección [global](global), [local](local) o [private](private).

* [Declaración de datos globales](global): Se puede acceder a sus datos desde cualquier punto del programa

* [Declaración de datos locales](local): Son aquellos que tienen todos los procesos (cada proceso tiene su propio valor en ellos)
  
* [Declaración de datos privados](private): Son los que pertenecen a un sólo proceso determinado.

---

Ver: [Sintaxis](sintaxis) - [Tipos de datos](tipos_de_datos)
