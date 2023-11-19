# Lista de funciones

El lenguaje de Gemix está diseñado de manera modular, las capacidades del lenguaje se han repartido entre unos archivos llamados [módulos o librerías](modulo), que son llamados internamente cada vez que se utiliza una [función](function) del mismo.

## ![icono](imagenes/iconos/32/gemix.png) Constantes del núcleo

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

## ![icono](imagenes/iconos/32/algoritmo-flaticon.png) Algoritmos

### [qsort()](qsort)

**int** qsort(**int** nombre_estructura, **int** nombre_campo, **int** modo)

modo

| Valores    | Significado          |
|:----------:|:--------------------:|
|   0        | A-Z (menor a mayor) |
|   1        | Z-A (mayor a menor) |
|   2        | Aleatorio            |

## ![icono](imagenes/iconos/32/base_datos-flaticon.png) DBMS

Bases de datos.

### ![icono](imagenes/iconos/32/base_datos-flaticon.png) Constantes de DBMS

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

## ![icono](imagenes/iconos/32/base_datos-flaticon.png) Manejo de bases de datos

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

## ![icono](imagenes/iconos/32/base_datos-flaticon.png) Manejo de tablas en las bases de datos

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

## ![icono](imagenes/iconos/32/base_datos-flaticon.png) Manejo de consultas en las bases de datos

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

## ![icono](imagenes/iconos/32/memoria-flaticon.png) Memoria dinámica

### ![icono](imagenes/iconos/32/memoria-flaticon.png) Constantes para la memoria dinámica

| Nombre             |Valor equivalente| Significado |
|:-------------------|:---------------:|:------------|
| all_free           | 0               | Todo libre  |

## ![icono](imagenes/iconos/32/memoria-flaticon.png) Funciones de memoria dinámica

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

## ![icono](imagenes/iconos/32/carpeta-flaticon.png) Archivos

### ![icono](imagenes/iconos/32/carpeta-flaticon.png) Constantes para el manejo de archivos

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

### ![icono](imagenes/iconos/32/carpeta-flaticon.png) Variables para el manejo de archivos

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

## ![icono](imagenes/iconos/32/carpeta-flaticon.png) Funciones para el manejo de archivos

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

## ![icono](imagenes/iconos/32/carpeta-flaticon.png) Funciones de apertura y guardado de archivos

### [load()](load)

**int** load(**string** nombre_archivo, **void**  \*datos)

### [save()](save)

**int** save(**string** nombre_archivo, **void** \*datos, **int** sizeof(tamaño))

## ![icono](imagenes/iconos/32/carpeta-flaticon.png) Funciones de gestión de directorios, rutas y unidades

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

## ![icono](imagenes/iconos/32/carpeta-flaticon.png) Funciones de información de disco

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

## ![icono](imagenes/iconos/32/carpeta-flaticon.png) Funcniones para manejo de archivos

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

## ![icono](imagenes/iconos/32/carpeta-flaticon.png) Funciones de información de archivos y directorios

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

## Funciones para animaciones FLIC

### [fli_end()](fli_end)

**int** fli_end() *(solo modo heredado)*

**int** end_fli() *-> (alias de fli_end, solo modo heredado)*

### [fli_frame()](fli_frame)

**int** fli_frame() (solo modo heredado)

**int** frame_fli() *-> (alias de fli_frame, solo modo heredado)*

### [fli_reset()](fli_frame)

**int** fli_reset() *(solo modo heredado)*

**int** reset_fli() *-> (alias de fli_reset, solo modo heredado)*

### [fli_start()](fli_start)

**int** fli_start(**string** nombre_archivo, **int** x, **int** y) *(solo modo heredado)*

**int** start_fli(**string** nombre_archivo, **int** x, **int** y) *-> (alias de fli_start, solo modo heredado)*

## ![icono](imagenes/iconos/32/2d-flaticon.png) Gráficos 2D

### ![icono](imagenes/iconos/32/2d-flaticon.png) Constantes para el manejo de gráficos 2D

