# Lista de funciones

SI VE ESTE SÍMBOLO ⚠️ SIGNIFICA QUE ESTA FUNCIÓN (O FUNCIONES) ESTÁN POR DESCRIBIR EN LA DOCUMENTACIÓN, PERO SE PUEDEN UTILIZAR.

---

El lenguaje de Gemix está diseñado de manera modular, las capacidades del lenguaje se han repartido entre unos archivos llamados [módulos o librerías](modulo), que son llamados internamente cada vez que se utiliza una [función](function) del mismo.

## Constantes del núcleo

Están dispuestas por su nombre y su valor numérico equivalente.

| Nombre                  |Valor equivalente|
|:------------------------|:---------------:|
|_max_process                           |0 |
|_extended_conditions                   |1 |
|_simple_conditions                     |2 |
|_case_sensitive                        |3 |
|_ignore_errors                         |4 |
|_free_sintax                           |5 |
|_no_check                              |6 |
|_no_strfix                             |7 |
|_no_optimization                       |8 |
|_no_range_check                        |9 |
|_no_id_check                           |10|
|_no_pointer_check                      |11|
|_no_fobject_check                      |12|
|_no_int_to_char_conversions            |13|
|_use_cstyle_matrix                     |14|
|_use_cstyle_operators                  |15|
|_use_cstyle_sizeof                     |16|
|_use_cstyle                            |17|
|_use_always_numeric2string_conversions |18|
|_gmxsystem_core                        |19|
|_gmxsystem_audio                       |20|
|_gmxsystem_graphics                    |21|
|                                       |  |
|gmxcore_legacy                         |1 |
|gmxcore_modern                         |2 |
|                                       |  |
|gmxgraphics_legacy                     |1 |
|gmxgraphics_modern                     |2 |

---

## Algoritmos

### [qsort()](qsort)

**INT** QSORT(**INT** nombre_estructura, **INT** nombre_campo, **INT** modo)

modo

| Valores    | Significado          |
|:----------:|:--------------------:|
|   0        | A-Z (menor a mayor) |
|   1        | Z-A (mayor a menor) |
|   2        | Aleatorio            |

## DBMS

:warning:

Sistema de gestión de bases de datos.

### Constantes de DBMS

| Nombre             |Valor equivalente|
|:-------------------|:---------------:|
|dbms_sqlite         |1    |
|                    |     |
|db_create           |1    |
|db_readonly         |2    |
|db_readwrite        |3    |
|                    |     |
|dbquery_type_int    |1    |
|dbquery_type_double |2    |
|dbquery_type_string |3    |
|                    |     |
|all_db              |0    |

### Funciones de DBMS

Funciones del sistema de gestión de bases de datos ordenado por tipo.

#### Manejo de bases de datos

Manejo de bases de datos.

##### [db_open()](db_open)

**INT** DB_OPEN(**STRING** db_nombre, **INT** db_administrador, **INT** modo)

db_administrador

| Nombre            |Valor equivalente|
|:------------------|:---------------:|
| dbms_sqlite       | 1               |

modo

| Nombre            |Valor equivalente|
|:------------------|:---------------:|
| db_create         | 1               |
| db_readonly       | 2               |
| db_readwrite      | 3               |

##### [db_query()](db_query)

**INT** DB_QUERY(**INT** db_id, **STRING** consulta, **INT** evaluación)

db_id

| Valor                                      |
|:-------------------------------------------|
| Valor retornado por la función db_open()   |

evaluación

| Valor | Equivalente | Significado          |
|:-----:|:-----------:|:---------------------|
| 0     | false       | No evaluar ahora (requiere llamar de forma manual a la función dbquery_evaluate(). Es requerido por algunas consultas).|
| 1     | true        | Evaluar ahora. Ejecuta las consultas inmediatamente. Muy útil para algunas consultas. |

##### [db_close()](db_close)

**INT** DB_CLOSE(**INT** db_id)

db_id

| Valor       | Equivalente | Significado          |
|:------------|:-----------:|:---------------------|
| all_db      | 0           | Todas las bases de datos |
| El valor retornado por la función db_open() |   |    |

#### Manejo de tablas en las bases de datos

##### [dbtable_new()](dbtable_new)

**INT** DBTABLE_NEW(**INT** db_id, **STRING** nombre_tabla)

db_id

| Valor                                      |
|:-------------------------------------------|
| Valor retornado por la función db_open()   |

##### [dbtable_add_field()](dbtable_add_field)

**INT** DBTABLE_ADD_FIELD(**INT** db_id, **STRING** nombre_tabla, **STRING** nombre_campo, **STRING** campo_tipo, **STRING** valor_por_defecto, **INT** no_nulo)

db_id

| Valor                                      |
|:-------------------------------------------|
| Valor retornado por la función db_open()   |

