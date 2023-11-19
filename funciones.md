# Lista de funciones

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

## Algoritmos

### [qsort()](qsort)

**int** qsort(**int** nombre_estructura, **int** nombre_campo, **int** modo)

modo

| Valores    | Significado          |
|:----------:|:--------------------:|
|   0        | A-Z (menor a mayor) |
|   1        | Z-A (mayor a menor) |
|   2        | Aleatorio            |

## DBMS

Bases de datos.

### Constantes de DBMS

Constantes de gestión de bases de datos.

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

## Manejo de bases de datos

### [db_open()](db_open)

**int** db_open(**string** db_nombre, **int** db_administrador, **int** modo)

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

### [db_query()](db_query)

**int** db_query(**int** db_id, **string** consulta, **int** evaluación)

db_id

| Valor                                      |
|:-------------------------------------------|
| Valor retornado por la función db_open()   |

evaluación

| Valor | Equivalente | Significado          |
|:-----:|:-----------:|:---------------------|
| 0     | false       | No evaluar ahora (requiere llamar de forma manual a la función dbquery_evaluate(). Es requerido por algunas consultas).|
| 1     | true        | Evaluar ahora. Ejecuta las consultas inmediatamente. Muy útil para algunas consultas. |

### [db_close()](db_close)

**int** db_close(**int** db_id)

db_id

| Valor       | Equivalente | Significado          |
|:------------|:-----------:|:---------------------|
| all_db      | 0           | Todas las bases de datos |
| El valor retornado por la función db_open() |   |    |

## Manejo de tablas en las bases de datos

### [dbtable_new()](dbtable_new)

**int** dbtable_new(**int** db_id, **string** nombre_tabla)

db_id

| Valor                                      |
|:-------------------------------------------|
| Valor retornado por la función db_open()   |

### [dbtable_add_field()](dbtable_add_field)

**int** dbtable_add_field(**int** db_id, **string** nombre_tabla, **string** nombre_campo, **string** campo_tipo, **string** valor_por_defecto, **int** no_nulo)

db_id

| Valor                                      |
|:-------------------------------------------|
| Valor retornado por la función db_open()   |

no_nulo

|Valor   | Significado     |
|:------:|:----------------|
| 0      | puede ser nulo  |
| 1      | debe ser nulo   |

### [dbtable_insert_record()](dbtable_insert_record)

**int** dbtable_insert_record(**int** db_id, **string** nombre_tabla, **string** campos, **string** valores_de_campos)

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

### [dbtable_delete_record()](dbtable_delete_record)

**int** dbtable_delete_record(**int** db_id, **string** nombre_tabla, **uint32** regsitro)

db_id

| Valor                                      |
|:-------------------------------------------|
| Valor retornado por la función db_open()   |

registro

| Valor            | Equivalente   | Significado    |
|:-----------------|:-------------:|:---------------|
| all_table_record | 0             | Todo el registro de datos de la tabla |
|                  | 1             | Valor retornado por la función dbtable_get_numrecords() |

### [dbtable_get_numrecords()](dbtable_get_numrecords)

**int** dbtable_get_numrecords(**int** db_id, **string** nombre_tabla)

db_id

| Valor                                      |
|:-------------------------------------------|
| Valor retornado por la función db_open()   |

### [dbtable_get_query()](dbtable_get_query)

**int** dbtable_get_query(**int** db_id, **string** nombre_tabla)

db_id

| Valor                                      |
|:-------------------------------------------|
| Valor retornado por la función db_open()   |

### [dbtable_import()](dbtable_import)

**int** dbtable_import(**int** db_id, **string** nombre_tabla, **string** nombre_archivo, **string** símbolo_separador)

db_id

| Valor                                      |
|:-------------------------------------------|
| Valor retornado por la función db_open()   |

### [dbtable_export()](dbtable_export)

**int** dbtable_export(**int** db_id, **string** nombre_tabla, **string** nombre_campo, **string** símbolo_separador)

db_id

| Valor                                      |
|:-------------------------------------------|
| Valor retornado por la función db_open()   |

### [dbtable_delete()](dbtable_delete)

**int** dbtable_delete(**int** db_id, **string** nombre_tabla)

db_id

| Valor                                      |
|:-------------------------------------------|
| Valor retornado por la función db_open()   |