| Nombre            |Valor equivalente| Información |
|:------------------|:---------------:|:--------|
| all_drawing       | -1              |         |
| all_fpg           | -1              |         |
|all_image           | -1             |         |
| all_map           | -1              |         |
| asset_mode_map    | 0               |         |
| asset_mode_fnt    | 1               |         |
| c_screen          | 0               |         |
| img_format_map    | 1               |         |
| img_format_bmp    | 2               |         |
| img_format_jpeg   | 3               |         |
| img_format_pcx    | 4               |         |
| img_format_png    | 5               |         |
| img_format_tga    | 6               |         |
| m320x200          | 320200 | solo modo heredado |
| m320x240          | 320240 | solo modo heredado |
| m320x400          | 320400 | solo modo heredado |
| m360x240          | 360240 | solo modo heredado |
| m360x360          | 360360 | solo modo heredado |
| m376x282          | 376282 | solo modo heredado |
| m400x300          | 400300 | solo modo heredado |
| m512x384          | 512384 | solo modo heredado |
| m640x400          | 640400 | solo modo heredado |
| m640x480          | 640480 | solo modo heredado |
| m800x600          | 800600 | solo modo heredado |
| m848x480          | 848480 | solo modo heredado |
| m960x600          | 960600 | solo modo heredado |
| m1024x768         | 1024768 | solo modo heredado |
| m1152x864         | 1152864 | solo modo heredado |
| m1280x720         | 1280720 | solo modo heredado |
| m1280x768         | 1280768 | solo modo heredado |
| m1280x800         | 1280800 | solo modo heredado |
| m1280x960         | 1280960 | solo modo heredado |
| m1280x1024        | 12801024 | solo modo heredado |
| mode_8bits        | 8       | solo modo heredado |
| mode_16bits       | 16      | solo modo heredado |
| mode_32bits       | 32      | solo modo heredado |
| mode_window       | 1       |                    |
| mode_fullscreen   | 2       |                    |
| mode_donotcenterwindow | 4  |                    |
| mode_centerwindow     | 8   |                    |
| mode_donotcentermouse | 16  |                    |
| mode_centermouse      | 32  |                    |
| mode_donotfade        | 64  |                    |
| mode_fade             | 128 |                    |
| mode_buffercopy   | 1024    |                    |
| mode_bufferflip   | 2048    |                    |
| mode_donotwaitvsync | 4096  |                    |
| mode_waitvsync    | 8192    |                    |
| mode_rate_default | 0       |                    |
| mode_rate_60      | 60      |                    |
| mode_rate_70      | 70      |                    |
| mode_rate_75      | 75      |                    |
| mode_rate_100     | 100     |                    |
| mode_rate_150     | 150     |                    |
| mode_rate_200     | 200     |                    |
| renderer_driver   | 0       |                    |
| renderer_simd     | 1       |                    |
| renderer_driver_autodetect | -1 |                |
| renderer_driver_software   |  1 |  solo modo heredado |
| renderer_driver_simd       |  2 |  solo modo heredado |
| renderer_driver_opengl     |  1 |  solo modo moderno |
| renderer_driver_opengl_with_simd |  2  |  solo modo moderno |
| renderer_simd_autodetect   | -1 |                |
| renderer_simd_none         |  0 |                |
| renderer_simd_mmx          |  1 |                |
| graphicloading_for_hardwareusage | 1  |          |
| graphicloading_for_softwareusage | 2  |          |
| render_framebuffer_ground  | -1 |                |
| render_framebuffer_screen  | 0  |                |
| render_target_ground       | -1 |                |
| render_target_screen       | 0  |                |
| filter_scaletype           | 0  |                |
| filter_scanlinetype        | 1  |                |
| filter_scanlinepercent     | 2  |                |
| filter_scale_noscale       | 0  |                |
| filter_scale_nearest2x     | 1  |                |
| filter_scale_scale2x       | 2  |                |
| filter_scanline_noscanline | 0  |                |
| filter_scanline_1x         | 1  |                |
| filter_scanline_25percent  | 16 |                |
| filter_scanline_50percent  | 32 |                |
| filter_scanline_75percent  | 64 |                |
| filter_scanline_100percent | 128 |               |
| partial_dump               | 0   |               |
| complete_dump              | 1   |               |
| no_restore                 | -1  |               |
| partial_restore            | 0   |               |
| complete_restore           | 1   |               |
| g_wide                     | 0   | solo modo heredado |
| g_width                    | 0   |               |
| g_height                   | 1   |               |
| g_x_center                 | 2   |               |
| g_y_center                 | 3   |               |
| g_numcpoints               | 4   |               |
| g_alphachannel             | 5   |               |
| transform_anchor_cpoint0   | -1  |               |
| transform_anchor_topleft   | 0   |               |
| transform_anchor_topcenter | 1   |               |
| transform_anchor_topright  | 2   |               |
| transform_anchor_left      | 3   |               |
| transform_anchor_center    | 4   |               |
| transform_anchor_right     | 5   |               |
| transform_anchor_bottomleft | 6   |              |
| transform_anchor_bottomcenter | 7  |             |
| transform_anchor_bottomright | 8   |             |
| transform_flags_normal       | 0   |             |
| transform_flags_normal_hmirror  | 1  |           |
| transform_flags_normal_vmirror  | 2  |           |
| transform_flags_normal_hvmirror | 3  |           |
| transform_flags_transparency    | 4  |           |
| transform_flags_transparency_hmirror | 5   |     |
| transform_flags_transparency_vmirror | 6   |     |
| transform_flags_transparency_hvmirror| 7   |     |
| transform_flags_nokey           | 8  |           |
| transform_flags_nokey_hmirror   | 9  |           |
| transform_flags_nokey_vmirror   | 10 |           |
| transform_flags_nokey_hvmirror  | 11 |           |
| transform_order_hsr           | 0    |           |
| transform_order_hrs           | 1    |           |
| transform_order_shr           | 2    |           |
| transform_order_srh           | 3    |           |
| transform_order_rhs           | 4    |           |
| transform_order_rsh           | 5    |             |
| fx_solid                      | 0    |             |
| fx_alphacomposite_src         | 1    |             |
| fx_alphacomposite_dst         | 2    |             |
| fx_alphacomposite_srcover     | 3    |             |
| fx_alphacomposite_dstover     | 4    |             |
| fx_alphacomposite_srcin       | 5    |             |
| fx_alphacomposite_dstin       | 6    |             |
| fx_alphacomposite_srcout      | 7    |             |
| fx_alphacomposite_dstout      | 8    |             |
| fx_alphacomposite_srcatop     | 9    |             |
| fx_alphacomposite_dstatop     | 10   |             |
| fx_alphacomposite_clear       | 11   |             |
| fx_alphacomposite_xor         | 12   |             |
| fx_blend_add                  | 13   | solo funciona en **16/32bits** |
| fx_blend_subtract             | 14   | solo funciona en **16/32bits** |
| fx_blend_multiply             | 15   | solo funciona en **16/32bits** |
| fx_blend_average              | 16   | solo funciona en **16/32bits** |
| fx_blend_screen               | 17   | solo funciona en **16/32bits** |
| fx_blend_r                    | 18   | solo funciona en **16/32bits** |
| fx_blend_g                    | 19   | solo funciona en **16/32bits** |
| fx_blend_b                    | 20   | solo funciona en **16/32bits** |
| fx_blend_rg                   | 21   | solo funciona en **16/32bits** |
| fx_blend_rb                   | 22   | solo funciona en **16/32bits** |
| fx_blend_gb                   | 23   | solo funciona en **16/32bits** |
| fx_blend_lighten              | 24   | solo funciona en **16/32bits**, solo modo moderno -por ahora |
| fx_blend_darken               | 25   | solo funciona en **16/32bits**, solo modo moderno -por ahora |
| fx_blend_lightercolor         | 26   | solo funciona en **16/32bits**, solo modo moderno -por ahora |
| fx_blend_darkercolor          | 27   | solo funciona en **16/32bits**, solo modo moderno -por ahora |
| fx_blend_colordodge           | 28   | solo funciona en **16/32bits**, solo modo moderno -por ahora |
| fx_blend_colorburn            | 29   | solo funciona en **16/32bits**, solo modo moderno -por ahora |
| fx_blend_overlay              | 30   | solo funciona en **16/32bits**, solo modo moderno -por ahora |
| fx_blend_softlight            | 31   | solo funciona en **16/32bits**, solo modo moderno -por ahora |
| fx_blend_hardlight            | 32   | solo funciona en **16/32bits**, solo modo moderno -por ahora |
| fx_blend_linearlight          | 33   | solo funciona en **16/32bits**, solo modo moderno -por ahora |
| fx_blend_vividlight           | 34   | solo funciona en **16/32bits**, solo modo moderno -por ahora |
| fx_blend_pinlight             | 35   | solo funciona en **16/32bits**, solo modo moderno -por ahora |
| fx_blend_hardmix              | 36   | solo funciona en **16/32bits**, solo modo moderno -por ahora |
| fx_blend_difference           | 37   | solo funciona en **16/32bits**, solo modo moderno -por ahora |
| fx_blend_negation             | 38   | solo funciona en **16/32bits**, solo modo moderno -por ahora |
| fx_blend_exclusion            | 39   | solo funciona en **16/32bits**, solo modo moderno -por ahora |
| fx_blend_reflect              | 40   | solo funciona en **16/32bits**, solo modo moderno -por ahora |
| fx_blend_glow                 | 41   | solo funciona en **16/32bits**, solo modo moderno -por ahora |
| fx_blend_phoenix              | 42   | solo funciona en **16/32bits**, solo modo moderno -por ahora |
| fx_blend_hue                  | 43   | solo funciona en **16/32bits**, solo modo moderno -por ahora |
| fx_blend_saturation           | 44   | solo funciona en **16/32bits**, solo modo moderno -por ahora |
| fx_blend_color                | 45   | solo funciona en **16/32bits**, solo modo moderno -por ahora |
| fx_blend_luminosity           | 46   | solo funciona en **16/32bits**, solo modo moderno -por ahora |
| fx_invert                     | 1001 | solo funciona en **16/32bits** |
| fx_invert_r                   | 1002 | solo funciona en **16/32bits** |
| fx_invert_g                   | 1003 | solo funciona en **16/32bits** |
| fx_invert_b                   | 1004 | solo funciona en **16/32bits** |
| fx_invert_rg                  | 1005 | solo funciona en **16/32bits** |
| fx_invert_rb                  | 1006 | solo funciona en **16/32bits** |
| fx_invert_gb                  | 1007 | solo funciona en **16/32bits** |
| fx_grayscale                  | 1008 | solo funciona en **16/32bits** |
| fx_greyscale                  | 1008 | solo funciona en **16/32bits** nombre en Reino Unido |
| fx_scale_r                    | 1009 | solo funciona en **16/32bits** |
| fx_scale_g                    | 1010 | solo funciona en **16/32bits** |
| fx_scale_b                    | 1011 | solo funciona en **16/32bits** |
| fx_scale_rg                   | 1012 | solo funciona en **16/32bits** |
| fx_scale_rb                   | 1013 | solo funciona en **16/32bits** |
| fx_scale_gb                   | 1014 | solo funciona en **16/32bits** |
| fx_advanced                   | 0x3fffffff | solo funciona en **16/32bits** |
| fx_advanced_tint              | 0    | solo funciona en **16/32bits** |