no_nulo

|Valor   | Significado     |
|:------:|:----------------|
| 0      | puede ser nulo  |
| 1      | debe ser nulo   |

##### [dbtable_insert_record()](dbtable_insert_record)

**INT** DBTABLE_INSERT_RECORD(**INT** db_id, **STRING** nombre_tabla, **STRING** campos, **STRING** valores_de_campos)

db_id

| Valor                                      |
|:-------------------------------------------|
| Valor retornado por la función db_open()   |
  
campos

| Valor                                       | Ejemplo            |
|:--------------------------------------------|:-------------------|
| Lista nombres_de_campos separados por comas | "Nombre, Apellido" |
|                                             |  ""                |

valores_de_campos

| Valor                           | Ejemplo               |
|:--------------------------------|:----------------------|
| Lista de valores_de_campos encerrados en ' ' y separados por comas | "'Gemix', 'Studio', '1.0'". Si los campos son "", la lista debe ser igual al número de campos que hay en la tabla. |

##### [dbtable_delete_record()](dbtable_delete_record)

**INT** DBTABLE_DELETE_RECORD(**INT** db_id, **STRING** nombre_tabla, **UINT32** regsitro)

db_id

| Valor                                      |
|:-------------------------------------------|
| Valor retornado por la función db_open()   |

registro

| Valor            | Equivalente   | Significado    |
|:-----------------|:-------------:|:---------------|
| all_table_record | 0             | Todo el registro de datos de la tabla |
|                  | 1             | Valor retornado por la función dbtable_get_numrecords() |

##### [dbtable_get_numrecords()](dbtable_get_numrecords)

**INT** DBTABLE_GET_NUMRECORDS(**INT** db_id, **STRING** nombre_tabla)

db_id

| Valor                                      |
|:-------------------------------------------|
| Valor retornado por la función db_open()   |

##### [dbtable_get_query()](dbtable_get_query)

**INT** DBTABLE_GET_QUERY(**INT** db_id, **STRING** nombre_tabla)

db_id

| Valor                                      |
|:-------------------------------------------|
| Valor retornado por la función db_open()   |

##### [dbtable_import()](dbtable_import)

**INT** DBTABLE_IMPORT(**INT** db_id, **STRING** nombre_tabla, **STRING** nombre_archivo, **STRING** símbolo_separador)

db_id

| Valor                                      |
|:-------------------------------------------|
| Valor retornado por la función db_open()   |

##### [dbtable_export()](dbtable_export)

**INT** DBTABLE_EXPORT(**INT** db_id, **STRING** nombre_tabla, **STRING** nombre_campo, **STRING** símbolo_separador)

db_id

| Valor                                      |
|:-------------------------------------------|
| Valor retornado por la función db_open()   |

##### [dbtable_delete()](dbtable_delete)

**INT** DBTABLE_DELETE(**INT** db_id, **STRING** nombre_tabla)

db_id

| Valor                                      |
|:-------------------------------------------|
| Valor retornado por la función db_open()   |

#### Manejo de consultas en las bases de datos

##### [dbquery_evaluate()](db_query_evaluate)

**INT** DBQUERY_EVALUATE(**INT** consulta_id)

consulta_id

db_id

| Valores                                    |
|:-------------------------------------------|
| Valor retornado por la función db_query() o la función dbtable_get_query() |

##### [dbquery_get_numfields()](dbquery_get_numfields)

**INT** DBQUERY_GET_NUMFIELDS(**INT** consulta_id)

db_id

| Valores                                    |
|:-------------------------------------------|
| Valor retornado por la función db_query() o la función dbtable_get_query() |

##### [dbquery_get_type()](dbquery_get_type)

**INT** DBQUERY_GET_TYPE(**INT** consulta_id, **INT** columna)

consulta_id

| Valores                                    |
|:-------------------------------------------|
| Valor retornado por la función db_query() o la función dbtable_get_query() |

columna

| Valores                                    |
|:-------------------------------------------|
| Desde 0 hasta el valor retornado por la función dbquery_get_numfields() - 1 |

##### [dbquery_get_value()](dbquery_get_value)

**INT** DBQUERY_GET_VALUE(**INT** consulta_id, **INT** columna, **INT32**  *valor)

**INT** DBQUERY_GET_VALUE(**INT** consulta_id, **INT** columna, **INT64**  *valor) _-> (overload 1)_

**INT** DBQUERY_GET_VALUE(**INT** consulta_id, **INT** column, **REAL64** *valor) _-> (overload 2)_

**INT** DBQUERY_GET_VALUE(**INT** consulta_id, **INT** columna, **STRING** *valor) _-> (overload 3)_

consulta_id

