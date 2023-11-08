# Declaración de un dato

En una declaración de dato pueden manifestarse tres tipos diferentes de objetos:

  [<Declaración de una variable>](declaracion_de_una_variable)

  [<Declaración de una tabla>](declaracion_de_una_tabla)

  [<Declaración de una estructura>](declaracion_de_una_estructura)

En general, una variable almacenará un simple valor numérico, una tabla una lista de valores numéricos, mientras que una estructura almacenará una lista de registros de varios campos (como una lista de fichas con diversa información).

Todos los datos se declaran con un nombre propio que, a partir de ese momento, será el medio por el cual se acceda o se modifique la información que dicho dato contiene.

Nota: En esta versión del lenguaje se han incluido diferentes [tipos de datos](tipos_de_datos), aunque continúan siendo válidas las declaraciones de datos de la versión anterior.

Cada dato pertenecerá a un ámbito determinado, según su declaración se haga dentro de la sección [GLOBAL](declaracion_de_globales), [LOCAL](declaracion_de_locales) o [PRIVATE](declaracion_de_privados)..

  [<Declaración de datos globales>](declaracion_de_globales)
  [<Declaración de datos locales>](declaracion_de_locales)
  [<Declaración de datos privados>](declaracion_de_privados)

A los datos globales se puede acceder desde cualquier punto del programa; los locales son aquellos que tienen todos los procesos (cada proceso tiene su propio valor en ellos) mientras que los privados son los que pertenecen a un sólo proceso determinado.
Ver: [Sintaxis](sintaxis) - [Tipos de datos](tipos_de_datos)