## ![icono](imagenes/iconos/32/2d-flaticon.png) Typedefs para el manejo de gráficos 2d

Define nombres alternativos de tipos existentes.

### type fx_advancedtype_tint

* **int** mode = fx_advanced_tint;
* **uint32** color = 0;
* **int32** intensity = 128;

end

### type render_surface

* **int** asset_mode = asset_mode_map;
* **int** file = 0;
* **int**  graph = render_framebuffer_screen;
* **int** \*xgraph = null;
  
end

### type render_entity_asset

* **render_surface** source;
* **render_surface** target;

end

### type render_primitive_asset

* **render_surface** target;

end

### type render_visibility

* **int** ctype = c_screen;
* **int** cnumber = 0;
* **int** region = 0;
* **int** visible = 1;

end

### type render_entity_transform_config

* **int** anchor = transform_anchor_cpoint0;
* **int** flags = transform_flags_normal;
* **int** order = transform_order_hsr;
* **int** resolution = 0;
* **int** tiled = 0;
* **int** block_enabled = 0;

end

### type render_entity_transform

* **render_entity_transform_config** config;
* **region3d** block; *(iregion3d en modo heredado)*
* **vec4** position = 0, 0, 0, 0; *(ivec4 en modo heredado)*
* **vec4** rotation = 0, 0, 0, 0; *(ivec4 en modo heredado)*
* **vec4** scale = 100, 100, 100, 100; *(ivec4 en modo heredado)*
* **vec4** shear = 0, 0, 0, 0; *(ivec4 en modo heredado)*