| Valores                                    |
|:-------------------------------------------|
| Valor retornado por la función db_query() o la función dbtable_get_query() |
  
columna

| Valores                                    |
|:-------------------------------------------|
| Desde 0 hasta el valor retornado por la función dbquery_get_numfields() - 1 |

## Memoria dinámica

:warning:

### Constantes para la memoria dinámica

| Nombre             |Valor equivalente| Significado |
|:-------------------|:---------------:|:------------|
| all_free           | 0               | Todo libre  |

### Funciones de memoria dinámica

Lista de funciones para el manejo de la memoria dinámica.

#### [encode()](encode)

**INT** ENCODE(**VOID** \*información, **INT** tamaño, **STRING** clave)

#### [free()](free)

**INT** FREE(**VOID** *manejador_de_memoria)

manejador_de_memoria

| Nombre             |Valor equivalente| Significado |
|:-------------------|:---------------:|:------------|
| all_free           | 0               | Todo libre  |
| manejador_de_memoria retornado por la función malloc() |    |    |

#### [malloc()](malloc)

**VOID** *MALLOC(**INT** elementos)

#### [memory_new()](memory_new)

**VOID** *MEMORY_NEW(**INT** tamaño)

#### [memory_clear()](memory_clear)

**INT** MEMORY_CLEAR(**VOID** \*objetivo, **UINT** tamaño)

#### [memory_compare()](memory_compare)

**INT** MEMORY_COMPARE(**VOID** *objetivo, **VOID** \*procedencia, **UINT** tamaño)

#### [memory_copy()](memory_copy)

**INT** MEMORY_COPY(**VOID** *destino, **VOID** \*procedencia, **UINT** tamaño)

#### [memory_copyto()](memory_copyto)

**INT** MEMORY_COPYTO(**VOID** \*destino, **VOID** \*procedencia, **INT** carácter, **UINT** tamaño)

#### [memory_find()](memory_find)

**VOID** *MEMORY_FIND(**VOID** \*destino, **VOID** \*procedencia, **UINT** tamaño)

#### [memory_move()](memory_move)

**INT** MEMORY_MOVE(**VOID** \*destino, **VOID** \*procedencia, **UINT** tamaño)

#### [memory_set()](memory_set)

**INT** MEMORY_SET(**BOOL**   \*destino, **BOOL** valor, **UINT** tamaño)

**INT** MEMORY_SET(**INT8** \*destino, **INT** valor, **UINT** tamaño) _-> (overload 1)_

**INT** MEMORY_SET(**INT16**  \*destino, **INT** valor, **UINT** tamaño) _-> (overload 2)_

**INT** MEMORY_SET(**INT32**  \*destino, **INT** valor, **UINT** tamaño) _-> (overload 3)_

**INT** MEMORY_SET(**INT64**  \*destino, **INT** valor, **UINT** tamaño) _-> (overload 4)_

**INT** MEMORY_SET(**UINT8**  \*destino, **UINT** valor, **UINT** tamaño) _-> (overload 5)_

**INT** MEMORY_SET(**UINT16** \*destino, **UINT** valor, **UINT** tamaño) _-> (overload 6)_

**INT** MEMORY_SET(**UINT32** \*destino, **UINT** valor, **UINT** tamaño) _-> (overload 7)_

**INT** MEMORY_SET(**UINT64** \*destino, **UINT** valor, **UINT** tamaño) _-> (overload 8)_

**INT** MEMORY_SET(**REAL32** \*destino, **REAL32** valor, **UINT** tamaño) _-> (overload 9)_

**INT** MEMORY_SET(**REAL64** *destino, **REAL64** valor, **UINT** tamaño) _-> (overload 10)_

**INT** MEMORY_SET(**VOID** \*destino, **INT** valor, **UINT** tamaño) _-> (overload 11)_

#### [memory_delete()](memory_delete)

**INT** MEMORY_DELETE(**VOID** *manejador_de_memoria)

manejador_de_memoria

| Valores                                    |
|:-------------------------------------------|
| manejador_de_memoria retornado por la función memory_new() |

#### [memory_free()](memory_free)

**INT** MEMORY_FREE()

#### [memory_system()](memory_system)

**INT** MEMORY_SYSTEM()

## Archivos

### Constantes para el manejo de archivos

| Nombre                  |Valor equivalente|
|:------------------------|:---------------:|
| _normal                 | 0     |
| _rdonly                 | 1     |
| _hidden                 | 2     |
| _system                 | 4     |
| ~~_volid~~              | ~~8~~ |
| _subdir                 | 16    |
| _arch                   | 32    |
| all_free                | 0     |
| byte_unit               | 1     |
| int_unit                | 4     |
| seek_cur                | 1     |
| seek_set                | 0     |
| seek_end                | 2     |

### Variables para el manejo de archivos