## Manejo de consultas en las bases de datos

### [dbquery_evaluate()](db_query_evaluate)

**int** dbquery_evaluate(**int** consulta_id)

consulta_id

db_id

| Valores                                    |
|:-------------------------------------------|
| Valor retornado por la función db_query() o la función dbtable_get_query() |

### [dbquery_get_numfields()](dbquery_get_numfields)

**int** dbquery_get_numfields(**int** consulta_id)

db_id

| Valores                                    |
|:-------------------------------------------|
| Valor retornado por la función db_query() o la función dbtable_get_query() |

### [dbquery_get_type()](dbquery_get_type)

**int** dbquery_get_type(**int** consulta_id, **int** columna)

consulta_id

| Valores                                    |
|:-------------------------------------------|
| Valor retornado por la función db_query() o la función dbtable_get_query() |

columna

| Valores                                    |
|:-------------------------------------------|
| Desde 0 hasta el valor retornado por la función dbquery_get_numfields() - 1 |

### [dbquery_get_value()](dbquery_get_value)

**int** dbquery_get_value(**int** consulta_id, **int** columna, **int32***valor)

**int** dbquery_get_value(**int** consulta_id, **int** columna, **int64***valor) _-> (overload 1)_

**int** dbquery_get_value(**int** consulta_id, **int** columna, **real64** *valor) _-> (overload 2)_

**int** dbquery_get_value(**int** consulta_id, **int** columna, **string** *valor) _-> (overload 3)_

consulta_id

| Valores                                    |
|:-------------------------------------------|
| Valor retornado por la función db_query() o la función dbtable_get_query() |
  
columna

| Valores                                    |
|:-------------------------------------------|
| Desde 0 hasta el valor retornado por la función dbquery_get_numfields() - 1 |

## Memoria dinámica

### Constantes para la memoria dinámica

| Nombre             |Valor equivalente| Significado |
|:-------------------|:---------------:|:------------|
| all_free           | 0               | Todo libre  |

## Funciones de memoria dinámica

Lista de funciones para el manejo de la memoria dinámica.

### [encode()](encode)

**int** encode(**void** \*información, **int** tamaño, **string** clave)

### [free()](free)

**int** free(**void** *manejador_de_memoria)

manejador_de_memoria

| Nombre             |Valor equivalente| Significado |
|:-------------------|:---------------:|:------------|
| all_free           | 0               | Todo libre  |
| manejador_de_memoria retornado por la función malloc() |    |    |

### [malloc()](malloc)

**void** \*malloc(**int** elementos)

### [memory_new()](memory_new)

**void** \*memory_new(**int** tamaño)

### [memory_clear()](memory_clear)

**int** memory_clear(**void** \*objetivo, **uint** tamaño)

### [memory_compare()](memory_compare)

**int** memory_compare(**void** *objetivo, **void** \*procedencia, **uint** tamaño)

### [memory_copy()](memory_copy)

**int** memory_copy(**void** *destino, **void** \*procedencia, **uint** tamaño)

### [memory_copyto()](memory_copyto)

**int** memory_copyto(**void** \*destino, **void** \*procedencia, **int** carácter, **uint** tamaño)

### [memory_find()](memory_find)

**void** \*memory_find(**void** \*destino, **void** \*procedencia, **uint** tamaño)

### [memory_move()](memory_move)

**int** memory_move(**void** \*destino, **void** \*procedencia, **uint** tamaño)

### [memory_set()](memory_set)

**int** memory_set(**bool**   \*destino, **bool** valor, **uint** tamaño)

**int** memory_set(**int8** \*destino, **int** valor, **uint** tamaño) _-> (overload 1)_

**int** memory_set(**int16**  \*destino, **int** valor, **uint** tamaño) _-> (overload 2)_

**int** memory_set(**int32**  \*destino, **int** valor, **uint** tamaño) _-> (overload 3)_

**int** memory_set(**int64**  \*destino, **int** valor, **uint** tamaño) _-> (overload 4)_

**int** memory_set(**uint8**  \*destino, **uint** valor, **uint** tamaño) _-> (overload 5)_

**int** memory_set(**uint16** \*destino, **uint** valor, **uint** tamaño) _-> (overload 6)_

