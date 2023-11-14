# Lista de funciones

## NOTA

Si ves este símbolo ⚠️ significa que: ESTA FUNCIÓN O FUNCIONES ESTÁN POR DESCRIBIR EN LA DOCUMENTACIÓN, PERO SE PUEDEN UTILIZAR SIN NINGÚN PROBLEMA.

---

El leguaje de Gemix está diseñado de manera modular, las capacidades del lenguaje se han repartido entre unos archivos llamados [módulos o librerías](modulo), que son llamados internamente cada vez que se utiliza una [función](function) del módulo del que forman parte.

A continuación se muestran las [funciones](funcion) ordenadas por categorías.

# Algoritmos

### [qsort()](qsort)

**INT** QSORT(**INT** nombre_estructura, **INT** nombre_campo, **INT** modo)

* MODO valores:
  * 0 \= A-Z
  * 1 \= Z-A
  * 2 \= random

# DBMS

:warning:

**Sistema de gestión de bases de datos.**

### [db_open()](db_open)

**INT** DB_OPEN(**STRING** db_nombre, **INT** db_administrador, **INT** modo)

* DB_ADMINISTRADOR valores:
  * dbms_sqlite	(1)

* MODO valores:
  * db_create	(1)
  * db_readonly	(2)
  * db_readwrite	(3)