end

### type render_primitive_transform

* **vec3** position = 0, 0, 0; *(ivec3 en modo heredado)*

end

### type render_fx

* **int** mode = fx_solid;
* **void** *fxref = null;
* **int** alpha = 255;
* **int** filter = 0;

end

### type render_entity

* **render_entity_asset** asset;
* **render_visibility** visibility;
* **render_entity_transform** transform;
* **render_fx** fx;

end

### type render_primitive

* **render_primitive_asset** asset;
* **render_visibility** visibility;
* **render_primitive_transform** transform;
* **render_fx** fx;

end

### ![icono](imagenes/iconos/32/2d-flaticon.png) Variables para el manejo de gráficos 2D

**int** dump_type (= 1)

**int** restore_type (= 1)

**int** fading (= 0)

**int** num_video_modes (= 0)

**int** num_video_bits (= 0)

**int** num_video_rates (= 0)

**int** vsync (= 0)

**int** draw_z *(solo modo heredado, alias de draws.transform.position.z)*

render_primitive draws *(draws.transform.position.z está definido como -255 por defecto)*

#### struct video_modes[64]

* **int** wide (= 0) *(solo modo heredado)*
* **int** width (= 0)
* **int** height (= 0)
* **int** mode (= 0)

end

#### struct video_bits[3]