**int** memory_set(**uint32** \*destino, **uint** valor, **uint** tamaño) _-> (overload 7)_

**int** memory_set(**uint64** \*destino, **uint** valor, **uint** tamaño) _-> (overload 8)_

**int** memory_set(**real32** \*destino, **real32** valor, **uint** tamaño) _-> (overload 9)_

**int** memory_set(**real64** *destino, **real64** valor, **uint** tamaño) _-> (overload 10)_

**int** memory_set(**void** \*destino, **int** valor, **uint** tamaño) _-> (overload 11)_

### [memory_delete()](memory_delete)

**int** memory_delete(**void** \*manejador_de_memoria)

manejador_de_memoria

| Valores                                    |
|:-------------------------------------------|
| manejador_de_memoria retornado por la función memory_new() |

### [memory_free()](memory_free)

**int** memory_free()

### [memory_system()](memory_system)

**int** memory_system()

## Archivos

### Constantes para el manejo de archivos

| Nombre                  |Valor equivalente|
|:------------------------|:---------------:|
| _normal                 | 0     |
| _rdonly                 | 1     |
| _hidden                 | 2     |
| _system                 | 4     |
| _volid (obsoleta)       | 8 (obsoleta) |
| _subdir                 | 16    |
| _arch                   | 32    |
| all_free                | 0     |
| byte_unit               | 1     |
| int_unit                | 4     |
| seek_cur                | 1     |
| seek_set                | 0     |
| seek_end                | 2     |

### Variables para el manejo de archivos

| Nombre | Valores | Equivalente|
|:-------|:--------|:-----------|
| **int** unit_size | = 4 |     |
|        | byte_unit| 1         |
|        | int_unit | 4         |

```gemix
struct dirinfo
   int files (= 0)
   string **name (= nulo)
end
```

```gemix
struct fileinfo* *
    string fullpath[1024] (= NULL)
    drive                 (= 0)
    string dir[255]       (= NULL)
    string name[255]      (= NULL)
    string ext[255]       (= NULL)
    int size              (= 0)
    int day               (= 0)
    int month             (= 0)
    int year              (= 0)
    int hour              (= 0)
    int min               (= 0)
    int sec               (= 0)
    int attrib            (= 0)
end
```

## Funciones para el manejo de archivos

### [fclose()](fclose)

**int** fclose(**int** id_archivo)

id_archivo

|Valor          | Significado           |
|:-------------:|:----------------------|
| all file      | 0                     |
| id_archivo retornado por la función fopen() |      |

### [feof()](feof)

**int** feof(**int** id_archivo)

### [flenght()](flenght)

**int** flength(**int** id_archivo)

### [filelenght()](filelenght)

**int** filelength(**int** id_archivo) *-> (alias de flength)*

### [flush()](flush)

**int** flush()

## [fopen()](fopen)

**int** fopen(**string** nombre_archivo, **string** modo)
**int** fopen(**string** nombre_archivo, **string** modo, **string** modo_de_apertura) *-> (overload 1)*
**int** fopen(**string** nombre_archivo, **string** modo, **string** modo_de_apertura, **string** contraseña) *-> (overload 2)*

modo

|Valor   | Significado                                    |
|:------:|:-----------------------------------------------|
| "a"    | Abrir para añadir escritura                    |
| "a+"   | Abrir para añadir lectura/escritura            |
| "az"   | Abrir para añadir lectura/escritura comprimida |
| "a+z"  | Abrir para añadir lectura/escritura comprimida |
| "r"    | Abrir para lectura                             |
| "rz"   | Abrir para lectura comprimida                  |
| "r+"   | Abrir para lectura/escritura                   |
| "r+z"  | Abrir para lectura/escritura comprimida        |
| "w"    | Abrir para escritura                           |
| "wz"   | Abrir para escritura comprimida                |
| "w+"   | Abrir para lectura/escritura                   |
| "w+"   | Abrir para lectura/escritura comprimida        |

modo_de_apertura

|Valor   | Significado                                    |
|:------:|:-----------------------------------------------|
| "t"    | Abrir en modo texto                            |
| "b"    | Abrir en modo binario (activado por defecto)   |

### [fread()](fread)

**int** fread(**void** \*data, **int** tamaño, **int** id_archivo)

### [fseek()](fseek)