**Nota**:(solo modo heredado)

* **int** bpp (= 0)

end

#### struct video_rates[32]

* **int** rate (= 0)

end

#### render_entity render

* local
  * **fx.mode**: en 8bits solo funciona desde fx_solid hasta fx_alphacomposite_xor
  * **fx.alpha**: solo funciona en 16/32bits
  * **fx.filter**: solo funciona en 32bits modo moderno por el momento.

**int** ctype (= 0) *-> (campo de "render.visibility", local)*

**int** cnumber (= 0) *-> (campo de "render.visibility", local)*

## ![icono](imagenes/iconos/32/2d-flaticon.png) Funciones para manejo de recursos 2D

### [graphicloader_get_behaviour()](graphicloader_get_behaviour)

**int** graphicloader_get_behaviour

**Nota**: (solo modo moderno)

### [graphicloader_set_behaviour()](graphicloader_set_behaviour)

**int** graphicloader_set_behaviour(**int** comportamiento)

**Nota**:(solo modo moderno)

comportamiento

|Valor          | Equivalente | Significado        |
|:-------------:|:------------|:-------------------|
| graphicloading_for_hardwareusage | 1   |         |
| graphicloading_for_softwareusage | 2   |         |

## ![icono](imagenes/iconos/32/2d-flaticon.png) ![icono](imagenes/iconos/32/fpg_editor.png) Funciones para manejo de recursos fpg