**int** fseek(**int** id_archivo, **int** posición, **int** modo)

modo

|Valor          | Equivalente | Significado        |
|:-------------:|:------------|:-------------------|
| seek_set      | 0           | Buscar conjunto    |
| seek_cur      | 1           | Buscar cursor      |
| seek_end      | 2           | Buscar final       |

### [ftell()](ftell)

**int** ftell(**int** id_archivo)

### [fwrite()](fwrite)

**int** fwrite(**void** \*datos, **int** tamaño, **int** id_archivo)

### [fgetc()](fgetc)

**int** fgetc(**int** id_archivo)

### [fgethandle()](fgethandle)

**int** fgethandle(**int** id_archivo)

### [fgets()](fgets)

**string** fgets(**string** texto, **int** id_archivo)

### [fputc()](fputc)

**int** fputc(**int** carácter, **int** id_archivo)

### [fputs()](fputs)

**string** fputs(**string** texto, **int** id_archivo)

## Funciones de apertura y guardado de archivos

### [load()](load)

**int** load(**string** nombre_archivo, **void**  \*datos)

### [save()](save)

**int** save(**string** nombre_archivo, **void** \*datos, **int** sizeof(tamaño))

## Funciones de gestión de directorios, rutas y unidades

### [chdir()](chdir)

**int** chdir(**string** nombre)

### [getdrive()](getdrive) ![Icono](imagenes/iconos/16/windows-flaticon.png)

**int** getdrive()

### [getcwd()](getcwd)

**string** getcwd(**string** ruta)

### [getwpath()](getwpath)

**string** getwpath()

### [mkdir()](mkdir)

**int** mkdir(**string** nombre)

### [remove()](remove)

**int** remove(**string** nombre)

### [rmdir()](rmdir)

**int** rmdir(**string** nombre)

### [setdrive()](setdrive) ![Icono](imagenes/iconos/16/windows-flaticon.png)

**int** setdrive(**int** letra_unidad)

letra_unidad

|Valor          | Equivalente |
|:-------------:|:------------|
| 1             | a           |
| 2             | b           |
| 3             | c           |
| ...           | ...         |

## Funciones de información de disco

### [disk_free()](disk_free)

**int** disk_free(**int** letra_unidad) (solo funciona en windows)

letra_unidad

|Valor          | Equivalente |
|:-------------:|:------------|
| 1             | a           |
| 2             | b           |
| 3             | c           |
| ...           | ...         |

**int** disk_size(**int** letra_unidad) (solo funciona en windows)

letra_unidad

|Valor          | Equivalente |
|:-------------:|:------------|
| 1             | a           |
| 2             | b           |
| 3             | c           |
| ...           | ...         |

## Funcniones para manejo de archivos

### [file_compress()](file_compress)

**int** file_compress(**string** nombre_archivo)
**int** compress_file(**string** nombre_archivo) -> (alias de file_compress)

### [file_decode()](file_decode)

**int** file_decode(**string** nombre_archivo, **string** clave)
**int** decode_file(**string** nombre_archivo, **string** clave) *-> (alias de file_decode)*

### [file_encode()](file_encode)

**int** file_encode(**string** nombre_archivo, **string** clave)
**int** encode_file(**string** nombre_archivo, **string** clave) *-> (alias de file_encode)*

### [file_exists()](file_exists)

**int** file_exists(**string** nombre_archivo)

### [file_uncompress()](file_uncompress)

**int** file_uncompress(**string** nombre_archivo)
**int** uncompress_file(**string** nombre_archivo) *-> (alias de file_uncompress)*

## Funciones de información de archivos y directorios

### [get_dirinfo](get_dirinfo)

**int** get_dirinfo(**string** mascara_directorio, **int** atributos)

Llame a esta función para actualizar la estructura dirinfo.

atributos

|Valor          | Equivalente | Significado        |
|:-------------:|:------------|:-------------------|
| _normal       | 0           | Normal             |
| _hidden       | 2           | Oculto             |
| _system       | 4           | De sistema         |
| _volid        | 8           | Volumen de disco   |
| _subdir       | 16          | Subdirectorio      |

### [get_fileinfo()](get_fileinfo)

**int** get_fileinfo(**string** nombre_archivo)

Llame a esta función para actualizar la estructura dirinfo
