# Lista de funciones

El lenguaje de Gemix está diseñado de manera modular, las capacidades del lenguaje se han repartido entre unos archivos llamados [módulos o librerías](modulo), que son llamados internamente cada vez que se utiliza una [función](function) del mismo.

## ![icono](imagenes/iconos/32/gemix.png) Constantes del núcleo

Están dispuestas por su nombre y su valor numérico equivalente.

_max_process (0)

_extended_conditions (1)

_simple_conditions (2)

_case_sensitive (3)

_ignore_errors (4)

_free_sintax (5)

_no_check (6)

_no_strfix (7)

_no_optimization (8)

_no_range_check (9)

_no_id_check (10)

_no_pointer_check (11)

_no_fobject_check (12)

_no_int_to_char_conversions (13)

_use_cstyle_matrix (14)

_use_cstyle_operators (15)

_use_cstyle_sizeof (16)

_use_cstyle (17)

_use_always_numeric2string_conversions (18)

_gmxsystem_core (19)

_gmxsystem_audio (20)

_gmxsystem_graphics  (21)

gmxcore_legacy (1)

gmxcore_modern (2)

gmxgraphics_legacy (1)

gmxgraphics_modern (2)

## ![icono](imagenes/iconos/32/algoritmo-flaticon.png) Algoritmos

Los datos están dispuestos por su valor numérico y su explicación.

### ![icono](imagenes/iconos/16/algoritmo-flaticon.png) [qsort()](qsort)

Ordena o desordena una estructura de datos.

**int** qsort(**int** nombre_estructura, **int** nombre_campo, **int** modo)

modo

* (0) A-Z (menor a mayor)
* (1) Z-A (mayor a menor)
* (2) Aleatorio

## ![icono](imagenes/iconos/32/db-flaticon.png) DBMS

Bases de datos.

### ![icono](imagenes/iconos/32/db-flaticon.png) Constantes de DBMS

Constantes de gestión de bases de datos. Están dispuestas por su nombre y su valor equivalente.

* dbms_sqlite (1)
* db_create (1)
* db_readonly (2)
* db_readwrite (3)
* dbquery_type_int (1)
* dbquery_type_double (2)
* dbquery_type_string (3)

* all_db (0)

## ![icono](imagenes/iconos/32/db-flaticon.png) Manejo de bases de datos

Los datos están dispuestos por su nombre y su valor numérico equivalente.

### ![icono](imagenes/iconos/16/db-flaticon.png) [db_open()](db_open)

Abre o crea una base de datos.

**int** db_open(**string** db_nombre, **int** db_administrador, **int** modo)

db_administrador

* dbms_sqlite (1)

modo

* db_create (1)
  * crear
* db_readonly (2)
  * solo lectura
* db_readwrite (3)
  * lectura y escritura

### ![icono](imagenes/iconos/16/db-flaticon.png) [db_query()](db_query)

Consulta la existencia de una cadena de texto en la base de datos dada.

**int** db_query(**int** db_id, **string** consulta, **int** evaluación)

db_id

* valor retornado por la función db_open()

evaluación

* (0) (false)
  * No evaluar ahora. Requiere llamar de forma manual a la función dbquery_evaluate(). Es requerido por algunas consultas.
* (1) (true)
  * Evaluar ahora. Ejecuta las consultas inmediatamente. Muy útil para algunas consultas.

### ![icono](imagenes/iconos/16/db-flaticon.png) [db_close()](db_close)

Cierra la base de datos dada (o todas).

**int** db_close(**int** db_id)

db_id

* all_db (0)
  * Todas las bases de datos
* el valor retornado por la función db_open()

## ![icono](imagenes/iconos/32/db-flaticon.png) Manejo de tablas en las bases de datos

### ![icono](imagenes/iconos/16/db-flaticon.png) [dbtable_new()](dbtable_new)

Crea una nueva tabla en una base de datos dada.

**int** dbtable_new(**int** db_id, **string** nombre_tabla)

db_id

* valor retornado por la función db_open()

### ![icono](imagenes/iconos/16/db-flaticon.png) [dbtable_add_field()](dbtable_add_field)

Añade un nuevo campo a una tabla  existente.

**int** dbtable_add_field(**int** db_id, **string** nombre_tabla, **string** nombre_campo, **string** campo_tipo, **string** valor_por_defecto, **int** no_nulo)

db_id

* valor retornado por la función db_open()

no_nulo

* (0)
  * puede ser nulo  
* (1)
  * debe ser nulo

### ![icono](imagenes/iconos/16/db-flaticon.png) [dbtable_insert_record()](dbtable_insert_record)

Añade un nuevo registro en una tabla de una base de datos dada.

**int** dbtable_insert_record(**int** db_id, **string** nombre_tabla, **string** campos, **string** valores_de_campos)

db_id

* valor retornado por la función db_open()
  
campos

* lista nombres_de_campos separados por comas.
  * "Nombre, Apellido"
  * ""

valores_de_campos

* lista de valores_de_campos encerrados en ' ' y separados por comas.
  * "'Gemix', 'Studio', '1.0'".
* Si los campos son "", la lista debe ser igual al número de campos que hay en la tabla.

### ![icono](imagenes/iconos/16/db-flaticon.png) [dbtable_delete_record()](dbtable_delete_record)

Borra un registro de una tabla en una base de datos dada.

**int** dbtable_delete_record(**int** db_id, **string** nombre_tabla, **uint32** regsitro)

db_id

* valor retornado por la función db_open()

registro

* all_table_record  (0)
  * Todo el registro de datos de la tabla.
* (1) hasta el valor retornado por la función dbtable_get_numrecords()

### ![icono](imagenes/iconos/16/db-flaticon.png) [dbtable_get_numrecords()](dbtable_get_numrecords)

Retorna el número de registros existentes en una tabla de una base de datos dada.

**int** dbtable_get_numrecords(**int** db_id, **string** nombre_tabla)

db_id

* valor retornado por la función db_open()

### ![icono](imagenes/iconos/16/db-flaticon.png) [dbtable_get_query()](dbtable_get_query)

**int** dbtable_get_query(**int** db_id, **string** nombre_tabla)

db_id

* valor retornado por la función db_open()

### ![icono](imagenes/iconos/16/db-flaticon.png) [dbtable_import()](dbtable_import)

Importa una tabla a una base de datos dada.

**int** dbtable_import(**int** db_id, **string** nombre_tabla, **string** nombre_archivo, **string** símbolo_separador)

db_id

* valor retornado por la función db_open()

### ![icono](imagenes/iconos/16/db-flaticon.png) [dbtable_export()](dbtable_export)

Exporta una tabla de una base de datos dada.

**int** dbtable_export(**int** db_id, **string** nombre_tabla, **string** nombre_campo, **string** símbolo_separador)

db_id

* valor retornado por la función db_open()

### ![icono](imagenes/iconos/16/db-flaticon.png) [dbtable_delete()](dbtable_delete)

Elimina una tabla de la base de datos dada.

**int** dbtable_delete(**int** db_id, **string** nombre_tabla)

db_id

* valor retornado por la función db_open()

## ![icono](imagenes/iconos/32/db-flaticon.png) Manejo de consultas en las bases de datos

### ![icono](imagenes/iconos/16/db-flaticon.png) [dbquery_evaluate()](db_query_evaluate)

Evalúa el estado de la consulta dada.

**int** dbquery_evaluate(**int** consulta_id)

consulta_id

db_id

* valor retornado por la función db_query() o la función dbtable_get_query()

### ![icono](imagenes/iconos/16/db-flaticon.png) [dbquery_get_numfields()](dbquery_get_numfields)

Retorna el número de campos de una tabla de la base de datos dada.

**int** dbquery_get_numfields(**int** consulta_id)

db_id

* valor retornado por la función db_query() o la función dbtable_get_query()

### ![icono](imagenes/iconos/16/db-flaticon.png) [dbquery_get_type()](dbquery_get_type)

**int** dbquery_get_type(**int** consulta_id, **int** columna)

consulta_id

* valor retornado por la función db_query() o la función dbtable_get_query()

columna

* desde 0 hasta el valor retornado por la función dbquery_get_numfields() - 1

### ![icono](imagenes/iconos/16/db-flaticon.png) [dbquery_get_value()](dbquery_get_value)

**int** dbquery_get_value(**int** consulta_id, **int** columna, **int32** \*valor)

**int** dbquery_get_value(**int** consulta_id, **int** columna, **int64** \*valor) _-> (overload 1)_

**int** dbquery_get_value(**int** consulta_id, **int** columna, **real64** \*valor) _-> (overload 2)_

**int** dbquery_get_value(**int** consulta_id, **int** columna, **string** \*valor) _-> (overload 3)_

consulta_id

* valor retornado por la función db_query() o la función dbtable_get_query()
  
columna

* desde 0 hasta el valor retornado por la función dbquery_get_numfields() - 1

## ![icono](imagenes/iconos/32/memoria-flaticon.png) Memoria dinámica

### ![icono](imagenes/iconos/32/memoria-flaticon.png) Constantes para la memoria dinámica

* all_free (0)
  * Todo libre  

## ![icono](imagenes/iconos/32/memoria-flaticon.png) Funciones de memoria dinámica

Lista de funciones para el manejo de la memoria dinámica.

### ![icono](imagenes/iconos/16/memoria-flaticon.png) [encode()](encode)

Codifica la información dada.

**int** encode(**void** \*información, **int** tamaño, **string** clave)

### ![icono](imagenes/iconos/16/memoria-flaticon.png) [free()](free)

Libera un bloque de memoria dinámica que ha sido reservado anteriormente con la función [malloc()](malloc)

**int** free(**void** \*manejador_de_memoria)

manejador_de_memoria

* all_free (0)
  * Libera todo
* manejador_de_memoria retornado por la función malloc()

### ![icono](imagenes/iconos/16/memoria-flaticon.png) [malloc()](malloc)

Retorna el [offset](offset) del bloque de memoria solicitado, o 0 si la memoria disponible no es sufuciente.

**void** \*malloc(**int** elementos)

### ![icono](imagenes/iconos/16/memoria-flaticon.png) [memory_new()](memory_new)

Reserva un bloque de memoria nuevo con el tamaño dado.

**void** \*memory_new(**int** tamaño)

### ![icono](imagenes/iconos/16/memoria-flaticon.png) [memory_clear()](memory_clear)

**int** memory_clear(**void** \*objetivo, **uint** tamaño)

### ![icono](imagenes/iconos/16/memoria-flaticon.png) [memory_compare()](memory_compare)

**int** memory_compare(**void** \*objetivo, **void** \*origen, **uint** tamaño)

### ![icono](imagenes/iconos/16/memoria-flaticon.png) [memory_copy()](memory_copy)

**int** memory_copy(**void** \*destino, **void** \*origen, **uint** tamaño)

### ![icono](imagenes/iconos/16/memoria-flaticon.png) [memory_copyto()](memory_copyto)

**int** memory_copyto(**void** \*destino, **void** \*origen, **int** carácter, **uint** tamaño)

### ![icono](imagenes/iconos/16/memoria-flaticon.png) [memory_find()](memory_find)

**void** \*memory_find(**void** \*destino, **void** \*origen, **uint** tamaño)

### ![icono](imagenes/iconos/16/memoria-flaticon.png) [memory_move()](memory_move)

**int** memory_move(**void** \*destino, **void** \*origen, **uint** tamaño)

### ![icono](imagenes/iconos/16/memoria-flaticon.png) [memory_set()](memory_set)

**int** memory_set(**bool** \*destino, **bool** valor, **uint** tamaño)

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

### ![icono](imagenes/iconos/16/memoria-flaticon.png) [memory_delete()](memory_delete)

Elimina los datos de la memoria dada.

**int** memory_delete(**void** \*manejador_de_memoria)

manejador_de_memoria

* manejador_de_memoria retornado por la función memory_new()

### ![icono](imagenes/iconos/16/memoria-flaticon.png) [memory_free()](memory_free)

**int** memory_free()

Retorna la cantidad de memoria disponible.

### ![icono](imagenes/iconos/16/memoria-flaticon.png) [memory_system()](memory_system)

Retorna la cantidad total de memoria que posee el sistema.

**int** memory_system()

## ![icono](imagenes/iconos/32/carpeta-flaticon.png) Archivos

### ![icono](imagenes/iconos/32/carpeta-flaticon.png) Constantes para el manejo de archivos

* _normal (0)
* _rdonly (1)
* _hidden (2)
* _system (4)
* _volid (8) (obsoleta)
* _subdir (16)
* _arch (32)
* all_free (0)
* byte_unit (1)
* int_unit (4)
* seek_cur (1)
* seek_set (0)
* seek_end (2)

### ![icono](imagenes/iconos/32/carpeta-flaticon.png) Variables para el manejo de archivos

![icono](imagenes/iconos/16/carpeta-flaticon.png) **int** unit_size  = 4

* byte_unit (1)
* int_unit (4)

### ![icono](imagenes/iconos/16/carpeta-flaticon.png) struct dirinfo

* **int** files (= 0)
* **string** **name (= nulo)

end

### ![icono](imagenes/iconos/16/archivo-flaticon.png) struct fileinfo

* **string** fullpath[1024] (= NULL)
* drive (= 0)
* **string** dir[255] (= NULL)
* **string** name[255] (= NULL)
* **string** ext[255] (= NULL)
* **int** size (= 0)
* **int** day (= 0)
* **int** month (= 0)
* **int** year (= 0)
* **int** hour (= 0)
* **int** min (= 0)
* **int** sec (= 0)
* **int** attrib (= 0)

end

## ![icono](imagenes/iconos/32/carpeta-flaticon.png) Funciones de gestión de archivos

### ![icono](imagenes/iconos/16/archivo-flaticon.png) [fclose()](fclose)

Cierra (libera de la memoria) el archivo dado.

**int** fclose(**int** id_archivo)

id_archivo

* all file (0)
* id_archivo retornado por la función fopen()

### ![icono](imagenes/iconos/16/archivo-flaticon.png) [feof()](feof)

Retorna si una operación de lectura ha intentado leer más allá del final del archivo dado.

**int** feof(**int** id_archivo)

### ![icono](imagenes/iconos/16/archivo-flaticon.png) [flenght()](flenght)

Obtiene el tamaño del archivo.

**int** flength(**int** id_archivo)

### ![icono](imagenes/iconos/16/archivo-flaticon.png) [filelenght()](filelenght)

Obtiene el tamaño del archivo.

**int** filelength(**int** id_archivo) *-> (alias de flength)*

### ![icono](imagenes/iconos/16/archivo-flaticon.png) [flush()](flush)

Retorna el número de archivos abiertos.

**int** flush()

## ![icono](imagenes/iconos/16/archivo-flaticon.png) [fopen()](fopen)

Abre un archivo dado para poder leer o escribir en él, dependiendo del modo elegido en la función.

**int** fopen(**string** nombre_archivo, **string** modo)

**int** fopen(**string** nombre_archivo, **string** modo, **string** modo_de_apertura) *-> (overload 1)*

**int** fopen(**string** nombre_archivo, **string** modo, **string** modo_de_apertura, **string** contraseña) *-> (overload 2)*

modo

* "a"
  * Abrir para añadir escritura
* "a+"
  * Abrir para añadir lectura/escritura
* "az"
  * Abrir para añadir lectura/escritura comprimida
* "a+z"
  * Abrir para añadir lectura/escritura comprimida
* "r"
  * Abrir para lectura
* "rz"
  * Abrir para lectura comprimida
* "r+"
  * Abrir para lectura/escritura
* "r+z" Abrir para lectura/escritura comprimida
* "w"
  * Abrir para escritura  
* "wz"
  * Abrir para escritura comprimida
* "w+"
  * Abrir para lectura/escritura
* "w+"
  * Abrir para lectura/escritura comprimida

modo_de_apertura

* "t"
  * Abrir en modo texto
* "b"
  * Abrir en modo binario (activado por defecto)

### ![icono](imagenes/iconos/16/archivo-flaticon.png) [fread()](fread)

Lee datos de un archivo abierto con la función [fopen()](fopen). Retorna 0, si se produjo un error, o no se leyeron todos los datos pedidos; 1, si se pudieron leer todos los datos.

**int** fread(**void** \*data, **int** tamaño, **int** id_archivo)

### ![icono](imagenes/iconos/16/archivo-flaticon.png) [fseek()](fseek)

Sitúa el puntero de lectura/escritura de un archivo dado en la posición indicada.

**int** fseek(**int** id_archivo, **int** posición, **int** modo)

modo

* seek_set (0)
  * Buscar conjunto
* seek_cur (1)
  * Buscar cursor
* seek_end (2)
  * Buscar final

### ![icono](imagenes/iconos/16/archivo-flaticon.png) [ftell()](ftell)

Retorna la posición del puntero de lectura/escritura de un archivo dado.

**int** ftell(**int** id_archivo)

### ![icono](imagenes/iconos/16/archivo-flaticon.png) [fwrite()](fwrite)

Esta función permite escribir datos en un archivo abierto con la función [fopen()](fopen), a partir de la posición indicada por el puntero de lectura/escritura. Retorna 0, si se produjo un error, o no se escribieron todos los datos; 1, si se pudieron escribir todos los datos.

**int** fwrite(**void** \*datos, **int** tamaño, **int** id_archivo)

### ![icono](imagenes/iconos/16/archivo-flaticon.png) [fgetc()](fgetc)

**int** fgetc(**int** id_archivo)

### ![icono](imagenes/iconos/16/archivo-flaticon.png) [fgethandle()](fgethandle)

**int** fgethandle(**int** id_archivo)

### ![icono](imagenes/iconos/16/archivo-flaticon.png) [fgets()](fgets)

**string** fgets(**string** texto, **int** id_archivo)

### ![icono](imagenes/iconos/16/archivo-flaticon.png) [fputc()](fputc)

**int** fputc(**int** carácter, **int** id_archivo)

### ![icono](imagenes/iconos/16/archivo-flaticon.png) [fputs()](fputs)

**string** fputs(**string** texto, **int** id_archivo)

## ![icono](imagenes/iconos/32/archivo-flaticon.png) Funciones de apertura y guardado de archivos

### ![icono](imagenes/iconos/16/archivo-flaticon.png) [load()](load)

**int** load(**string** nombre_archivo, **void**  \*datos)

### ![icono](imagenes/iconos/16/archivo-flaticon.png) [save()](save)

**int** save(**string** nombre_archivo, **void** \*datos, **int** tamañoof(tamaño))

## ![icono](imagenes/iconos/32/carpeta-flaticon.png) Funciones de gestión de directorios, rutas y unidades

### ![icono](imagenes/iconos/16/carpeta-flaticon.png) [chdir()](chdir)

Abre el directorio dado.

**int** chdir(**string** nombre)

### ![icono](imagenes/iconos/16/disk-flaticon.png) [getdrive()](getdrive) ![Icono](imagenes/iconos/16/windows-flaticon.png)

Obtiene cuál es la unidad de disco que esta siendo utilizada actualmente (puede ser pendrive, ...). Solo trabaja en windows.

**int** getdrive()

### ![icono](imagenes/iconos/16/carpeta-flaticon.png) [getcwd()](getcwd)

Obtiene el nombre del directorio la ruta dada.

**string** getcwd(**string** ruta)

### ![icono](imagenes/iconos/16/carpeta-flaticon.png) [getwpath()](getwpath)

Obtiene el nombre del directorio de trabajo actual.

**string** getwpath()

### ![icono](imagenes/iconos/16/carpeta-flaticon.png) [mkdir()](mkdir)

Crea una nueva carpeta.

**int** mkdir(**string** nombre)

### ![icono](imagenes/iconos/16/archivo-flaticon.png) [remove()](remove)

Elimina un archivo dado.

**int** remove(**string** nombre)

### ![icono](imagenes/iconos/16/carpeta-flaticon.png) [rmdir()](rmdir)

Elimina una carpeta dada.

**int** rmdir(**string** nombre)

### ![icono](imagenes/iconos/16/carpeta-flaticon.png) [setdrive()](setdrive) ![Icono](imagenes/iconos/16/windows-flaticon.png)

Define la unidad de disco actual de trabajo. Puede ser un disco duro, un pendrive, ... Solo trabaja en windows.

**int** setdrive(**int** letra_unidad)

letra_unidad

* (1)
  * a
* (2)
  * b
* (3)
  * c
* ...

## ![icono](imagenes/iconos/32/disk-flaticon.png) Funciones de información de disco

### ![icono](imagenes/iconos/16/disk-flaticon.png) [disk_free()](disk_free) ![Icono](imagenes/iconos/16/windows-flaticon.png)

Obtiene la cantidad de espacio libre en una unidad de disco dada. Puede ser un disco duro, un pendrive, ...

**int** disk_free(**int** letra_unidad) (solo trabaja en windows)

letra_unidad

* (1)
  * a
* (2)
  * b
* (3)
  * c
* ...

### ![icono](imagenes/iconos/16/disk-flaticon.png) [disk_size()](disk_size) ![Icono](imagenes/iconos/16/windows-flaticon.png)

Obtiene el tamaño total de una unidad de disco dada. Puede ser un disco duro, un pendrive, ...

**int** disk_size(**int** letra_unidad) (solo trabaja en windows)

letra_unidad

* (1)
  * a
* (2)
  * b
* (3)
  * c
* ...

## ![icono](imagenes/iconos/32/archivo-flaticon.png) Funciones para tratamiento de archivos

### ![icono](imagenes/iconos/16/archivo-flaticon.png) [file_compress()](file_compress)

Comprime el archivo dado.

**int** file_compress(**string** nombre_archivo)

**int** compress_file(**string** nombre_archivo) -> (alias de file_compress)

### ![icono](imagenes/iconos/16/archivo-flaticon.png) [file_decode()](file_decode)

Decodifica el archivo dado.

**int** file_decode(**string** nombre_archivo, **string** clave)

**int** decode_file(**string** nombre_archivo, **string** clave) *-> (alias de file_decode)*

### ![icono](imagenes/iconos/16/archivo-flaticon.png) [file_encode()](file_encode)

Codifica el archivo dado.

**int** file_encode(**string** nombre_archivo, **string** clave)

**int** encode_file(**string** nombre_archivo, **string** clave) *-> (alias de file_encode)*

### ![icono](imagenes/iconos/16/archivo-flaticon.png) [file_exists()](file_exists)

Comprueba si un archivo dado existe o no.

**int** file_exists(**string** nombre_archivo)

### ![icono](imagenes/iconos/16/archivo-flaticon.png) [file_uncompress()](file_uncompress)

Descomprime el archivo dado.

**int** file_uncompress(**string** nombre_archivo)

**int** uncompress_file(**string** nombre_archivo) *-> (alias de file_uncompress)*

## ![icono](imagenes/iconos/32/carpeta-flaticon.png) Funciones de información de archivos y directorios

### ![icono](imagenes/iconos/16/carpeta-flaticon.png) [get_dirinfo](get_dirinfo)

Obtiene información de una carpeta dada. Se debe indicar qué información quiere obtener en los atributos: si está oculta (_hidden), si de sistema (_system), ...

**int** get_dirinfo(**string** mascara_directorio, **int** atributos)

Llame a esta función para actualizar la estructura dirinfo.

atributos

* _normal (0)
  * Normal
* _hidden (2)
  * Oculto
* _system (4)
  * De sistema
* _volid (8)
  * Volumen de disco
* _subdir (16)
  * Subdirectorio

### ![icono](imagenes/iconos/16/archivo-flaticon.png) [get_fileinfo()](get_fileinfo)

Obtiene información de un archivo dado. Llame a esta función para actualizar la estructura dirinfo.

**int** get_fileinfo(**string** nombre_archivo)

## ![icono](imagenes/iconos/32/flic-flaticon.png) Funciones para animaciones FLIC

### ![icono](imagenes/iconos/16/flic-flaticon.png) [fli_end()](fli_end)

Finaliza una animación FLI/FLC visualizada en pantalla y libera la memoria del ordenador que estaba ocupando.

**int** fli_end() *(solo modo heredado)*

**int** end_fli() *-> (alias de fli_end, solo modo heredado)*

### ![icono](imagenes/iconos/16/flic-flaticon.png) [fli_frame()](fli_frame)

Muestra la siguiente imagen de una animación FLI/FLC iniciada con la función [start_fli()](start_fli).

**int** fli_frame() (solo modo heredado)

**int** frame_fli() *-> (alias de fli_frame, solo modo heredado)*

### ![icono](imagenes/iconos/16/flic-flaticon.png) [fli_reset()](fli_frame)

Rebobina hasta el principio una animación FLI/FLC que se inició con la función [start_fli()](start_fli).

**int** fli_reset() *(solo modo heredado)*

**int** reset_fli() *-> (alias de fli_reset, solo modo heredado)*

### ![icono](imagenes/iconos/16/flic-flaticon.png) ![icono](imagenes/iconos/16/play-flaticon.png) [fli_start()](fli_start)

Inicia una animación FLI/FLC contenida en el archivo especificado, en las coordenadas (x, y) (se debe especificar la coordenada superior izquierda de la ventana de visualización).

**int** fli_start(**string** nombre_archivo, **int** x, **int** y) *(solo modo heredado)*

**int** start_fli(**string** nombre_archivo, **int** x, **int** y) *-> (alias de fli_start, solo modo heredado)*

## ![icono](imagenes/iconos/32/2d-flaticon.png) Gráficos 2D

### ![icono](imagenes/iconos/32/2d-flaticon.png) Constantes para el manejo de gráficos 2D

* all_drawing (-1)
* all_fpg (-1)
* all_image (-1)
* all_map (-1)
* asset_mode_map (0)
* asset_mode_fnt (1)
* c_screen (0)
* img_format_map (1)
* img_format_bmp (2)
* img_format_jpeg (3)
* img_format_pcx (4)
* img_format_png (5)
* img_format_tga (6)
* m320x200 (320200)
  * solo modo heredado
* m320x240 (320240)
  * solo modo heredado
* m320x400 (320400)
  * solo modo heredado
* m360x240 (360240)
  * solo modo heredado
* m360x360 (360360)
  * solo modo heredado
* m376x282 (376282)
  * solo modo heredado
* m400x300 (400300)
  * solo modo heredado
* m512x384 (512384)
  * solo modo heredado
* m640x400 (640400)
  * solo modo heredado
* m640x480 (640480)
  * solo modo heredado
* m800x600 (800600)
  * solo modo heredado
* m848x480 (848480)
  * solo modo heredado
* m960x600 (960600)
  * solo modo heredado
* m1024x768 (1024768)
  * solo modo heredado
* m1152x864 (1152864)
  * solo modo heredado
* m1280x720 (1280720)
  * solo modo heredado
* m1280x768 (1280768)
  * solo modo heredado
* m1280x800 (1280800)
  * solo modo heredado
* m1280x960 (1280960)
  * solo modo heredado
* m1280x1024 (12801024)
  * solo modo heredado
* mode_8bits (8)
  * solo modo heredado
* mode_16bits (16)
  * solo modo heredado
* mode_32bits (32)
  * solo modo heredado
* mode_window (1)
* mode_fullscreen (2)
* mode_donotcenterwindow (4)
* mode_centerwindow (8)
* mode_donotcentermouse (16)
* mode_centermouse (32)
* mode_donotfade (64)
* mode_fade (128)
* mode_buffercopy (1024)
* mode_bufferflip (2048)
* mode_donotwaitvsync (4096)
* mode_waitvsync (8192)
* mode_rate_default (0)
* mode_rate_60 (60)
* mode_rate_70 (70)
* mode_rate_75 (75)
* mode_rate_100 (100)
* mode_rate_150 (150)
* mode_rate_200 (200)
* renderer_driver (0)
* renderer_simd (1)
* renderer_driver_autodetect (-1)
* renderer_driver_software (1)
  * solo modo heredado
* renderer_driver_simd (2)
  * solo modo heredado
* renderer_driver_opengl (1)
  * solo modo moderno
* renderer_driver_opengl_with_sim (2)
  * solo modo moderno
* renderer_simd_autodetect (-1)
* renderer_simd_none (0)
* renderer_simd_mmx (1)
* graphicloading_for_hardwareusage (1)
* graphicloading_for_softwareusage (2)
* render_framebuffer_ground (-1)
* render_framebuffer_screen (0)
* render_target_ground (-1)
* render_target_screen (0)
* filter_scaletype (0)
* filter_scanlinetype (1)
* filter_scanlinepercent (2)
* filter_scale_noscale (0)
* filter_scale_nearest2x (1)
* filter_scale_scale2x (2)
* filter_scanline_noscanline (0)
* filter_scanline_1x (1)
* filter_scanline_25percent (16)
* filter_scanline_50percent (32)
* filter_scanline_75percent (64)
* filter_scanline_100percent (128)
* partial_dump (0)
* complete_dump (1)
* no_restore (-1)
* partial_restore (0)
* complete_restore (1)
* g_wide (0)
  * solo modo heredado
* g_width (0)
* g_height (1)
* g_x_center (2)
* g_y_center (3)
* g_numcpoints (4)
* g_alphachannel (5)
* transform_anchor_cpoint0 (-1)
* transform_anchor_topleft (0)
* transform_anchor_topcenter (1)
* transform_anchor_topright (2)
* transform_anchor_left (3)
* transform_anchor_center (4)
* transform_anchor_right (5)
* transform_anchor_bottomleft (6)
* transform_anchor_bottomcenter (7)
* transform_anchor_bottomright (8)
* transform_flags_normal (0)
* transform_flags_normal_hmirror (1)
* transform_flags_normal_vmirror (2)
* transform_flags_normal_hvmirror (3)
* transform_flags_transparency (4)
* transform_flags_transparency_hmirror (5)
* transform_flags_transparency_vmirror (6)
* transform_flags_transparency_hvmirror (7)
* transform_flags_nokey (8)
* transform_flags_nokey_hmirror (9)
* transform_flags_nokey_vmirror (10)
* transform_flags_nokey_hvmirror (11)
* transform_order_hsr (0)
* transform_order_hrs (1)
* transform_order_shr (2)
* transform_order_srh (3)
* transform_order_rhs (4)
* transform_order_rsh (5)
* fx_solid (0)
* fx_alphacomposite_origen (1)
* fx_alphacomposite_destino (2)
* fx_alphacomposite_origenover (3)
* fx_alphacomposite_destinoover (4)
* fx_alphacomposite_origenin (5)
* fx_alphacomposite_destinoin (6)
* fx_alphacomposite_origenout (7)
* fx_alphacomposite_destinoout (8)
* fx_alphacomposite_origenatop (9)
* fx_alphacomposite_destinoatop (10)
* fx_alphacomposite_clear (11)
* fx_alphacomposite_xor (12)
* fx_blend_add (13)
  * solo trabaja en 16/32bits
* fx_blend_subtract (14)
  * solo trabaja en 16/32bits
* fx_blend_multiply (15)
  * solo trabaja en **16/32bits
* fx_blend_average (16)
  * solo trabaja en 16/32bits
* fx_blend_screen (17)
  * solo trabaja en 16/32bits
* fx_blend_r (18)
  * solo trabaja en 16/32bits
* fx_blend_g (19)
  * solo trabaja en 16/32bits
* fx_blend_b (20)
  * solo trabaja en 16/32bits
* fx_blend_rg (21)
  * solo trabaja en 16/32bits
* fx_blend_rb (22)
  * solo trabaja en 16/32bits
* fx_blend_gb (23)
  * solo trabaja en 16/32bits
* fx_blend_lighten (24)
  * solo trabaja en 16/32bits, solo modo moderno -por ahora
* fx_blend_darken (25)
  * solo trabaja en 16/32bits, solo modo moderno -por ahora
* fx_blend_lightercolor (26)
  * solo trabaja en 16/32bits, solo modo moderno -por ahora
* fx_blend_darkercolor (27)
  * solo trabaja en 16/32bits, solo modo moderno -por ahora
* fx_blend_colordodge (28)
  * solo trabaja en 16/32bits, solo modo moderno -por ahora
* fx_blend_colorburn (29)
  * solo trabaja en 16/32bits, solo modo moderno -por ahora
* fx_blend_overlay (30)
  * solo trabaja en 16/32bits, solo modo moderno -por ahora
* fx_blend_softlight (31)
  * solo trabaja en 16/32bits, solo modo moderno -por ahora
* fx_blend_hardlight (32)
  * solo trabaja en 16/32bits, solo modo moderno -por ahora
* fx_blend_línearlight (33)
  * solo trabaja en 16/32bits, solo modo moderno -por ahora
* fx_blend_vividlight (34)
  * solo trabaja en 16/32bits, solo modo moderno -por ahora
* fx_blend_pinlight (35)
  * solo trabaja en 16/32bits, solo modo moderno -por ahora
* fx_blend_hardmix (36)
  * solo trabaja en 16/32bits, solo modo moderno -por ahora
* fx_blend_difference (37)
  * solo trabaja en 16/32bits, solo modo moderno -por ahora
* fx_blend_negation (38)
  * solo trabaja en 16/32bits, solo modo moderno -por ahora
* fx_blend_exclusion (39)
  * solo trabaja en 16/32bits, solo modo moderno -por ahora
* fx_blend_reflect (40)
  * solo trabaja en 16/32bits, solo modo moderno -por ahora
* fx_blend_glow (41)
  * solo trabaja en 16/32bits, solo modo moderno -por ahora
* fx_blend_phoenix (42)
  * solo trabaja en 16/32bits, solo modo moderno -por ahora
* fx_blend_hue (43)
  * solo trabaja en 16/32bits, solo modo moderno -por ahora
* fx_blend_saturation (44)
  * solo trabaja en 16/32bits, solo modo moderno -por ahora
* fx_blend_color (45)
  * solo trabaja en 16/32bits, solo modo moderno -por ahora
* fx_blend_luminosidad (46)
  * solo trabaja en 16/32bits, solo modo moderno -por ahora
* fx_invert (1001)
  * solo trabaja en 16/32bits
* fx_invert_r (1002)
  * solo trabaja en 16/32bits
* fx_invert_g (1003)
  * solo trabaja en 16/32bits
* fx_invert_b (1004)
  * solo trabaja en 16/32bits
* fx_invert_rg (1005)
  * solo trabaja en 16/32bits
* fx_invert_rb (1006)
  * solo trabaja en 16/32bits
* fx_invert_gb (1007)
  * solo trabaja en 16/32bits
* fx_grayscale (1008)
  * solo trabaja en 16/32bits
* fx_greyscale (1008)
  * solo trabaja en 16/32bits, nombre en Reino Unido
* fx_scale_r (1009)
  * solo trabaja en 16/32bits
* fx_scale_g (1010)
  * solo trabaja en 16/32bits
* fx_scale_b (1011)
  * solo trabaja en 16/32bits
* fx_scale_rg (1012)
  * solo trabaja en **16/32bits
* fx_scale_rb (1013)
  * solo trabaja en 16/32bits
* fx_scale_gb (1014)
  * solo trabaja en 16/32bits
* fx_advanced (0x3fffffff)
  * solo trabaja en 16/32bits
* fx_advanced_tint (0)
  * solo trabaja en 16/32bits

## ![icono](imagenes/iconos/32/2d-flaticon.png) Typedefs para el manejo de gráficos 2d

Define nombres alternativos de tipos existentes.

### ![icono](imagenes/iconos/16/2d-flaticon.png) type fx_advancedtype_tint

* **int** mode = fx_advanced_tint;
* **uint32** color = 0;
* **int32** intensity = 128;

end

### ![icono](imagenes/iconos/16/2d-flaticon.png) type render_surface

* **int** asset_mode = asset_mode_map;
* **int** file = 0;
* **int**  graph = render_framebuffer_screen;
* **int** \*xgraph = null;
  
end

### ![icono](imagenes/iconos/16/2d-flaticon.png) type render_entity_asset

* **render_surface** source;
* **render_surface** target;

end

### ![icono](imagenes/iconos/16/2d-flaticon.png) type render_primitive_asset

* **render_surface** target;

end

### ![icono](imagenes/iconos/16/2d-flaticon.png) type render_visibility

* **int** ctype = c_screen;
* **int** cnumber = 0;
* **int** region = 0;
* **int** visible = 1;

end

### ![icono](imagenes/iconos/16/2d-flaticon.png) type render_entity_transform_config

* **int** anchor = transform_anchor_cpoint0;
* **int** flags = transform_flags_normal;
* **int** order = transform_order_hsr;
* **int** resolution = 0;
* **int** tiled = 0;
* **int** block_enabled = 0;

end

### ![icono](imagenes/iconos/16/2d-flaticon.png) type render_entity_transform

* **render_entity_transform_config** config;
* **region3d** block; *(iregion3d en modo heredado)*
* **vec4** position = 0, 0, 0, 0; *(ivec4 en modo heredado)*
* **vec4** rotation = 0, 0, 0, 0; *(ivec4 en modo heredado)*
* **vec4** scale = 100, 100, 100, 100; *(ivec4 en modo heredado)*
* **vec4** shear = 0, 0, 0, 0; *(ivec4 en modo heredado)*

end

### ![icono](imagenes/iconos/16/2d-flaticon.png) type render_primitive_transform

* **vec3** position = 0, 0, 0; *(ivec3 en modo heredado)*

end

### ![icono](imagenes/iconos/16/2d-flaticon.png) type render_fx

* **int** mode = fx_solid;
* **void** *fxref = null;
* **int** alpha = 255;
* **int** filter = 0;

end

### ![icono](imagenes/iconos/16/2d-flaticon.png) type render_entity

* **render_entity_asset** asset;
* **render_visibility** visibility;
* **render_entity_transform** transform;
* **render_fx** fx;

end

### ![icono](imagenes/iconos/16/2d-flaticon.png) type render_primitive

* **render_primitive_asset** asset;
* **render_visibility** visibility;
* **render_primitive_transform** transform;
* **render_fx** fx;

end

## ![icono](imagenes/iconos/32/2d-flaticon.png) Variables para el manejo de gráficos 2D

* **int** dump_type (= 1)
* **int** restore_type (= 1)
* **int** fading (= 0)
* **int** num_video_modes (= 0)
* **int** num_video_bits (= 0)
* **int** num_video_rates (= 0)
* **int** vsync (= 0)
* **int** draw_z *(solo modo heredado, alias de draws.transform.position.z)*
* render_primitive draws *(draws.transform.position.z está definido como -255 por defecto)*

### ![icono](imagenes/iconos/16/2d-flaticon.png) struct video_modes[64]

* **int** wide (= 0)
  * *(solo modo heredado)*
* **int** width (= 0)
* **int** height (= 0)
* **int** mode (= 0)

end

### ![icono](imagenes/iconos/16/2d-flaticon.png) struct video_bits[3]

* Nota:(solo modo heredado)
* **int** bpp (= 0)

end

### ![icono](imagenes/iconos/16/2d-flaticon.png) struct video_rates[32]

* **int** rate (= 0)

end

### ![icono](imagenes/iconos/16/2d-flaticon.png) render_entity render

* local
  * **fx.mode**: en 8bits solo trabaja desde fx_solid hasta fx_alphacomposite_xor
  * **fx.alpha**: solo trabaja en 16/32bits
  * **fx.filter**: solo trabaja en 32bits modo moderno por el momento.

### ![icono](imagenes/iconos/16/2d-flaticon.png) **int** ctype (= 0)

-> (campo de "render.visibility", local)

### ![icono](imagenes/iconos/16/2d-flaticon.png) **int** cnumber (= 0)

-> (campo de "render.visibility", local)

## ![icono](imagenes/iconos/32/2d-flaticon.png) Funciones para manejo de recursos 2D

### ![icono](imagenes/iconos/16/2d-flaticon.png) [graphicloader_get_behaviour()](graphicloader_get_behaviour)

**int** graphicloader_get_behaviour

* Nota: (solo modo moderno)

### ![icono](imagenes/iconos/16/2d-flaticon.png) [graphicloader_set_behaviour()](graphicloader_set_behaviour)

**int** graphicloader_set_behaviour(**int** comportamiento)

* Nota:(solo modo moderno)

comportamiento

* graphicloading_for_hardwareusage (1)
* graphicloading_for_softwareusage (2)

## ![icono fpg](imagenes/iconos/32/fpg_editor.png) Funciones para manejo de fpg

### ![fpg](imagenes/iconos/16/fpg_editor.png) [fpg_add_map()](fpg_add_map)

Copia un archivo map origen de un archivo fpg origen en un archivo map destino de un archivo fpg destino.

**int** fpg_add_map(**int** fpg_id_destino, **int** graph_destino, **int** fpg_id_origen, **int** graph_origen)

### ![fpg](imagenes/iconos/16/fpg_editor.png) [fpg_clone()](fpg_clone)

Clona un archivo fpg dado que está cargado en la memoria.

**int** fpg_clone(**int** fpg_id)

### ![fpg](imagenes/iconos/16/fpg_editor.png) [fpg_exists()](fpg_exists)

Comprueba si existe o no en la memoria un archivo fpg dado.

**int** fpg_exists(**int** fpg_id)

### ![fpg](imagenes/iconos/16/fpg_editor.png) [fpg_get_memoryusage()](fpg_get_memoryusage)

Obtiene la cantidad de memoria que ocupa un archivo fpg dado.

**int** fpg_get_memoryusage(**int** fpg_id)

### ![fpg](imagenes/iconos/16/fpg_editor.png) [fpg_get_nummaps()](fpg_get_nummaps)

Obtiene el número de archivos map existentes dentro de un archivo fpg dado.

**int** fpg_get_nummaps(**int** fpg_id)

Nota: si el fpg_id es 0, esta función retorna el total de archivos map cargados con fpg_load, map_load/new, image_load, etc..
para obtener solo el número de fpg maps cargados con load_fpg use la expresión: `fpg_get_nummaps(0) - graphiclib_get_mapsloaded()`

### ![fpg](imagenes/iconos/16/fpg_editor.png) [fpg_is_empty()](fpg_is_empty)

Comprueba si un archivo fpg dado está vacío o no.

**int** ![fpg](imagenes/iconos/16/fpg_editor.png) fpg_is_empty(**int** fpg_id)

### ![fpg](imagenes/iconos/16/fpg_editor.png) [fpg_is_full()](fpg_is_full)

Comprueba si un archivo fpg dado está completo o no (si se puede añadir o no más información o ha llegado a su límite)

**int** fpg_is_full(**int** fpg_id)

### ![fpg](imagenes/iconos/16/fpg_editor.png) [fpg_load()](fpg_load)

Carga en memoria un archivo fpg dado.

**int** fpg_load(**string** nombre_archivo)

**int** fpg_load(**string** nombre_archivo, **string** contraseña) *-> (overload 1)*

**int** load_fpg(**string** nombre_archivo) *-> (alias de fpg_load, solo modo heredado)*

### ![fpg](imagenes/iconos/16/fpg_editor.png) [fpg_load_map()](fpg_load_map)

Añade un archivo map dado a un archivo fpg dado.

**int** fpg_load_map(**string** nombre_archivo, **int** fpg_id, **int** gráfico)

**int** fpg_load_map(**string** nombre_archivo, **string** contraseña, **int** fpg_id, **int** gráfico) *-> (overload 1)*

### ![fpg](imagenes/iconos/16/fpg_editor.png) [fpg_new()](fpg_new)

Crea un nuevo fpg.

**int** fpg_new()

### ![fpg](imagenes/iconos/16/fpg_editor.png) [fpg_new_map()](fpg_new_map)

Crea un nuevo map dentro un archivo fpg dado.

**int** fpg_new_map(**int** fpg_id, **int** gráfico_número, **int** ancho, **int** alto)

**int** fpg_new_map(**int** fpg_id, **int** gráfico_número, **int** ancho, **int** alto, **uint32** color) *-> (overload 1)*

**int** fpg_new_map(**int** fpg_id, **int** gráfico_número, **int** ancho, **int** alto, **uint32** color, **int** transparencia) *-> (overload 2)*

**int** fpg_new_map(**int** fpg_id, **int** gráfico_número, **int** ancho, **int** alto, **int** cpoint0_x, **int** cpoint0_y, **uint32** color) *-> (overload 3)*

**int** fpg_new_map(**int** fpg_id, **int** gráfico_número, **int** ancho, **int** alto, **int** cpoint0_x, **int** cpoint0_y, **uint32** color, **int** alphachannel) *-> (overload 4)*

ancho y alto

* 1 hasta max_int

cpoint0_x y cpoint0_y

* 0 hasta ancho/alto - 1

transparencia

* 0 = map sin transparencia
* 1 = map con transparencia

### ![fpg](imagenes/iconos/16/fpg_editor.png) [fpg_save()](fpg_save)

Guarda un archivo fpg dado.

**int** fpg_save(**int** fpg_id, **string** nombre_archivo)

**int** fpg_save(**int** fpg_id, **string** nombre_archivo, **int** compresión, **string** contraseña) *-> (overload 1)*

compresión

* 0 = salvar sin compresión
* 1 = salvar con compresión

### ![fpg](imagenes/iconos/16/fpg_editor.png) [fpg_unload()](fpg_unload)

Libera de la memoria un fpg dado.

**int** fpg_unload(**int** fpg_id)

**int** unload_fpg(**int** fpg_id) *-> (alias de fpg_unload(), solo modo heredado)*

fpg_id

* all_fpg (-1)
* o valor retornado por la función fpg_load()

### ![fpg](imagenes/iconos/16/fpg_editor.png) [fpg_unload_map()](fpg_unload_map)

Libera de la memoria un map dado existente dentro de un fpg dado.

**int** fpg_unload_map(**int** fpg_id, **int** gráfico)

## ![icono](imagenes/iconos/32/imagen-flaticon.png) Funciones para el manejo de imágenes

MAP ![icono](imagenes/iconos/16/imagen-flaticon.png) / BMP ![icono](imagenes/iconos/16/imagen-flaticon.png) / JPEG ![icono](imagenes/iconos/16/imagen-flaticon.png) / PCX ![icono](imagenes/iconos/16/imagen-flaticon.png) / PNG ![icono](imagenes/iconos/16/imagen-flaticon.png) /TGA ![icono](imagenes/iconos/16/imagen-flaticon.png)

### ![fpg](imagenes/iconos/16/imagen-flaticon.png) [image_load()](image_load)

Carga en la memoria un archivo de imagen dado.

**int** image_load(**string** nombre_archivo)
**int** image_load(**string** nombre_archivo, **string** contraseña) *-> (overload 1)*

### ![fpg](imagenes/iconos/16/imagen-flaticon.png) [image_save()](image_save)

Guarda una imagen dada como un archivo.

**int** image_save(**int** fpg_id, **int** gráfico, **string** nombre_archivo, **int** formato_imagen)

**int** image_save(**int** fpg_id, **int** gráfico, **string** nombre_archivo, **int** formato_archivo, **int** compresión) *-> (overload 1)*

**int** image_save(**int** fpg_id, **int** gráfico, **string** nombre_archivo, **int** formato_imagen, **int** compresión, **string** contraseña) *-> (overload 2)*

formato_imagen

* img_format_map (1)
* img_format_bmp (2)
* img_format_jpeg (3)
* img_format_pcx (4)
* img_format_png (5)
* img_format_tga (6)

compresión

* 0 = salvar sin compresión
* 1 = salvar con compresión

### ![fpg](imagenes/iconos/16/imagen-flaticon.png) [image_unload()](image_unload)

Descarga de la memoria una imágen dada.

**int** image_unload(**int** imagen_id)

imagen_id

* all_image (-1)
* o valor retornado por la función image_load()

## ![icono](imagenes/iconos/32/map_editor.png) Funciones para el manejo de archivos map (y pcx)

### ![fpg](imagenes/iconos/16/map_editor.png) [graphic_info()](graphic_info)

Obtiene información de la imágen dada. Se puede obtener el ancho, el alto, el centro horizontal, el centro vertical, el número de puntos de control y el valor de transparencia.

**int** graphic_info(**int** fpg_id, **int** gráfico, **int** info) *-> (nuevos parámetros info)*

info

* g_wide (0)
* g_width (0)
* g_height (1)
* g_x_center (2)
* g_y_center (3)
* g_numcpoints (4)
* g_alphachannel (5)

### ![fpg](imagenes/iconos/16/imagen-flaticon.png) [load_pcx()](load_pcx)

Carga en memoria un archivo pcx dado.

**int** load_pcx(**string** nombre_archivo) *(solo modo heredado)*

### ![fpg](imagenes/iconos/16/map_editor.png) [map_clone()](map_clone)

**int** map_clone(**int** fpg_id, **int** gráfico)

### ![fpg](imagenes/iconos/16/map_editor.png) [map_exists()](map_exists)

Obtiene si un gráfico dado existe o no.

**int** map_exists(**int** fpg_id, **int** gráfico)

### ![fpg](imagenes/iconos/16/map_editor.png) [map_get_desc()](map_get_desc)

Obtiene la descripción que tiene una imagen dentro del archivo fpg que la contiene.

**string**  map_get_desc(**int** fpg_id, **int** gráfico)

### [map_get_height()](map_get_height)

Obtiene la altura en pixels de una imagen dada.

**int** map_get_height(**int** fpg_id, **int** gráfico)

### ![fpg](imagenes/iconos/16/map_editor.png) [map_get_memoryusage()](map_get_memoryusage)

Obtiene la cantidad de memoria que usa la imagen dada.

**int** map_get_memoryusage(**int** fpg_id, **int** gráfico)

### ![fpg](imagenes/iconos/16/map_editor.png) [map_get_name()](map_get_name)

Obtiene el nombre que tiene una imagen dentro del archivo fpg que la contiene.

**string**  map_get_name(**int** fpg_id, **int** gráfico)

### [map_get_numcpoints()](map_get_numcpoints)

Obtiene el número de puntos de control que tiene una imagen map.

**int** map_get_numcpoints(**int** fpg_id, **int** gráfico)

### ![fpg](imagenes/iconos/16/map_editor.png) [map_get_width()](map_get_width)

Obtiene la altura en pixels de una imagen dada.

**int** map_get_width(**int** fpg_id, **int** gráfico)

### ![fpg](imagenes/iconos/16/map_editor.png) [map_has_alphachannel()](map_has_alphachannel)

Obtiene si una imagen tiene transparencia o no.

**int** map_has_alphachannel(**int** fpg_id, **int** gráfico)

### ![fpg](imagenes/iconos/16/map_editor.png) [map_load()](map_load)

Carga un nuevo archivo map.

**int** map_load(**string** nombre_archivo)

**int** map_load(**string** nombre_archivo, **string** contraseña) *-> (overload 1)*

**int** load_map(**string** nombre_archivo) -> (alias de map_load, solo modo heredado)

### ![fpg](imagenes/iconos/16/map_editor.png) [map_new()](map_new)

Crea una nueva imagen.

**int** map_new(**int** w, **int** h)

**int** map_new(**int** w, **int** h, **uint32** color) *-> (overload 1)*

**int** map_new(**int** w, **int** h, **uint32** color, **int** transparencia) *-> (overload 2)*

**int** map_new(**int** w, **int** h, **int** cpoint0_x, **int** cpoint0_y, **uint32** color) *-> (overload 3)*

**int** map_new(**int** w, **int** h, **int** cpoint0_x, **int** cpoint0_y, **uint32** color, **int** transparencia) *-> (overload 4)*

**int** new_map(**int** w, **int** h, **int** cpoint0_x, **int** cpoint0_y, **uint32** color) *-> (alias de map_new, solo modo heredado)*

width y height
(ancho y alto)

* 1 hasta max_int

cpoint0_x y cpoint0_y

* 0 hasta width/height - 1
  * (0 hasta ancho/alto - 1)

transparencia

* 0 = map sin transparencia
* 1 = map con transparencia

### ![fpg](imagenes/iconos/16/map_editor.png) [map_save()](map_save)

Guarda una imágen como archivo de imágen.

**int** map_save(**int** fpg_id, **int** gráfico, **string** nombre_archivo)

**int** map_save(**int** fpg_id, **int** gráfico, **string** nombre_archivo, **int** compresión, **string** contraseña) *-> (overload 1)*

**int** save_map(**int** fpg_id, **int** gráfico, **string** nombre_archivo) *-> (alias de map_save, solo modo heredado)*

compresión

* 0 = salvar sin compresión
* 1 = salvar con compresión

### ![fpg](imagenes/iconos/16/map_editor.png) [map_set_desc()](map_set_desc)

Define la descripción que tiene una imagen dentro del fpg que la contiene.

**int** map_set_desc(**int** fpg_id, **int** gráfico, **string** desc)

### ![fpg](imagenes/iconos/16/map_editor.png) [map_set_name()](map_set_name)

Define el nombre que tiene una imagen dentro del fpg que la contiene.

**int** map_set_name(**int** fpg_id, **int** gráfico, **string** nombre)

### ![fpg](imagenes/iconos/16/map_editor.png) [map_unload()](map_unload)

Libera de la memoria un archivo map.

**int** map_unload(**int** map_id)

**int** unload_map(**int** map_id) -> (alias de map_unload, solo modo heredado)

map_id

* all_map (-1)
* o valor retornado por la función map_load()

### ![fpg](imagenes/iconos/16/imagen-flaticon.png) [save_pcx()](save_pcx)

Guarda una imagen pcx.

**int** save_pcx(**int** fpg_id, **int** gráfico, **string** nombre_archivo) *(solo modo heredado)*

### ![fpg](imagenes/iconos/16/imagen-flaticon.png) [unload_pcx()](unload_pcx)

Libera de la memoria una imagen pcx.

**int** unload_pcx(**int** pcx_id)

pcx_id

* all_pcx (-1)
* o valor retornado por la función load_pcx() *(solo modo heredado)*

## ![icono](imagenes/iconos/32/2d-flaticon.png) Funciones para operaciones con gráficos

### ![icono](imagenes/iconos/16/2d-flaticon.png) [ground_copy()](ground_copy)

**int** ground_copy(**int** region, **int** fpg_id, **int** gráfico, **int** x, **int** y, **int** ancho, **int** alto)

region

* 0 hasta 65536

### ![icono](imagenes/iconos/16/2d-flaticon.png) [ground_get()](ground_get)

**int** ground_get(**int** fpg_id, **int** gráfico)

### ![icono](imagenes/iconos/16/2d-flaticon.png) [ground_get_pixel()](ground_get_pixel)

**int** ground_get_pixel(**int** x, **int** y) *(solo modo heredado)*

**int** get_pixel(**int** x, **int** y) *-> (alias de ground_get_pixel, solo modo heredado)*

### ![icono](imagenes/iconos/16/2d-flaticon.png) [ground_put()](ground_put)

**int** ground_put(**int** fpg_id, **int** gráfico, **int** x, **int** y) *(solo modo heredado)*

**int** ground_put(**int** fpg_id, **int** gráfico, **real32** x, **real32** y) *(solo modo moderno)*

**int** ground_put(**int** fpg_id, **int** gráfico) *-> (overload 1)*

**int** put(**int** fpg_id, **int** gráfico, **int** x, **int** y) *-> (alias de ground_put, solo modo heredado)*

**int** put_screen(**int** fpg_id, **int** gráfico) -> (alias de ground_put *-> (overload 1), solo modo heredado)*

### ![icono](imagenes/iconos/16/2d-flaticon.png) [ground_put_point()](ground_put_point)

**int** ground_put_point(**int** x, **int** y, **uint32** color, **int** transparencia) *(solo modo moderno)*

### ![icono](imagenes/iconos/16/2d-flaticon.png) [ground_put_circle()](ground_put_circle)

**int** ground_put_circle(**int** x, **int** y, **int** radio, **uint32** color, **int** transparencia, **int** relleno)

color

* 0 hasta 255 en 8bits
  * *(solo modo heredado)*
* 0 hasta 65536 o valor retornado por la función rgb() en 16bits
  * *(solo modo heredado)*
* valor retornado por la función rgb() o rgba() en 32bits

transparencia

* 0 hasta 15 en 8bits
  * *(solo modo heredado)*
* 0 hasta 255 en 16/32bits

relleno

* 0 = no rellenar el círculo
* 1 = rellenar el círculo

### ![icono](imagenes/iconos/16/2d-flaticon.png) [ground_put_csellipse()](ground_put_csellipse)

**int** ground_put_csellipse(**int** x, **int** y, **int** radio_x, **int** radio_y, **uint32** color, **int** transparencia, **int** relleno)

color

* 0 hasta 255 en 8bits
  * *(solo modo heredado)*
* 0 hasta 65536 o valor retornado por la función rgb() en 16bits
  * *(solo modo heredado)*
* valor retornado por la función rgb() o rgba() en 32bits

transparencia

* 0 hasta 15 en 8bits
  * *(solo modo heredado)*
* 0 hasta 255 en 16/32bits

relleno

* 0 = no rellenar el círculo
* 1 = rellenar el círculo

### ![icono](imagenes/iconos/16/2d-flaticon.png) [ground_put_csrect()](ground_put_csrect)

**int** ground_put_csrect(**int** x, **int** y, **int** ancho, **int** alto, **uint32** color, **int** transparencia, **int** relleno)

color

* 0 hasta 255 en 8bits
  * *(solo modo heredado)*
* 0 hasta 65536 o valor retornado por la función rgb() en 16bits
  * *(solo modo heredado)*
* valor retornado por la función rgb() o rgba() en 32bits

transparencia

* 0 hasta 15 en 8bits
  * *(solo modo heredado)*
* 0 hasta 255 en 16/32bits

relleno

* 0 = no rellenar el rectángulo
* 1 = rellenar el rectángulo

### ![icono](imagenes/iconos/16/2d-flaticon.png) [ground_put_ellipse()](ground_put_ellipse)

**int** ground_put_ellipse(**int** x0, **int** y0, **int** x1, **int** y1, **uint32** color, **int** transparencia, **int** relleno)

color

* 0 hasta 255 en 8bits
  * *(solo modo heredado)*
* 0 hasta 65536 o valor retornado por la función rgb() en 16bits
  * *(solo modo heredado)*
* valor retornado por la función rgb() o rgba() en 32bits

transparencia

* 0 hasta 15 en 8bits
  * *(solo modo heredado)*
* 0 hasta 255 en 16/32bits

relleno

* 0 = no rellenar el círculo
* 1 = rellenar el círculo

### ![icono](imagenes/iconos/16/2d-flaticon.png) [ground_put_line()](ground_put_line)

**int** ground_put_line(**int** x0, **int** y0, **int** x1, **int** y1, **uint32** color, **int** transparencia)

color

* 0 hasta 255 en 8bits
  * *(solo modo heredado)*
* 0 hasta 65536 o valor retornado por la función rgb() en 16bits
  * *(solo modo heredado)*
* valor retornado por la función rgb() o rgba() en 32bits

transparencia

* 0 hasta 15 en 8bits
  * *(solo modo heredado)*
* 0 hasta 255 en 16/32bits

### ![icono](imagenes/iconos/16/2d-flaticon.png) [ground_put_pixel()](ground_put_pixel)

**int** ground_put_pixel(**int** x, **int** y, **uint32** color) *(solo modo heredado)*

**int** ground_put_pixel(**int** x, **int** y, **uint32** color, **int** transparencia, **int** sincambiar_transparencia) *-> (overload 1, solo modo heredado)*

**int** put_pixel(**int** x, **int** y, **int** color) *-> (alias de ground_put_pixel, solo modo heredado)*

color

* 0 hasta 255 en 8bits
  * *(solo modo heredado)*
* 0 hasta 65536 o valor retornado por la función rgb() en 16bits
  * *(solo modo heredado)*
* valor retornado por la función rgb() o rgba() en 32bits

transparencia

* 0 hasta 15 en 8bits
  * *(solo modo heredado)*
* 0 hasta 255 en 16/32bits

### ![icono](imagenes/iconos/16/2d-flaticon.png) [ground_put_rect()](ground_put_rect)

**int** ground_put_rect(**int** x0, **int** y0, **int** x1, **int** y1, **uint32** color, **int** transparencia, **int** relleno)

color

* 0 hasta 255 en 8bits
  * *(solo modo heredado)*
* 0 hasta 65536 o valor retornado por la función rgb() en 16bits
  * *(solo modo heredado)*
* valor retornado por la función rgb() o rgba() en 32bits

transparencia

* 0 hasta 15 en 8bits
  * *(solo modo heredado)*
* 0 hasta 255 en 16/32bits

relleno

* 0 = no rellenar el rectángulo
* 1 = rellenar el rectángulo

### ![icono](imagenes/iconos/16/2d-flaticon.png) [ground_put_srect()](ground_put_srect)

**int** ground_put_srect(**int** x, **int** y, **int** ancho, **int** alto, **uint32** color, **int** transparencia, **int** relleno)

color

* 0 hasta 255 en 8bits
  * *(solo modo heredado)*
* 0 hasta 65536 o valor retornado por la función rgb() en 16bits
  * *(solo modo heredado)*
* valor retornado por la función rgb() o rgba() en 32bits

transparencia

* 0 hasta 15 en 8bits
  * *(solo modo heredado)*
* 0 hasta 255 en 16/32bits

relleno

* 0 = no rellenar el rectángulo
* 1 = rellenar el rectángulo

### ![icono](imagenes/iconos/16/2d-flaticon.png) [ground_xput()](ground_xput)

**int** ground_xput(**int** fpg_id, **int** gráfico, **int** x, **int** y, **int** ángulo, **int** tamaño, **int** flags, **int** region) *-> (solo modo heredado)*

**int** xput(**int** fpg_id, **int** gráfico, **int** x, **int** y, **int** ángulo, **int** tamaño, **int** flags, **int** region) *-> (alias de ground_xput, solo modo heredado)*

ángulo

* min_int hasta max_int

tamaño

* min_int hasta max_int

flags

* transform_flags_normal (0)
* transform_flags_normal_hmirror (1)
* transform_flags_normal_vmirror (2)
* transform_flags_normal_hvmirror (3)
* transform_flags_transparency (4)
* transform_flags_transparency_hmirror (5)
* transform_flags_transparency_vmirror (6)
* transform_flags_transparency_hvmirror (7)
* transform_flags_nokey (8)
* transform_flags_nokey_hmirror (9)
* transform_flags_nokey_vmirror (10)
* transform_flags_nokey_hvmirror (11)

region

* 0 hasta 65536

### ![icono](imagenes/iconos/16/2d-flaticon.png) [map_block_copy()](map_block_copy)

Copia la porción de una imagen dada como origen, en la posición X e Y elegida, en otra imagen dada como destino.

**int** map_block_copy(**int** fpg_id, **int** gráfico_destino, **int** destino_x, **int** destino_y, **int** gráfico_origen, **int** origen_x, **int** origen_y, **int** ancho, **int** alto)

**int** map_block_copy(**int** fpg_id_destino, **int** gráfico_destino, **int** destino_x, **int** destino_y, **int** fpg_id_origen, **int** gráfico_origen, **int** origen_x, **int** origen_y, **int** ancho, **int** alto) *-> (overload 1)*

ancho y alto

* 1 hasta max_int

### ![icono](imagenes/iconos/16/2d-flaticon.png) [map_clear()](map_clear)

**int** map_clear(**int** fpg_id, **int** gráfico, **uint32** color)

**int** map_clear(**int** fpg_id, **int** gráfico, **int** region, **uint32** color) *-> (overload 1)*

**int** map_clear(**int** fpg_id, **int** gráfico, **int** x, **int** y, **int** w, **int** h, **uint32** color) *-> (overload 2)*

**int** map_clear(**int** fpg_id, **int** gráfico, **uint32** color, **bool** sincambiar_transparencia) *-> (overload 3)*

**int** map_clear(**int** fpg_id, **int** gráfico, **int** region, **uint32** color, **bool** sincambiar_transparencia) *-> (overload 4)*

**int** map_clear(**int** fpg_id, **int** gráfico, **int** x, **int** y, **int** w, **int** h, **uint32** color, **bool** sincambiar_transparencia) *-> (overload 5)*

### ![icono](imagenes/iconos/16/2d-flaticon.png) [map_convert_palette()](map_convert_palette)

Convierte una paleta de color existente dentro del gráfico dado a otra paleta de color.

**int** map_convert_palette(**int** fpg_id, **int** gráfico, **int** \*paleta_datos) *-> (nota: solo trabaja en 8bits, solo modo heredado)*

**int** convert_palette(**int** fpg_id, **int** gráfico, **int** \*paleta_datos) *-> (alias de map_convert_palette, nota: solo trabaja en 8bits, solo modo heredado)*

### ![icono](imagenes/iconos/16/2d-flaticon.png) [map_cpoint_exists()](map_cpoint_exists)

Comprueba la existencia o no de un punto de control dado en una imagen dada.

**int** map_cpoint_exists(**int** fpg_id, **int** gráfico, **int** cpoint)

cpoint

* 0 hasta max valor retornado por la función graphic_info(fpg, graph, g_points) - 1
* o map_get_numcpoints(fpg, graph, point) - 1

### ![icono](imagenes/iconos/16/2d-flaticon.png) [map_delete_cpoint()](map_delete_cpoint)

Elimina el punto de control dado en una imagen dada.

**int** map_delete_cpoint(**int** fpg_id, **int** gráfico, **int** cpoint)

cpoint

* 1 hasta 999

### ![icono](imagenes/iconos/16/2d-flaticon.png) [map_get_buffer()](map_get_buffer)

**int** map_get_buffer(**int** fpg_id, **int** gráfico)

### ![icono](imagenes/iconos/16/2d-flaticon.png) [map_get_cpoint()](map_get_cpoint)

Obtiene las posiciones X e Y del punto de control dado de una imagen dada.

**int** map_get_cpoint(**int** fpg_id, **int** gráfico_id, **int** num, **int** \*x, **int** \*y)

**int** get_point(**int** fpg_id, **int** gráfico_id, **int** num, **int** \*x, **int** \*y) *-> (alias de map_get_cpoint)*

num

* 0 hasta 999

### ![icono](imagenes/iconos/16/2d-flaticon.png) [map_get_pixel()](map_get_pixel)

Obtiene el color del pixel situado en X e Y en la imágen indicada.

**int** map_get_pixel(**int** fpg_id, **int** gráfico, **int** x, **int** y)

### ![icono](imagenes/iconos/16/2d-flaticon.png) [map_get_realcpoint()](map_get_realcpoint)

Obtiene el punto de control que se está usando actualmente en un proceso.

**int** map_get_realcpoint(**int** num, **int** \*x, **int** \*y)
**int** map_get_realcpoint(**int** process_id, **int** num, **int** \*x, **int** \*y)

**int** get_real_point(**int** num, **int** \*x, **int** \*y) *-> (alias de map_get_realcpoint)*

num

* 0 hasta 999

### ![icono](imagenes/iconos/16/2d-flaticon.png) [map_get_rgb()](map_get_rgb)

Obtiene el color rbg que hay en la posición X e Y de una imagen dada.

**int** map_get_rgb(**int** fpg_id, **int** gráfico, **int** x, **int** y, **int** \*r, **int** \*g, **int** \*b)

### ![icono](imagenes/iconos/16/2d-flaticon.png) [map_get_rgba()](map_get_rgba)

Obtiene el color rbga que hay en la posición X e Y de una imagen dada.

**int** map_get_rgba(**int** fpg_id, **int** gráfico, **int** x, **int** y, **int** \*r, **int** \*g, **int** \*b, **int** \*transparencia)

### ![icono](imagenes/iconos/16/2d-flaticon.png) [map_get_xcenter()](map_get_xcenter)

Obtiene el centro orizontal de una imagen dada.

**int** map_get_xcenter(**int** fpg_id, **int** gráfico)

### ![icono](imagenes/iconos/16/2d-flaticon.png) [map_get_ycenter()](map_get_ycenter)

Obtiene el centro vertical de una imagen dada.

**int** map_get_ycenter(**int** fpg_id, **int** gráfico)

### ![icono](imagenes/iconos/16/2d-flaticon.png) [map_new_cpoint()](map_new_cpoint)

Crea un nuevo punto de control en una imagen dada.

**int** map_new_cpoint(**int** fpg_id, **int** gráfico, **int** cpoint, **int** x, **int** y)

cpoint

* 1 hasta 999

### ![icono](imagenes/iconos/16/2d-flaticon.png) [map_put()](map_put)

Dibuja una imágen dentro de otra imágen dada en la posición X e Y que se indique.

**int** map_put(**int** fpg_id, **int** gráfico_destino, **int** gráfico_origen, **int** x, **int** y)

**int** map_put(**int** fpg_id_destino, **int** gráfico_destino, **int** fpg_id_origen, **int** gráfico_origen, **int** x, **int** y) *-> (overload)*

### ![icono](imagenes/iconos/16/2d-flaticon.png) [map_put_circle()](map_put_circle)

Dibuja un circulo en una imagen dada.

**int** map_put_circle(**int** fpg_id, **int** gráfico, **int** x, **int** y, **int** radio, **uint32** color, **int** transparencia, **int** relleno)

color

* 0 hasta 255 en 8bits
  * *(solo modo heredado)*
* 0 hasta 65536 o valor retornado por la función rgb() en 16bits
  * *(solo modo heredado)*
* valor retornado por la función rgb() o rgba() en 32bits

relleno

* 0 = no rellenar el círculo
* 1 = rellenar el círculo

transparencia

* 0 hasta 15 en 8bits
  * *(solo modo heredado)*
* 0 hasta 255 en 16/32bits

### ![icono](imagenes/iconos/16/2d-flaticon.png) [map_put_csellipse()](map_put_csellipse)

Dibuja una elipse en una imágen dada.

**int** map_put_csellipse(**int** fpg_id, **int** gráfico, **int** x, **int** y, **int** radio_x, **int** radio_y, **uint32** color, **int** transparencia, **int** relleno)

color

* 0 hasta 255 en 8bits
  * *(solo modo heredado)*
* 0 hasta 65536 o valor retornado por la función rgb() en 16bits
  * *(solo modo heredado)*
* valor retornado por la función rgb() o rgba() en 32bits

relleno

* 0 = no rellenar el círculo
* 1 = rellenar el círculo

transparencia

* 0 hasta 15 en 8bits
  * *(solo modo heredado)*
* 0 hasta 255 en 16/32bits

### ![icono](imagenes/iconos/16/2d-flaticon.png) [map_put_csrect()](map_put_csrect)

Dibuja un rectángulo en una imágen dada.

**int** map_put_csrect(**int** fpg_id, **int** gráfico, **int** x, **int** y, **int** ancho, **int** alto, **uint32** color, **int** transparencia, **int** relleno)

color

* 0 hasta 255 en 8bits
  * *(solo modo heredado)*
* 0 hasta 65536 o valor retornado por la función rgb() en 16bits
  * *(solo modo heredado)*
* valor retornado por la función rgb() o rgba() en 32bits

relleno

* 0 = no rellenar el rectángulo
* 1 = rellenar el rectángulo

transparencia

* 0 hasta 15 en 8bits
  * *(solo modo heredado)*
* 0 hasta 255 en 16/32bits

### ![icono](imagenes/iconos/16/2d-flaticon.png) [map_put_ellipse()](map_put_ellipse)

Dibuja una elipse en una imágen dada.

**int** map_put_ellipse(**int** fpg_id, **int** gráfico, **int** x0, **int** y0, **int** x1, **int** y1, **uint32** color, **int** transparencia, **int** relleno)

color

* 0 hasta 255 en 8bits
  * *(solo modo heredado)*
* 0 hasta 65536 o valor retornado por la función rgb() en 16bits
  * *(solo modo heredado)*
* valor retornado por la función rgb() o rgba() en 32bits

relleno

* 0 = no rellenar el círculo
* 1 = rellenar el círculo

transparencia

* 0 hasta 15 en 8bits
  * *(solo modo heredado)*
* 0 hasta 255 en 16/32bits

### ![icono](imagenes/iconos/16/2d-flaticon.png) [map_put_line()](map_put_line)

Dibuja una línea recta en una imagen dada.

**int** map_put_line(**int** fpg_id, **int** gráfico, **int** x0, **int** y0, **int** x1, **int** y1, **uint32** color, **int** transparencia)

color

* 0 hasta 255 en 8bits
  * *(solo modo heredado)*
* 0 hasta 65536 o valor retornado por la función rgb() en 16bits
  * *(solo modo heredado)*
* valor retornado por la función rgb() o rgba() en 32bits

transparencia

* 0 hasta 15 en 8bits
  * *(solo modo heredado)*
* 0 hasta 255 en 16/32bits

### ![icono](imagenes/iconos/16/2d-flaticon.png) [map_put_pixel()](map_put_pixel)

Dibuja un pixel en una imágen dada.

**int** map_put_pixel(**int** fpg_id, **int** gráfico, **int** x, **int** y, **uint32** color)

**int** map_put_pixel(**int** fpg_id, **int** gráfico, **int** x, **int** y, **uint32** color, **int** transparencia, **int** sincambiar_transparencia) *-> (overload 1)*

color

* 0 hasta 255 en 8bits
  * *(solo modo heredado)*
* 0 hasta 65536 o valor retornado por la función rgb() en 16bits
  * *(solo modo heredado)*
* valor retornado por la función rgb() o rgba() en 32bits

transparencia

* 0 hasta 15 en 8bits
  * *(solo modo heredado)*
* 0 hasta 255 en 16/32bits

### ![icono](imagenes/iconos/16/2d-flaticon.png) [map_put_rect()](map_put_rect)

Dibuja un rectángulo en una imágen dada

**int** map_put_rect(**int** fpg_id, **int** gráfico, **int** x0, **int** y0, **int** x1, **int** y1, **uint32** color, **int** transparencia, **int** relleno)

color

* 0 hasta 255 en 8bits
  * *(solo modo heredado)*
* 0 hasta 65536 o valor retornado por la función rgb() en 16bits
  * *(solo modo heredado)*
* valor retornado por la función rgb() o rgba() en 32bits

relleno

* 0 = no rellenar el rectángulo
* 1 = rellenar el rectángulo

transparencia

* 0 hasta 15 en 8bits (solo modo heredado)
* 0 hasta 255 en 16/32bits

### ![icono](imagenes/iconos/16/2d-flaticon.png) [map_put_srect()](map_put_srect)

Dibuja un rectángulo en una imagen dada.

**int** map_put_srect(**int** fpg_id, **int** gráfico, **int** x, **int** y, **int** ancho, **int** alto, **uint32** color, **int** transparencia, **int** relleno)

color

* 0 hasta 255 en 8bits
  * *(solo modo heredado)*
* 0 hasta 65536 o valor retornado por la función rgb() en 16bits
  * *(solo modo heredado)*
* valor retornado por la función rgb() o rgba() en 32bits

relleno

* 0 = no rellenar el rectángulo
* 1 = rellenar el rectángulo

transparencia

* 0 hasta 15 en 8bits
  * *(solo modo heredado)*
* 0 hasta 255 en 16/32bits

### ![icono](imagenes/iconos/16/2d-flaticon.png) [map_set_center()](map_set_center)

**int** map_set_center(**int** fpg_id, **int** gráfico, **int** x, **int** y)

### ![icono](imagenes/iconos/16/2d-flaticon.png) [map_set_color()](map_set_color)

Intercambia el color de una imagen dada por otro color. Todos los pixeles que tengan ese color serán sustituidos por el color nuevo.

**int** map_set_color/colour(**int** fpg_id, **int** gráfico, **uint32** viejo_color, **uint32** nuevo_color)

viejo_color

* 0 hasta 255 en 8bits
  * *(solo modo heredado)*
* 0 hasta 65536 o valor retornado por la función rgb() en 16bits
  * *(solo modo heredado)*
* valor retornado por la función rgb() o rgba() en 32bits

nuevo_color

* 0 hasta 255 en 8bits
  * *(solo modo heredado)*
* 0 hasta 65536 o valor retornado por la función rgb() en 16bits
  * *(solo modo heredado)*
* valor retornado por la función rgb() o rgba() en 32bits

### ![icono](imagenes/iconos/16/2d-flaticon.png) [map_set_cpoint()](map_set_cpoint)

Define un punto de control de una imagen dada.

**int** map_set_cpoint(**int** fpg_id, **int** gráfico, **int** cpoint, **int** x, **int** y)

cpoint

* 0 hasta 999

### ![icono](imagenes/iconos/16/2d-flaticon.png) [map_xput()](map_xput)

Pinta sobre una imagen dada otra imagen existente o partes de esa imagen, pudiendo emplear efectos gráficos.

**int** map_xput(**int** fpg_id, **int** gráfico_destino, **int** gráfico_origen, **int** x, **int** y, **int** ángulo, **int** tamaño, **int** flags) *(solo modo heredado)*

**int** map_xput(**int** fpg_id_destino, **int** gráfico_destino, **int** fpg_id_origen, **int** gráfico_origen, **int** x, **int** y, **int** ángulo, **int** tamaño, **int** flags) *-> (overload 1) (solo modo heredado)*

ángulo

* min_int hasta max_int

tamaño

* min_int hasta max_int

flags

* transform_flags_normal (0)
* ransform_flags_normal_hmirror (1)
* ransform_flags_normal_vmirror (2)
* ransform_flags_normal_hvmirror (3)
* ransform_flags_transparency (4)
* ransform_flags_transparency_hmirror (5)
* ransform_flags_transparency_vmirror (6)
* ransform_flags_transparency_hvmirror (7)
* ransform_flags_nokey (8)
* ransform_flags_nokey_hmirror (9)
* ransform_flags_nokey_vmirror (10)
* ransform_flags_nokey_hvmirror (11)

### ![icono](imagenes/iconos/16/2d-flaticon.png) [screen_clear()](screen_clear)

Borra lo que se ha pintado en el fondo de la pantalla.

**int** screen_clear()
**int** clear_screen() -> (alias de screen_clear, solo modo heredado)

### ![icono](imagenes/iconos/16/2d-flaticon.png) [screen_copy()](screen_copy)

Copia una porción de lo que se muestra en una región de la pantalla dada a un archivo dado.

**int** screen_copy(**int** region, **int** fpg_id, **int** gráfico, **int** x, **int** y, **int** ancho, **int** alto)

region

* 0 hasta 65536

### ![icono](imagenes/iconos/16/2d-flaticon.png) [screen_fade()](screen_fade)

Hace una transición de devanecimiento de pantalla.

**int** screen_fade(**int** %r, **int** %g, **int** %b, **int** velocidad)

**int** fade(**int** %r, **int** %g, **int** %b, **int** velocidad) *-> (alias de screen_fade, solo modo heredado)*

%r g b

* 0 hasta 200

velocidad

* 1 hasta 63, >= 64 fade inmediato

### ![icono](imagenes/iconos/16/2d-flaticon.png) [screen_fade_in()](screen_fade_in)

Hace una transición de desvanecimiento de pantalla.

**int** screen_fade_in()

**int** fade_on() *-> (alias de screen_fade_in, solo modo heredado)*

### ![icono](imagenes/iconos/16/2d-flaticon.png) [screen_fade_out()](screen_fade_out)

Hace una transición de aclarar el desvanecimiento de pantalla.

**int** screen_fade_out()

**int** fade_off() *-> (alias de screen_fade_out, solo modo heredado)*

### ![icono](imagenes/iconos/16/2d-flaticon.png) [screen_get()](screen_get)

Obtiene en qué pantalla está un gráfico dado.

**int** screen_get(**int** fpg_id, **int** gráfico)

### ![icono](imagenes/iconos/16/2d-flaticon.png) [screen_get_color()](screen_get_color)

Obtiene el color de fondo de la pantalla, definido previamente con la función [screen_set_color()](screen_set_color) o su valor por defecto ya definido por el sistema.

**int** screen_get_color/colour() *(solo modo heredado)*

**int** screen_get_color/colour(**int** \*r, **int** \*g, **int** \*b) *-> (overload 1, solo modo heredado)*

### ![icono](imagenes/iconos/16/2d-flaticon.png) [screen_get_pixel()](screen_get_pixel)

Obtiene el color del pixel de las imágenes que hayan sido previamente pintadas en el fondo de la pantalla. No todas las imagenes que se muestran en la pantalla han sido pintadas en el fondo, tan solo [put_screen()](put_screen) y otras funciones se destinan a tal fin.

**int** screen_get_pixel(**int** x, **int** y) *(solo modo heredado)*

### ![icono](imagenes/iconos/16/2d-flaticon.png) [screen_load()](screen_load)

**int** screen_load(**string** nombre_archivo)

**int** screen_load(**string** nombre_archivo, **string** contraseña) *-> (overload 1)*

**int** load_screen(**string** nombre_archivo) *-> (alias de screen_load, solo modo heredado)*

### ![icono](imagenes/iconos/16/2d-flaticon.png) [screen_set_color()](screen_set_color)

Define un color de fondo para la pantalla.

**int** screen_set_color/colour(**uint32** color)

**int** screen_set_color/colour(**int** r, **int** g, **int** b)

color

* 0 hasta 255 en 8bits
  * *(solo modo heredado)*
* 0 hasta 65536 o valor retornado por la función rgb() en 16bits
  * *(solo modo heredado)*
* valor retornado por la función rgb() o rgba() en 32bits

r g b

* 0 hasta 63 en 8bits
* 0 hasta 255 en 16/32bbits

### ![icono](imagenes/iconos/16/2d-flaticon.png) [render_graphic()](render_graphic)

**int** render_graphic(render_entity entity_graphic)

## ![icono](imagenes/iconos/32/pal-flaticon.png) Funciones de espacio de color y paleta

### ![icono](imagenes/iconos/16/pal-flaticon.png) [get_rgb()](get_rgb)

**int** get_rgb(**uint32** color, **int** \*r, **int** \*g, **int** \*b) *-> (nota: solo trabaja en 16/32bits)*

### ![icono](imagenes/iconos/16/pal-flaticon.png) [get_rgba()](get_rgba)

Encuentra si existe un color rgba en una paleta dada.

**int** get_rgba(**uint32** color, **int** \*r, **int** \*g, **int** \*b, **int** \*transparencia) *-> (nota: solo trabaja en 16/32bits)*

### ![icono](imagenes/iconos/16/pal-flaticon.png) [palette_find_color()](palette_find_color)

Encuentra si existe un color rbg concreto en una paleta dada.

**int** palette_find_color/colour(**int** r, **int** g, **int** b) *-> (nota: solo trabaja en 8bits, solo en modo heredado)*

**int** find_color/colour(**int** r, **int** g, **int** b) *-> (alias de palette_find_color/colour(), nota: solo trabaja en 8bits, solo en modo heredado)*

r g b

* 0 hasta 63

### ![icono](imagenes/iconos/16/pal-flaticon.png) [palette_force()](palette_force)

**int** palette_force(**string** nombre_archivo) *-> (nota: solo trabaja en 8bits, solo en modo heredado)*

**int** force_pal(**string** nombre_archivo) *-> (alias de palette_force(), (nota: solo trabaja en 8bits, solo en modo heredado)*

### ![icono](imagenes/iconos/16/pal-flaticon.png) [palette_load()](palette_load)

Carga un archivo de paleta.

**int** palette_load(**string** nombre_archivo) *-> (nota: solo trabaja en 8bits, solo en modo heredado)*

**int** load_pal(**string** nombre_archivo) *-> (alias de load_pal(), (nota: solo trabaja en 8bits, solo en modo heredado)*

### ![icono](imagenes/iconos/16/pal-flaticon.png) [palette_roll()](palette_roll)

Hace rotación de colores en una paleta dada.

**int** palette_roll(**int** inicial_color, **int** ncolores, **int** incremento) *-> (nota: solo trabaja en 8bits, solo en modo heredado)*

**int** roll_palette(**int** inicial_color, **int** ncolores, **int** incremento) *-> (alias de palette_roll(), nota: solo trabaja en 8bits, solo en modo heredado)*

### ![icono](imagenes/iconos/16/pal-flaticon.png) [palette_save()](palette_save)

Guarda una paleta como archivo.

**int** palette_save(**string** nombre_archivo) *-> (nota: solo trabaja en 8bits, solo en modo heredado)*

### ![icono](imagenes/iconos/16/pal-flaticon.png) [palette_set_color()](palette_set_color)

Define el color (posición en la paleta) de una paleta dada.

**int** palette_set_color/colour(**int** color, **int** r, **int** g, **int** b) *-> (nota: solo trabaja en 8bits, solo en modo heredado)*

**int** set_color(**int** color, **int** r, **int** g, **int** b) *-> (alias de palette_set_color/colour(), nota: solo trabaja en 8bits, solo en modo heredado)*

color

* 0 hasta 255

r g b

* 0 hasta 63

### ![icono](imagenes/iconos/16/pal-flaticon.png) [palette_set_colors()](palette_set_colors)

Define los colores de una paleta dada.

**int** palette_set_colors/colours(**int** color, **int** colores, **int** \*paleta) *-> (nota: solo trabaja en 8bits, solo en modo heredado)*

color (posición en la paleta)

* 0 hasta 255

colores

* 1 hasta 256

### ![icono](imagenes/iconos/16/pal-flaticon.png) [rgb()](rgb)

**uint32**  rgb(**int** r, **int** g, **int** b) *-> (nota: solo trabaja en 16/32bits)*

### ![icono](imagenes/iconos/16/pal-flaticon.png) [rgba()](rgba)

**uint32**  rgba(**int** r, **int** g, **int** b, **int** transparencia) *-> (nota: solo trabaja en 16/32bits)*

### ![icono](imagenes/iconos/16/pal-flaticon.png) [rgbx()](rgbx)

**uint32**  rgbx(**int** r, **int** g, **int** b) *-> (con transparencia = 255, nota: solo trabaja en 16/32bits)*

## ![icono](imagenes/iconos/32/primitiva-flaticon.png) Funciones de primitivas gráficas

### ![icono](imagenes/iconos/16/primitiva-flaticon.png) [draw_delete()](draw_delete)

Elimina una primitiva gráfica dada (o todas).

**int** draw_delete(**int** draw_id)

**int** delete_draw(**int** draw_id) *-> (alias de draw_delete(), solo en modo heredado)*

draw_id

* all_drawing (-1)
* o valor retornado por la función draw()

### ![icono](imagenes/iconos/16/primitiva-flaticon.png) [draw_exists()](draw_exists)

Comprueba si existe o no una primitiva gráfica dada.

**int** draw_exists(**int** draw_id)

### ![icono](imagenes/iconos/16/primitiva-flaticon.png) [draw_fix()](draw_fix)

**int** draw_fix(**int** draw_id, **int** arreglo)

draw_id

* all_drawing (-1)
* o valor retornado por la función draw()

arreglo

* 0 = desarreglar el dibujo
* 1 = arreglar el dibujo

### ![icono](imagenes/iconos/16/primitiva-flaticon.png) [draw_get_alpha()](draw_get_alpha)

Obtiene el valor de transparencia de una primitiva gráfica dada.

**int** draw_get_alpha(**int** draw_id)

### ![icono](imagenes/iconos/16/primitiva-flaticon.png) [draw_get_box()](draw_get_box)

**int** draw_get_box(**int** draw_id, **int** \*x0, **int** \*y0, **int** \*x1, **int** \*y1)

### ![icono](imagenes/iconos/16/primitiva-flaticon.png) [draw_get_color()](draw_get_color)

Obtiene el color de una primitiva gráfica dada.

**uint32**  draw_get_color(**int** draw_id)

### ![icono](imagenes/iconos/16/primitiva-flaticon.png) [draw_get_height()](draw_get_height)

Obtiene la altura de una primitiva gráfica dada.

**int** draw_get_height(**int** draw_id)

### ![icono](imagenes/iconos/16/primitiva-flaticon.png) [draw_get_region()](draw_get_region)

Obtiene la región en la que está una primitiva gráfica dada.

**int** draw_get_region(**int** draw_id)

### ![icono](imagenes/iconos/16/primitiva-flaticon.png) [draw_get_type()](draw_get_type)

Obtiene el valor de tipo (qué tipo de figura geométrica y si tiene relleno), en una primitiva gráfica dada.

**int** draw_get_type(**int** draw_id)

### ![icono](imagenes/iconos/16/primitiva-flaticon.png) [draw_get_visible()](draw_get_visible)

Obtiene si una primitiva gráfica dada es visible o no.

**int** draw_get_visible(**int** draw_id)

### ![icono](imagenes/iconos/16/primitiva-flaticon.png) [draw_get_width()](draw_get_width)

Obtiene la anchura de una primitiva gráfica dada.

**int** draw_get_width(**int** draw_id)

### ![icono](imagenes/iconos/16/primitiva-flaticon.png) [draw_get_x0()](draw_get_x0)

Obtiene el valor x0 de una primitiva gráfica dada.

**int** draw_get_x0(**int** draw_id)

### ![icono](imagenes/iconos/16/primitiva-flaticon.png) [draw_get_x1()](draw_get_x1)

Obtiene el valor x1 de una primitiva gráfica dada.

**int** draw_get_x1(**int** draw_id)

### ![icono](imagenes/iconos/16/primitiva-flaticon.png) [draw_get_y0()](draw_get_y0)

Obtiene el valor y0 de una primitiva gráfica dada.

**int** draw_get_y0(**int** draw_id)

### ![icono](imagenes/iconos/16/primitiva-flaticon.png) [draw_get_y1()](draw_get_y1)

Obtiene el valor y1 de una primitiva gráfica dada.

**int** draw_get_y1(**int** draw_id)

### ![icono](imagenes/iconos/16/primitiva-flaticon.png) [draw_get_z()](draw_get_z)

Obtiene la profundidad de dibujado en pantalla de una primitiva gráfica dada.

**int** draw_get_z(**int** draw_id)

### ![icono](imagenes/iconos/16/primitiva-flaticon.png) [draw_is_fixed()](draw_is_fixed)

**int** draw_is_fixed(**int** draw_id)

### ![icono](imagenes/iconos/16/primitiva-flaticon.png) [draw_is_locked()](draw_is_locked)

Obtiene si una primitiva gráfica dada ha sido bloqueada.

**int** draw_is_locked(**int** draw_id)

### ![icono](imagenes/iconos/16/primitiva-flaticon.png) [draw_lock()](draw_lock)

Bloquea una primitiva gráfica para que no pueda ser modificada o movida.

**int** draw_lock(**int** draw_id)

draw_id

* all_drawing (-1)
* o valor retornado por la función draw()

llame a esto antes de cualquier función draw_set_xxx()

### ![icono](imagenes/iconos/16/primitiva-flaticon.png) [draw_move()](draw_move)

Mueve o modifica los valores una primitiva gráfica dada existente.

**int** draw_move(**int** draw_id, **uint32** color, **int** transparencia **int** x0, **int** y0, **int** x1, **int** y1)

**int** move_draw(**int** draw_id, **uint32** color, **int** transparencia **int** x0, **int** y0, **int** x1, **int** y1) *-> (alias de draw_move(), solo en modo heredado)*

color

* 0 hasta 255 en 8bits
  * (solo en modo heredado)
* 0 hasta 65536 or valor retornado por la función rgb() en 16bits
  * (solo en modo heredado)
* valor retornado por la función rgb o funciones rgba() en 32bits

transparencia

* 0 hasta 15 en 8bits
* 0 hasta 255 en 16/32bits

### ![icono](imagenes/iconos/16/primitiva-flaticon.png) [draw_new()](draw_new)

Crea una nueva primitiva gráfica en una región dada.

**int** draw_new(**int** tipo, **uint32** color, **int** transparencia, **int** region **int** x0, **int** y0, **int** x1, **int** y1)

**int** draw(**int** tipo, **uint32** color, **int** transparencia, **int** region **int** x0, **int** y0, **int** x1, **int** y1) *-> (alias de draw_new(), solo en modo heredado)*

tipo

* 1 = línea
* 2 = rectángulo
* 3 = rectágulo relleno
* 4 = elipse
* 5 = elipse rellena

color

* 0 hasta 255 en 8bits
  * (solo en modo heredado)
* 0 hasta 65535 en 16bits o valores retornado por rgb()
  * (solo en modo heredado)
* 0 hasta 16777215 en 32bits o valores retornado por rgb()

transparencia

* 0 hasta 15 en 8bits
* 0 hasta 255 en 16/32bits

region

* 0 hasta 65536

### ![icono](imagenes/iconos/16/primitiva-flaticon.png) [draw_set_alpha()](draw_set_alpha)

Define el valor de transparencia de una primitiva gráfica dada.

**int** draw_set_alpha(**int** draw_id, **int** transparencia)

draw_id

* all_drawing (-1)
* o valor retornado por la función draw()

transparencia

* 0 hasta 15  en 8 bits
* 0 hasta 255 en 16/32 bits

**int** draw_set_color(**int** draw_id, **uint32** color)

draw_id

* all_drawing (-1)
* o valor retornado por la función draw()

color

* 0 hasta 255 en 8bits
  * (solo en modo heredado)
* 0 hasta 65535 en 16bits o valores retornado por rgb()
  * (solo en modo heredado)
* 0 hasta 16777215 en 32bits o valores retornado por rgb()

### ![icono](imagenes/iconos/16/primitiva-flaticon.png) [draw_set_target()](draw_set_target)

Pinta una primitiva gráfica concreta en un archivo de imagen dado.

**int** draw_set_target(**int** draw_id, **int** archivo_destino, **int** gráfico_destino)

draw_id

* all_drawing (-1)
* o valor retornado por la función draw()

### ![icono](imagenes/iconos/16/primitiva-flaticon.png) [draw_set_region()](draw_set_region)

Coloca una primitiva gráfica concreta en una región concreta.

**int** draw_set_region(**int** draw_id, **int** region)

draw_id

* all_drawing (-1)
* o valor retornado por la función draw()

region

* 0 hasta 65536

### ![icono](imagenes/iconos/16/primitiva-flaticon.png) [draw_set_visible()](draw_set_visible)

Hace visible una primitiva gráfica dada.

**int** draw_set_visible(**int** draw_id, **int** visible)

draw_id

* all_drawing (-1)
* o valor retornado por la función draw()

visible

* 0 = no visible
* 1 = visible

### ![icono](imagenes/iconos/16/primitiva-flaticon.png) [draw_set_z()](draw_set_z)

Define la profundidad de dibujado de una primitiva gráfica dada.

**int** draw_set_z(**int** draw_id, **int** z)

draw_id

* all_drawing (-1)
* o valor retornado por la función draw()

z

* **int** 32 rango

### ![icono](imagenes/iconos/16/primitiva-flaticon.png) [draw_unlock()](draw_unlock)

Desbloquea una primitiva gráfica dada.

**int** draw_unlock(**int** draw_id)

draw_id

* all_drawing (-1)
* o valor retornado por la función draw_new/draw()

llama a esto si no quieres bloquear

## ![icono](imagenes/iconos/32/region-flaticon.png) Funciones de regiones

### ![icono](imagenes/iconos/16/region-flaticon.png) [region_define()](region_define)

Define una nueva región en la pantalla.

**int** region_define(**int** region, **int** x, **int** y, **int** w, **int** h)

**int** define_region(**int** region, **int** x, **int** y, **int** w, **int** h) *-> (alias de region_define(), solo en modo heredado)*

region

* 0 hasta 65536

### ![icono](imagenes/iconos/16/region-flaticon.png) [region_get_box()](region_get_box)

**int** region_get_box(**int** region, **int** \*x0, **int** \*y0, **int** \*x1, **int** \*y1)

### ![icono](imagenes/iconos/16/region-flaticon.png) [region_get_height()](region_get_height)

Obtiene la altura de una región dada.

**int** region_get_height(**int** region)

### ![icono](imagenes/iconos/16/region-flaticon.png) [region_get_width()](region_get_width)

Obtiene la anchura de una región dada.

**int** region_get_width(**int** region)

### ![icono](imagenes/iconos/16/region-flaticon.png) [region_get_x0()](region_get_x0)

Obtiene la posición x0 de una región dada.

**int** region_get_x0(**int** region)

### ![icono](imagenes/iconos/16/region-flaticon.png) [region_get_x1()](region_get_x1)

Obtiene la posición x1 de una región dada.

**int** region_get_x1(**int** region)

### ![icono](imagenes/iconos/16/region-flaticon.png) [region_get_y0()](region_get_y0)

Obtiene la posición y0 de una región dada.

**int** region_get_y0(**int** region)

### ![icono](imagenes/iconos/16/region-flaticon.png) [region_get_y1()](region_get_y1)

Obtiene la posición y1 de una región dada.

**int** region_get_y1(**int** region)

### ![icono](imagenes/iconos/16/region-flaticon.png) [region_is_defined()](region_is_defined)

Obtiene si una región dada ha sido definida o no.

**int** region_is_defined(**int** region)

### ![icono](imagenes/iconos/16/region-flaticon.png) [region_is_out()](region_is_out)

Obtiene si un proceso ha salido de una región dada.

**int** region_is_out(**int** process_id, **int** region)

**int** region_is_out(**int** process_id, **int** x, **int** y, **int** width, **int** height) *-> (overload 1)*

**int** out_region(**int** process_id, **int** region) *-> (alias de region_is_out(), solo en modo heredado)*

region

* 0 hasta 65536

### ![icono](imagenes/iconos/16/region-flaticon.png) [region_is_xout()](region_is_xout)

Obtiene si un proceso ha salido del eje X de una región dada.

**real32**  region_is_xout(**int** process_id, **int** region)

**real32**  region_is_xout(**int** process_id, **int** x, **int** y, **int** width, **int** height) *-> (overload 1)*

region

* 0 hasta 65536

### ![icono](imagenes/iconos/16/region-flaticon.png) [region_undefine()](region_undefine)

Elimina una región existente.

**int** region_undefine(**int** region)

region

* 0 hasta 65536

## ![icono](imagenes/iconos/32/interaccion-flaticon.png) Funciones de interacción de procesos

### ![icono](imagenes/iconos/16/interaccion-flaticon.png) [advance()](advance)

Avanza el proceso en su ángulo (el que indique la variable local angle) tantos puntos como indique la expresión (distancia) pasada como parámetro.

**int** advance(**int** distancia)

**int** advance(**real32** distancia) *-> (overload 1)*

**int** advance(**int** process_id, **int** distancia) *-> (overload 2)*

**int** advance(**int** process_id, **real32** distancia) *-> (overload 3)*

### ![icono](imagenes/iconos/16/interaccion-flaticon.png) [collision()](collision)

Obtiene si hay una colisión de imágenes de tipo pixel entre dos procesos. Para colisiones de tipo caja usar la función [overlap()](overlap)

**int** collision(**int** process_id)

**int** collision(type process)

**int** collision(**int** process_id, **int** process_id_colisión) *-> (overload 1)*

**int** collision(**int** process_id, type process_collision)

**int** collision(**int** x, **int** y, type process) *-> (overload 2)*

**int** collision(**int** x, **int** y, **int** process_id)

### ![icono](imagenes/iconos/16/interaccion-flaticon.png) [collision_get_alphathreshold()](collision_get_alphathreshold)

**int** collision_get_alphathreshold()

### ![icono](imagenes/iconos/16/interaccion-flaticon.png) [collision_set_alphathreshold()](collision_set_alphathreshold)

**int** collision_set_alphathreshold(**int** límite)

límite

* 0 hasta 254

### ![icono](imagenes/iconos/16/interaccion-flaticon.png) [get_angle()](get_angle)

Obtiene el ángulo hacia otro proceso.

**int** get_angle(**int** process_id)

**int** get_angle(**int** process_id1, **int** process_id2) *-> (overload 1)*

### ![icono](imagenes/iconos/16/interaccion-flaticon.png) [get_dist()](get_dist)

Devuelve la distancia desde el proceso actual (el que llamó a esta función) hasta el proceso cuyo código identificador se le pasa como parámetro.

**int** get_dist(**int** process_id)

**int** get_dist(**int** process_id1, **int** process_id2) *-> (overload 1)*

### ![icono](imagenes/iconos/16/interaccion-flaticon.png) [overlap()](overlap)

Detecta si hay una colisión de tipo caja entre imágenes. Para colisiones de tipo pixel usar la función [collision()](collision)

**int** overlap(**int** process_id)

**int** overlap(type process)

**int** overlap(**int** process_id, **int** process_id_overlap) *-> (overload 1)*

**int** overlap(**int** process_id, type process_overlap)

**int** overlap(**int** x, **int** y, type process) *-> (overload 2)*

**int** overlap(**int** x, **int** y, **int** process_id)

### ![icono](imagenes/iconos/16/interaccion-flaticon.png) [xadvance()](xadvance)

Avanza el proceso en el ángulo indicado tantos puntos como indique la distancia indicada como parámetro.

**int** xadvance(**int** ángulo, **int** distancia)

**int** xadvance(**real32** ángulo, **real32** distancia) *-> (overload 1)*

**int** xadvance(**int** process_id, **int** ángulo, **int** distancia) *-> (overload 2)*

**int** xadvance(**int** process_id, **real32** ángulo, **real32** distancia) *-> (overload 3)*

## ![icono](imagenes/iconos/32/pantalla_completa-flaticon.png) Funciones de inicialización

### ![icono](imagenes/iconos/16/pantalla_completa-flaticon.png) [mode_change()](mode_change)

Cambia el modo de pantalla.

**int** mode_change(**int** flagsmode)

**int** mode_change(**int** flagsmode, **int** tasarefresco) *-> (overload 1)*

flagsmode combinación de lo siguiente

* mode_window (1)
* mode_fullscreen (2)
* mode_donotcenterwindow (4)
* mode_centerwindow (8)
* mode_donotcentermouse( 16)
* mode_centermouse (32)
* mode_donotfade (64)
* mode_fade (128)
* mode_buffercopy (1024)
* mode_bufferflip (2048)
* mode_donotwaitvsync (4096)
* mode_waitvsync (8192)

tasarefresco

* mode_rate_default (0)
* mode_rate_60 (60)
* mode_rate_70 (70)
* mode_rate_75 (75)
* mode_rate_100 (100)
* mode_rate_150 (150)
* mode_rate_200 (200)
* u otro frame_rate devuelto por struct video_rates.rate y soportado por la resolución de pantalla

### ![icono](imagenes/iconos/16/pantalla_completa-flaticon.png) [mode_exists()](mode_exists)

Obtiene si el modo de pantalla existe. No todas las tarjetas gráficas (o pantallas permiten) los mismos modos de pantalla.

**int** mode_exists(**int** ancho, **int** alto) *-> (solo modo moderno)*

**int** mode_exists(**int** ancho, **int** alto, **int** tasarefresco) *-> (overload, solo modo moderno)*

**int** mode_exists(**int** ancho, **int** alto, **int** bpp) *-> (solo en modo heredado)*

**int** mode_exists(**int** ancho, **int** alto, **int** bpp, **int** tasarefresco) *-> (overload, solo en modo heredado)*

bpp

* (solo en modo heredado)
* 8, 16 o 32

frame_rate

* mode_rate_default (0)
* mode_rate_60 (60)
* mode_rate_70 (70)
* mode_rate_75 (75)
* mode_rate_100 (100)
* mode_rate_150 (150)
* mode_rate_200 (200)
* u otro frame_rate devuelto por struct video_rates.rate y soportado por la resolución de pantalla

### ![icono](imagenes/iconos/16/pantalla_completa-flaticon.png) [mode_get_bpp()](mode_get_bpp)

Obtiene los pixels por pulgada del modo de pantalla

**int** mode_get_bpp() *(solo en modo heredado)*

### ![icono](imagenes/iconos/16/pantalla_completa-flaticon.png) [mode_get_bufferbehaviour()](mode_get_bufferbehaviour)

Obtiene el comportamiento prefijado en el buffer de modo de pantalla

**int** mode_get_bufferbehaviour()

### ![icono](imagenes/iconos/16/pantalla_completa-flaticon.png) [mode_get_filter()](mode_get_filter)

Obtiene el filtro usado en el modo de pantalla

**int** mode_get_filter(**int** tipodefiltro)

tipodefiltro

* filter_scaletype (0)
* filter_scanlinetype (1)
* filter_scanlinepercent (2)

### ![icono](imagenes/iconos/16/pantalla_completa-flaticon.png) [mode_get_height()](mode_get_height)

Obtiene la altura del modo de pantalla

**int** mode_get_height()

### ![icono](imagenes/iconos/16/pantalla_completa-flaticon.png) [mode_get_rate()](mode_get_rate)

Obtiene la tasa de refresco del modo de pantalla

**int** mode_get_rate()

### ![icono](imagenes/iconos/16/pantalla_completa-flaticon.png) [mode_get_realheight()](mode_get_realheight)

Obtiene el valor real de la altura en el modo de pantalla

**int** mode_get_realheight()

### ![icono](imagenes/iconos/16/pantalla_completa-flaticon.png) [mode_get_realwidth()](mode_get_realwidth)

Obtiene el valor real de la anchura del modo de pantalla

**int** mode_get_realwidth()

### ![icono](imagenes/iconos/16/pantalla_completa-flaticon.png) [mode_get_renderer()](mode_get_renderer)

Obtiene el tipo de renderizador usado en el modo de pantalla

**int** mode_get_renderer(**int** renderizador_tipo)

renderizador_tipo

* renderer_driver (0)
* renderer_simd (1)

### ![icono](imagenes/iconos/16/pantalla_completa-flaticon.png) [mode_get_type()](mode_get_type)

Obtiene (en los valores del modo de pantalla) el tipo

**int** mode_get_type()

### ![icono](imagenes/iconos/16/pantalla_completa-flaticon.png) [mode_get_vsync()](mode_get_vsync)

**int** mode_get_vsync()

Obtiene los valores que tiene fijados la sincronización vertical

### ![icono](imagenes/iconos/16/pantalla_completa-flaticon.png) [mode_get_width()](mode_get_width)

**int** mode_get_width()

Obtiene el modo de pantalla

### ![icono](imagenes/iconos/16/pantalla_completa-flaticon.png) [mode_is_emulated()](mode_is_emulated)

**int** mode_is_emulated()

### ![icono](imagenes/iconos/16/pantalla_completa-flaticon.png) [mode_set()](mode_set)

Define el modo de pantalla

**int** mode_set(**int** ancho, **int** alto)

**int** mode_set(**int** ancho, **int** alto, **int** flagsmode) *-> (overload 1)*

**int** mode_set(**int** ancho, **int** alto, **int** flagsmode **int** tasarefresco) *-> (overload 2)*

**int** mode_set(**int** ancho, **int** alto, **int** bpp, **int** flagsmode **int** escaladotipo, **int** scanlineflags) *-> (overload 5)*

**int** mode_set(**int** ancho, **int** alto, **int** bpp, **int** flagsmode **int** tasarefresco, **int** escaladotipo, **int** scanlineflags) *-> (overload 6)*

**int** mode_set(**int** modo) *(solo en modo heredado)*

**int** mode_set(**int** ancho, **int** alto) *-> (overload 1, solo en modo heredado)*

**int** mode_set(**int** ancho, **int** alto, **int** bpp) *-> (overload 2, solo en modo heredado)*

**int** mode_set(**int** ancho, **int** alto, **int** bpp, **int** flagsmode) *-> (overload 3, solo en modo heredado)*

**int** mode_set(**int** ancho, **int** alto, **int** bpp, **int** flagsmode **int** tasarefresco) *-> (overload 4, solo en modo heredado)*

**int** mode_set(**int** ancho, **int** alto, **int** bpp, **int** flagsmode **int** escaladotipo, **int** scanlineflags) *-> (overload 5, solo en modo heredado)*

**int** mode_set(**int** ancho, **int** alto, **int** bpp, **int** flagsmode **int** tasarefresco, **int** escaladotipo, **int** scanlineflags) *-> (overload 6, solo en modo heredado)*

**int** set_mode(**int** modo) *-> (alias de mode_set(), solo en modo heredado)*

modo

(solo en modo heredado)

* m320x200 (320200)
* m320x240 (320240)
* m320x400 (320400)
* m360x240 (360240)
* m360x360 (360360)
* m376x282 (376282)
* m400x300 (400300)
* m512x384 (512384)
* m640x400 (640400)
* m640x480 (640480)
* m800x600 (800600)
* m848x480 (848480)
* m960x600 (960600)
* m1024x768 (1024768)
* m1152x864 (1152864)
* m1280x720 (1280720)
* m1280x768 (1280768)
* m1280x800 (1280800)
* m1280x960 (1280960)
* m1280x1024 (12801024)

bpp

(solo en modo heredado)

* 8, 16 or 32

flagsmode combinación de lo siguiente

* mode_window (1)
  * modo ventana
* mode_fullscreen (2)
  * modo pantalla completa
* mode_donotcenterwindow (4)
  * modo ventana no centrada
* mode_centerwindow (8)
  * modo ventana centrada
* mode_donotcentermouse (16)
  * modo no centrar ratón
* mode_centermouse (32)
  * modo centrar ratón
* mode_donotfade (64)
  * modo no fade (no desteñir)
* mode_fade (128)
  * modo fade (desteñir)
* mode_buffercopy (1024)
  * modo copiar al buffer
* mode_bufferflip (2048)
  * modo volcar desde el bufer
* mode_donotwaitvsync (4096)
  * modo no esperar a sincronización vertical
* mode_waitvsync (8192)
  * modo esperar a sincronización vertical

tasarefresco

* mode_rate_default (0)
* mode_rate_60 (60)
* mode_rate_70 (70)
* mode_rate_75 (75)
* mode_rate_100 (100)
* mode_rate_150 (150)
* mode_rate_200 (200)
* u otro frame_rate devuelto por struct video_rates.rate y soportado por la resolución de pantalla

escaladotipo

* filter_scale_noscale (0)
  * filtro sin escalado
* filter_scale_nearest2x (1)
  * filtro escalado cercano2x
* filter_scale_scale2x (2)
  * filtro escala2x

scanlineflags combinación de lo siguiente

* filter_scanline_noscanline (0)
  * filtro sin líneas de escaneo
* filter_scanline_1x (1)
  * filtro líneas de escaneo 1x
* filter_scanline_25percent (16)
  * filtro líneas de escaneo 25\%
* filter_scanline_50percent (32)
  * filtro líneas de escaneo 50\%
* filter_scanline_75percent (64)
  * filtro líneas de escaneo 75\%
* filter_scanline_100percent (128)
  * filtro líneas de escaneo 100\%

### ![icono](imagenes/iconos/16/pantalla_completa-flaticon.png) [mode_set_filter()](mode_set_filter)

**int** mode_set_filter(**int** escaladotipo)

**int** mode_set_filter(**int** escaladotipo, scanlineflags) *-> (overload 1)*

escaladotipo

* filter_scale_noscale (0)
  * filtro sin escalado
* filter_scale_nearest2x (1)
  * filtro escalado cercano2x
* filter_scale_scale2x (2)
  * filtro escala2x

scanlineflags combinación de lo siguiente

* filter_scanline_noscanline (0)
  * filtro sin escalado
* filter_scanline_1x (1)
  * filtro escalado 1x
* filter_scanline_25percent (16)
  * *-> (trabaja solo en 16/32bits)*
  * filtro líneas de escaneo 25\%
* filter_scanline_50percent (32)
  * *-> (trabaja solo en 16/32bits)*
  * filtro líneas de escaneo 50\%
* filter_scanline_75percent (64)
  * *-> (trabaja solo en 16/32bits)*
  * filtro líneas de escaneo 75\%
* filter_scanline_100percent (128)
  * filtro líneas de escaneo 100\%

### ![icono](imagenes/iconos/16/pantalla_completa-flaticon.png) [mode_set_renderer()](mode_set_renderer)

Define el modo de renderizado.

**int** mode_set_renderer(**int** renderer_driver)
**int** mode_set_renderer(**int** renderer_driver, **int** renderer_simd) *-> (overload 1)*

renderer_driver

* renderer_driver_autodetect (-1)
* renderer_driver_software (1)
  * (solo en modo heredado)
* renderer_driver_simd (2)
  * (solo en modo heredado)
* renderer_driver_opengl (1)
  * (solo modo moderno)
* renderer_driver_opengl_with_simd (2)
  * (solo modo moderno)

renderer_simd

* renderer_simd_autodetect (-1)
* renderer_simd_none (0)
* renderer_simd_mmx (1)

### ![icono](imagenes/iconos/16/pantalla_completa-flaticon.png) [virtualresolution_get_aspectratio()](virtualresolution_get_aspectratio)

Resolución virtual, retorna la relación de aspecto.

**int** virtualresolution_get_aspectratio()

### ![icono](imagenes/iconos/16/pantalla_completa-flaticon.png) [virtualresolution_get_height()](virtualresolution_get_height)

Resolución virtual, retorna la altura.

**int** virtualresolution_get_height()

### ![icono](imagenes/iconos/16/pantalla_completa-flaticon.png) [virtualresolution_get_ratioheight()](virtualresolution_get_ratioheight)

Resolución virtual, retorna la relación de aspecto de la altura.

**int** virtualresolution_get_ratioheight()

### ![icono](imagenes/iconos/16/pantalla_completa-flaticon.png) [virtualresolution_get_ratiowidth()](virtualresolution_get_ratiowidth)

Resolución virtual, retorna la relación de aspecto de la anchura.

**int** virtualresolution_get_ratiowidth()

### ![icono](imagenes/iconos/16/pantalla_completa-flaticon.png) [virtualresolution_get_width()](virtualresolution_get_width)

Resolución virtual, retorna la anchura.

**int** virtualresolution_get_width()

### ![icono](imagenes/iconos/16/pantalla_completa-flaticon.png) [virtualresolution_get_xoffset()](virtualresolution_get_xoffset)

**int** virtualresolution_get_xoffset()

### ![icono](imagenes/iconos/16/pantalla_completa-flaticon.png) [virtualresolution_get_yoffset()](virtualresolution_get_yoffset)

**int** virtualresolution_get_yoffset()

### ![icono](imagenes/iconos/16/pantalla_completa-flaticon.png) [virtualresolution_is_emulated()](virtualresolution_is_emulated)

**int** virtualresolution_is_emulated()

### ![icono](imagenes/iconos/16/pantalla_completa-flaticon.png) [virtualresolution_set()](virtualresolution_set)

Define una resolución de pantalla de manera virtual.

**int** virtualresolution_set(**int** virtual_ancho, **int** virtual_alto,
**int** correction_relacionaspecto, **int** modoactivo)

correction_relacionaspecto

* 0 = relación de aspecto desactivada
* 1 = relación de aspecto activada

modoactivo

* 0 = establezca la resolución virtual en la siguiente llamada mode_set()
* 1 = establezca la resolución virtual inmediatamente (usando el mode_set() anterior)

### ![icono](imagenes/iconos/16/pantalla_completa-flaticon.png) [set_fps()](set_fps)

Establece la cantidad de fps (frames por segundo).

**int** set_fps(**int** nfps, **int** saltos)

nfps

* max_fps (0)
* min_fps (1)
* default_fps (24)
* o 0 hasta 1000

saltos

* no_jump (0)
  * (sin saltos)
* min_jump (1)
  * (con saltos al mínimo)
* max_jump (100)
  * (con saltos al máximo)
* o 0 hasta 100

## ![icono](imagenes/iconos/32/imagen-flaticon.png) Comportamiento de la carga de imágenes

### ![icono](imagenes/iconos/16/imagen-flaticon.png) [graphicloader_get_behaviour()](graphicloader_get_behaviour)

Retorna el comportamiento del gestor de carga de archivos.

**int** graphicloader_get_behaviour() (solo modo moderno)

### ![icono](imagenes/iconos/16/imagen-flaticon.png) [graphicloader_set_behaviour()](graphicloader_set_behaviour)

Establece el comportamiento del gestor de carga de archivos.

**int** graphicloader_set_behaviour(**int** tipo_comportamiento) (solo modo moderno)

tipo_comportamiento

* graphicloading_for_hardwareusage (1)
  * para uso por hardware
* graphicloading_for_softwareusage (2)
  * para uso por software

## ![icono](imagenes/iconos/32/informacion-flaticon.png) ![icono](imagenes/iconos/16/2d-flaticon.png) Información de la librería gráfica

### ![icono](imagenes/iconos/16/informacion-flaticon.png) ![icono](imagenes/iconos/16/primitiva-flaticon.png) [graphiclib_get_drawsfixed()](graphiclib_get_drawsfixed)

Retorna las primitivas gráficas fijadas.

**int** graphiclib_get_drawsfixed()

### ![icono](imagenes/iconos/16/informacion-flaticon.png) ![icono](imagenes/iconos/16/primitiva-flaticon.png) [graphiclib_get_drawslocked()](graphiclib_get_drawslocked)

Retorna las primitivas gráficas bloqueadas.

**int** graphiclib_get_drawslocked()

### ![icono](imagenes/iconos/16/informacion-flaticon.png) ![icono](imagenes/iconos/16/primitiva-flaticon.png) [graphiclib_get_drawspainted()](graphiclib_get_drawspainted)

Retorna las primitivas gráficas pintadas.

**int** graphiclib_get_drawspainted()

### ![icono](imagenes/iconos/16/informacion-flaticon.png) ![icono](imagenes/iconos/16/fpg_editor.png) [graphiclib_get_fpgsloaded()](graphiclib_get_fpgsloaded)

Retorna los archivos fpg cargados.

**int** graphiclib_get_fpgsloaded()

### ![icono](imagenes/iconos/16/informacion-flaticon.png) ![icono](imagenes/iconos/16/map_editor.png) [graphiclib_get_mapsloaded()](graphiclib_get_mapsloaded)

Retorna los archivos map cargados.

**int** graphiclib_get_mapsloaded()

### ![icono](imagenes/iconos/16/informacion-flaticon.png) ![icono](imagenes/iconos/16/region-flaticon.png) [graphiclib_get_regionsdefined()](graphiclib_get_regionsdefined)

Retorna las regiones definidas.

**int** graphiclib_get_regionsdefined()

## ![icono](imagenes/iconos/32/pantalla_completa-flaticon.png) Gráficos comunes

## ![icono](imagenes/iconos/16/pantalla_completa-flaticon.png) Constantes de gráficos comunes

* min_fps (1)
* default_fps (24)
* max_fps (0)
* no_jump (0)
* min_jump (1)
* max_jump (100)

## ![icono](imagenes/iconos/16/pantalla_completa-flaticon.png) Variables de gráficos comunes

* **int** fps (= 0)
* **int** height (= 0) *-> (local)*

## ![icono](imagenes/iconos/32/input-flaticon.png) Entrada (input)

## ![icono](imagenes/iconos/32/input-flaticon.png) Constantes de entrada

## ![icono](imagenes/iconos/32/teclado-flaticon.png) Constantes de teclado

* _esc (1)
* _f1 (59)
* _f2 (60)
* _f3 (61)
* _f4 (62)
* _f5 (63)
* _f6 (64)
* _f7 (65)
* _f8 (66)
* _f9 (67)
* _f10 (68)
* _f11 (87)
* _f12 (88)
* _prn_scr (55)
* _scroll_lock (70)
* _wave (41)
* _1 (2)
* _2 (3)
* _3 (4)
* _4 (5)
* _5 (6)
* _6 (7)
* _7 (8)
* _8 (9)
* _9 (10)
* _0 (11)
* _minus (12)
* _plus (13)
* _backspace (14)
* _tab (15)
* _q (16)
* _w (17)
* _e (18)
* _r (19)
* _t (20)
* _y (21)
* _u (22)
* _i (23)
* _o (24)
* _p (25)
* _l_bracket (26)
* _r_bracket (27)
* _enter (28)
* _caps_lock (58)
* _a (30)
* _s (31)
* _d (32)
* _f (33)
* _g (34)
* _h (35)
* _j (36)
* _k (37)
* _l (38)
* _semicolon (39)
* _apostrophe (40)
* _backslash (43)
* _l_shift (42)
* _z (44)
* _x (45)
* _c (46)
* _v (47)
* _b (48)
* _n (49)
* _m (50)
* _comma (51)
* _point (52)
* _slash (53)
* _r_shift (54)
* _control (29)
* _alt (56)
* _space (57)
* _ins (82)
* _home (71)
* _pgup (73)
* _del (83)
* _end (79)
* _pgdn (81)
* _up (72)
* _down (80)
* _left (75)
* _right (77)
* _num_lock (69)
* _c_backslash (53)
* _c_asterisk (55)
* _c_minus (74)
* _c_home (71)
* _c_up (72)
* _c_pgup (73)
* _c_left (75)
* _c_center (76)
* _c_right (77)
* _c_end (79)
* _c_down (80)
* _c_pgdn (81)
* _c_ins (82)
* _c_del (83)
* _c_plus (78)
* _c_enter (28)
* _less (86)
* _shift (190)
* _l_alt (193)
* _r_alt (184)
* _l_control (192)
* _r_control (157)
* _oem_102 (86)
* _pause (197)
* _meta (218)
* _l_meta (219)
* _r_meta (220)
* _alt_x (1000)
* _command_q (1001)

## ![icono](imagenes/iconos/32/raton-flaticon.png) Constantes de ratón

* mouse_status_off (0)
* mouse_status_on (1)

## ![icono](imagenes/iconos/32/gamepad-flaticon.png) Constantes de joystick (o gamepad)

* joy_button1 (0)
* joy_button2 (1)
* joy_button3 (2)
* joy_button4 (3)
* joy_button5 (4)
* joy_button6 (5)
* joy_button7 (6)
* joy_button8 (7)
* joy_button9 (8)
* joy_button10 (9)
* joy_button11 (10)
* joy_button12 (11)
* joy_button13 (12)
* joy_button14 (13)
* joy_button15 (14)
* joy_button16 (15)
* joy_button17 (16)
* joy_button18 (17)
* joy_button19 (18)
* joy_button20 (19)
* joy_button21 (20)
* joy_button22 (21)
* joy_button23 (22)
* joy_button24 (23)
* joy_button25 (24)
* joy_button26 (25)
* joy_button27 (26)
* joy_button28 (27)
* joy_button29 (28)
* joy_button30 (29)
* joy_button31 (30)
* joy_button32 (31)
* joy_axis_x (0)
* joy_axis_y (1)
* joy_axis_z  (2)
* joy_axis_r (3)
* joy_axis_u (4)
* joy_axis_v (5)
* joy_hat1 (0)
* joy_hat2 (1)
* joy_hat3 (2)
* joy_hat4 (3)
* joy_hat_notavailable (-1)
* joy_hat_centered ( 0)
* joy_hat_up ( 1)
* joy_hat_right ( 2)
* joy_hat_down ( 4)
* joy_hat_left ( 8)
* joy_hat_rightup ( 3)
* joy_hat_rightdown ( 6)
* joy_hat_leftdown (12)
* joy_hat_leftup ( 9)
* joy_status_off (0)
* joy_status_on (1)
* joy_status_forced (2)

## ![icono](imagenes/iconos/32/input-flaticon.png) Variables de entrada

* ![icono](imagenes/iconos/16/teclado-flaticon.png) **int** ascii (= 0)
* ![icono](imagenes/iconos/16/teclado-flaticon.png) **int** scan_code (= 0)
* ![icono](imagenes/iconos/16/teclado-flaticon.png) **int** shift_status (= 0)
* ![icono](imagenes/iconos/16/raton-flaticon.png) **int** mouse_status (= 1)
  * valores
    * mouse_status_off (0)
    * mouse_status_on (1)
* ![icono](imagenes/iconos/16/gamepad-flaticon.png) **int** joy_filter (= 10)
* ![icono](imagenes/iconos/16/gamepad-flaticon.png) **int** joy_status (= 1)
  * valores
    * joy_status_off (0)
    * joy_status_on (1)
    * joy_status_forced (2)

### ![icono](imagenes/iconos/16/raton-flaticon.png) struct mouse

* render_entity render
* **int**  left  (= 0)
* **int**  middle (= 0)
* **int**  right  (= 0)
* **int**  cursor (= 0)
* **int**  speed  (= 2)
* **int**  wheelup (= 0)
* **int**  wheeldown (= 0)
* **int**  wheelroll (= 0)
* **int**  angle  (= 0) *-> (solo en modo heredado)*
* **int**  size  (= 100)  *-> (solo en modo heredado)*
  
end

### ![icono](imagenes/iconos/16/gamepad-flaticon.png) struct joy[8]

* **int** left (= 0)
* **int** right (= 0)
* **int** up (= 0)
* **int** down (= 0)
* **int** button1 (= 0)
* **int** button2 (= 0)
* **int** button3 (= 0)
* **int** button4 (= 0)
* **int** button5 (= 0)
* **int** button6 (= 0)
* **int** button7 (= 0)
* **int** button8 (= 0)
* **int** button9 (= 0)
* **int** button10 (= 0)
* **int** button11 (= 0)
* **int** button12 (= 0)
* **int** button13 (= 0)
* **int** button14 (= 0)
* **int** button15 (= 0)
* **int** button16 (= 0)
* **int** button17 (= 0)
* **int** button18 (= 0)
* **int** button19 (= 0)
* **int** button20 (= 0)
* **int** button21 (= 0)
* **int** button22 (= 0)
* **int** button23 (= 0)
* **int** button24 (= 0)
* **int** button25 (= 0)
* **int** button26 (= 0)
* **int** button27 (= 0)
* **int** button28 (= 0)
* **int** button29 (= 0)
* **int** button30 (= 0)
* **int** button31 (= 0)
* **int** button32 (= 0)
  
end

## ![icono](imagenes/iconos/32/input-flaticon.png) Funciones de entrada (input)

## ![icono](imagenes/iconos/32/teclado-flaticon.png) Gestión del teclado

## ![icono](imagenes/iconos/32/teclado-flaticon.png) Funciones del gestor de teclado

### ![icono](imagenes/iconos/16/teclado-flaticon.png) [key_disable_shortcut()](key_disable_shortcut)

Atajo de desactivación de teclas.

**int** key_disable_shortcut(**int** atajo)

### ![icono](imagenes/iconos/16/teclado-flaticon.png) [key_enable_shortcut()](key_enable_shortcut)

Atajo de activación de teclas.

**int** key_enable_shortcut(**int** atajo)

### ![icono](imagenes/iconos/16/teclado-flaticon.png) [keydown()](keydown)

Pulsación de tecla.

**int** keydown(**int** códigotecla)

**int** key(**int** códigotecla) *(alias de keydown()) (solo en modo heredado)*

códigotecla

* usar una de las constantes de entrada de teclado

## ![icono](imagenes/iconos/32/raton-flaticon.png) Gestión del ratón a través del sistema operativo

### ![icono](imagenes/iconos/16/raton-flaticon.png) [mouseos_hide()](mouseos_hide)

Esconde el ratón.

**int** mouseos_hide()

### ![icono](imagenes/iconos/16/raton-flaticon.png) [mouseos_is_visible()](mouseos_is_visible)

Comprueba si el ratón está visible.

**int** mouseos_is_visible()

### ![icono](imagenes/iconos/16/raton-flaticon.png) [mouseos_show()](mouseos_show)

Muestra el ratón.

**int** mouseos_show()

## ![icono](imagenes/iconos/32/gamepad-flaticon.png) Gestión de joystick (o gamepad)

### ![icono](imagenes/iconos/16/gamepad-flaticon.png) [joy_axis_exists()](joy_axis_exists)

Comprueba si un eje existe.

**int** joy_axis_exists(**int** joy, **int** eje)

eje

* joy_axis_x (0)
* joy_axis_y (1)
* joy_axis_z (2)
* joy_axis_r (3)
* joy_axis_u (4)
* joy_axis_v (5)

### ![icono](imagenes/iconos/16/gamepad-flaticon.png) [joy_get_button()](joy_get_button)

Retorna si se ha pulsado un botón concreto.

**int** joy_get_button(**int** botón)

**int** joy_get_button(**int** joy, **int** botón) *-> (overload 1)*

**int** get_joy_button(**int** botón) *-> (alias de joy_get_button())*

### ![icono](imagenes/iconos/16/gamepad-flaticon.png) [joy_get_forcefeedback()](joy_get_forcefeedback)

Obtiene alimentación forzada. Usado para la vibración del mando (si la tiene).

**int** joy_get_forcefeedback(**int** joy)

### ![icono](imagenes/iconos/16/gamepad-flaticon.png) [joy_get_hat()](joy_get_hat)

Retorna si se ha pulsado una dirección de las palancas del mando.

**int** joy_get_hat(**int** joy, **int** hat)

hat

* joy_hat1 (0)
* joy_hat2 (1)
* joy_hat3 (2)
* joy_hat4 (3)

### ![icono](imagenes/iconos/16/gamepad-flaticon.png) [joy_get_model()](joy_get_model)

Obtiene el modelo de mando o joystick.

**string**  joy_get_model(**int** joy)

### ![icono](imagenes/iconos/16/gamepad-flaticon.png) [joy_get_name()](joy_get_name)

Obtiene el nombre del mando o joystick.

**string**  joy_get_name(**int** joy)

### ![icono](imagenes/iconos/16/gamepad-flaticon.png) [joy_get_numaxes()](joy_get_numaxes)

Obtiene el número de ejes del mando o joystick.

**int** joy_get_numaxes(**int** joy)

### ![icono](imagenes/iconos/16/gamepad-flaticon.png) [joy_get_numbuttons()](joy_get_numbuttons)

Obtiene el número de botones del mando o joystick.

**int** joy_get_numbuttons(**int** joy)

### ![icono](imagenes/iconos/16/gamepad-flaticon.png) [joy_get_numhats()](joy_get_numhats)

Obtiene el número de palancas del mando o joystick.

**int** joy_get_numhats(**int** joy)

### ![icono](imagenes/iconos/16/gamepad-flaticon.png) [joy_get_position()](joy_get_position)

Obtiene la posición del eje del mando o joystick.

**int** joy_get_position(**int** eje)

**int** joy_get_position(**int** joy, **int** eje) *-> (overload 1)*

**int** get_joy_position(**int** eje) *-> (alias de joy_get_position())*

ejes

* joy_axis_x (0)
* joy_axis_y (1)
* joy_axis_z (2)
* joy_axis_r (3)
* joy_axis_u (4)
* joy_axis_v (5)

## ![icono](imagenes/iconos/32/informacion-flaticon.png) ![icono](imagenes/iconos/16/input-flaticon.png) Información de la librería de entrada

### ![icono](imagenes/iconos/16/informacion-flaticon.png) ![icono](imagenes/iconos/16/raton-flaticon.png) [inputlib_get_mouseavailable()](inputlib_get_mouseavailable)

Obtiene si hay un ratón disponible.

**int** inputlib_get_mouseavailable()

### ![icono](imagenes/iconos/16/informacion-flaticon.png) ![icono](imagenes/iconos/16/gamepad-flaticon.png) [inputlib_get_joysconnected()](inputlib_get_joysconnected)

Obtiene cuántos mandos o joysticks están conectados.

**int** inputlib_get_joysconnected()

---

## Aquí irán: Matemáticas

Se introducirá la información correspondiente al módulo math de matemáticas.

...

...

...

...

...

---

## ![icono](imagenes/iconos/32/mode7-evilpeibol.png) Mode7

## ![icono](imagenes/iconos/32/mode7-evilpeibol.png) Constantes de mode7

* all_mode7 (-1)
* c_m7 (2)
* m7fog_none (0)
* m7fog_linear (1)
* m7fog_quad (2)
* m7fog_cubic (3)
* m7fog_quart (4)
* m7fog_quint (5)
* m7fog_sine (6)
* m7fog_exp (7)
* m7fog_circ (8)

## ![icono](imagenes/iconos/32/mode7-evilpeibol.png) Variables de mode7

* int m7_height (= 0) *-> (local, alias de height)*
* int m7_angle (= 0) *-> (local)*
* int m7_fog (= 1) *-> (local)*

### ![icono](imagenes/iconos/16/mode7-evilpeibol.png) struct m7[10]

* **int** camera (= 0)
* **int** height (= 32)
* **int** distance (= 64)
* **int** horizon (= 0)
* **int** focus (= 256)
* **int** z (= 256)
* **uint32** color (= 0)
* **int** visible (= 1)
* **int** fog (= 0, solo trabaja en 16/32 bits)
* **uint32** fogcolor (= 0)
* **real32** fogdensity (= 0.5)
* **int** filter (= 0) (solo modo moderno)

end

## ![icono](imagenes/iconos/32/mode7-evilpeibol.png) Funciones de Mode7

### ![icono](imagenes/iconos/16/mode7-evilpeibol.png) [mode7_get_scalefactor()](mode7_get_scalefactor)

**int** mode7_get_scalefactor(**int** mode7, **int** x, **int** y, **int** altura, **int** resolución)

### ![icono](imagenes/iconos/16/mode7-evilpeibol.png) [mode7_set_target()](mode7_set_target)

**int** mode7_set_target(**int** mode7, **int** destino_archivo, **int** destino_imagen, **int** región)

mode7

* all_mode7 (-1)
* o 0 hasta 9

región

* -1 = automatico (destino_imagen como región)
* o 0 hasta 65336

### ![icono](imagenes/iconos/16/mode7-evilpeibol.png) ![icono](imagenes/iconos/16/play-flaticon.png) [mode7_start()](mode7_start)

Inicia en una región de pantalla  un mode7.

**int** mode7_start(**int** mode7, **int** fpg_id, **int** graph_id, **int** graph_back_id, **int** región, **int** alturahorizonte)

**int** start_mode7(**int** mode7, **int** fpg_id, **int** graph_id, **int** graph_back_id, **int** región, **int** alturahorizonte) *-> (alias de mode7_start, solo modo heredado)*

mode7

* 0 hasta 9

region

* -1 = automatico (screen resolution como región)
* o 0 hasta 65336

### ![icono](imagenes/iconos/16/mode7-evilpeibol.png) ![icono](imagenes/iconos/16/stop-flaticon.png) [mode7_stop()](mode7_stop)

Elimina la ventana de modo 7 cuyo número (del 0 al 9) se pasa como parámetro. Este número de m7 es el que se indicó como primer parámetro en la función mode7_start()

**int** mode7_stop(**int** mode7)

**int** stop_mode7(**int** mode7) *-> (alias de stop_mode7, solo modo heredado)*

mode7

* all_mode7 (-1)
* o 0 hasta 9

### ![icono](imagenes/iconos/16/mode7-evilpeibol.png) [mode7_to_screen()](mode7_to_screen)

**int** mode7_to_screen(**int** mode7, **int** x, **int** y, **int** altura, **int** \*screenx, **int** \*screeny)

**int** mode7_to_screen(**int** mode7, **real32** x, **real32** y, **int** altura, **real32** \*screenx, **real32** \*screeny) *-> overload 1 (solo modo moderno)*

### ![icono](imagenes/iconos/16/mode7-evilpeibol.png) [screen_to_mode7()](screen_to_mode7)

**int** screen_to_mode7(**int** mode7, **int** screenx, **int** screeny, **int** \*mode7x, **int** \*mode7y)

**int** screen_to_mode7(**int** mode7, **real32** screenx, **real32** screeny, **real32** *mode7x, **real32** \*mode7y) *-> overload 1 (solo modo moderno)*

## ![icono](imagenes/iconos/32/mode8-flaticon.png) Mode8

## ![icono](imagenes/iconos/32/mode8-flaticon.png) Constantes de Mode8

* all_mode8 (-1)
* c_m8 (3)

## ![icono](imagenes/iconos/32/mode8-flaticon.png) Variables de Mode8

* **int** radius (= 0)
* **int** m8_height (= 0) *-> (local, alias de height)*
* **int** m8_radius (= 1) *-> (local, alias de radius)*
* **int** m8_nextsector (= 0) *-> (local)*
* **int** m8_sector (= 1) *-> (local)*
* **int** m8_wall (= 1) *-> (local)*
* **int** m8_step (= 1) *-> (local)*

### ![icono](imagenes/iconos/16/mode8-flaticon.png) struct m8[10]

* **int** angle (= 0)
* **int** camera (= 0)
* **int** height (= 32)
* **int** z (= 256)

end

## ![icono](imagenes/iconos/32/mode8-flaticon.png) Funciones de Mode8

## ![icono](imagenes/iconos/32/mode8-flaticon.png) Gestión de ventanas de Mode8

### ![icono](imagenes/iconos/16/mode8-flaticon.png) [mode8_set_target()](mode8_set_target)

**int** mode8_set_target(**int** mode8, **int** destino_archivo, **int** destino_gráfico, **int** región)

mode8

* all_mode8 (-1)
* o 0 hasta 9

region

* -1 = automatic (target_graph como región)
* o 0 hasta 65336

### ![icono](imagenes/iconos/16/mode8-flaticon.png) ![icono](imagenes/iconos/16/play-flaticon.png) [mode8_start()](mode8_start)

Crea una ventana de visualización de un modo 8, es decir, visualiza un mapa de sectores tridimensional.

**int** mode8_start(**int** process_camera_id, **int** mode8 **int** región)

**int** start_mode8(**int** process_camera_id, **int** mode8, **int** region) *-> (alias de mode8_start, solo modo heredado)*

mode8

* 0 hasta 9

región

* -1 = automatic (screen resolution como región)
* o 0 hasta 65336

### ![icono](imagenes/iconos/16/mode8-flaticon.png) ![icono](imagenes/iconos/16/stop-flaticon.png) [mode8_stop()](mode8_stop)

Elimina la ventana de modo 8 cuyo número (del 0 al 9) se pasa como parámetro.

**int** mode8_stop(**int** mode8)

**int** stop_mode8(**int** mode8) *-> (alias de stop_mode8, solo modo heredado)*

mode8

* all_mode8 (-1)
* o 0 hasta 9

## ![icono](imagenes/iconos/32/mode8-flaticon.png) Gestión del entorno de Mode8

### ![icono](imagenes/iconos/16/mode8-flaticon.png) [mode8env_set_color()](mode8env_set_color)

Modifica el color del ambiente o niebla de un modo 8.

**int** mode8env_set_color(**int** r, **int** g, **int** b)

**int** set_env_color(**int** r, **int** g, **int** b) *-> (alias de mode8env_set_color, solo modo heredado)*

r, g, b

* 0 hasta 100 (expresado en %)

### ![icono](imagenes/iconos/16/mode8-flaticon.png) [mode8env_set_fog()](mode8env_set_fog)

Modifica la niebla de un modo 8 iniciado con la función [start_mode8()](start_mode8).

**int** mode8env_set_fog(**int** fog_start, **int** fog_end)

**int** set_fog(**int** fog_start, **int** fog_end) *-> (alias de mode8_set_fog(), solo modo heredado)*

fog_start

* 0 hasta 100 (expresado en %)

fog_end

* 0 hasta 100 (expresado en %)

## ![icono](imagenes/iconos/32/mode8-flaticon.png) Gestión de sectores de Mode8

### ![icono](imagenes/iconos/16/mode8-flaticon.png) [mode8sector_get_height()](mode8sector_get_height)

Obtiene la altura de suelo y techo de un sector de un modo 8.

mode8sector_get_height(**int** sector, **int** \*suelo_altura, **int** \*techo_altura)

get_sector_height(**int** sector, **int** \*suelo_altura, **int** \*techo_altura) *-> (alias de mode8sector_get_height(), solo modo heredado)*

sector

* 0 hasta max sector - 1 definido en el mundo

### ![icono](imagenes/iconos/16/mode8-flaticon.png) [mode8sector_get_texture()](mode8sector_get_texture)

Obtiene la luminosidad, y las texturas del suelo y techo de un sector de un modo 8.

mode8sector_get_texture(**int** sector, **int** \*suelo_textura, **int** \*techo_textura, **int** \*luminosidad)

get_sector_texture(**int** sector, **int** \*suelo_textura, **int** \*techo_textura, **int** \*luminosidad) *-> (alias de mode8sector_get_texture(), solo modo heredado)*

sector

* 0 hasta max sector - 1 definido en el mundo

### ![icono](imagenes/iconos/16/mode8-flaticon.png) [mode8sector_set_height()](mode8sector_set_height)

Modifica la altura del suelo o techo de un sector de un modo 8.

mode8sector_set_height(**int** sector, **int** suelo_altura, **int** techo_altura)

set_sector_height(**int** sector, **int** \*suelo_altura, **int** \*techo_altura) *-> (alias de mode8sector_set_height(), solo modo heredado)*

sector

* 0 hasta max sector - 1 definido en el mundo

suelo_altura

* 0 hasta 4096, -1 = sin cambiar la altura del suelo

techo_altura

* 0 hasta 4096, -1 = sin cambiar la altura del techo

### ![icono](imagenes/iconos/16/mode8-flaticon.png) [mode8sector_set_texture()](mode8sector_set_texture)

Modifica las texturas de suelo y techo de un sector de un modo 8.

mode8sector_set_texture(**int** sector, **int** suelo_textura, **int** techo_textura, **int** luminosidad)

set_sector_texture(**int** sector, **int** suelo_textura, **int** techo_textura, **int** luminosidad) *-> (alias de mode8sector_set_texture(), solo modo heredado)*

sector

* 0 hasta max sector - 1 definido en el mundo

suelo_textura

* 1 hasta max map - 1 código utilizado en fpg de mode8, -1 = sin cambiar la textura del suelo del sector

techo_textura

* 1 hasta max map - 1 código utilizado en fpg de mode8, -1 = sin cambiar la textura del techo del sector

luminosidad

* 0 hasta 15, -1 = sin cambiar la luminosidad del sector

## ![icono](imagenes/iconos/32/mode8-flaticon.png) Gestión de muros de Mode8

### ![icono](imagenes/iconos/16/mode8-flaticon.png) [mode8wall_get_texture()](mode8wall_get_texture)

Obtiene la luminosidad y la textura de una pared de un modo 8.

mode8wall_get_texture(**int** muro, **int** \*textura, **int** \*luminosidad)

get_wall_texture(**int** muro, **int** \*textura, **int** \*luminosidad) *-> (alias de mode8wall_get_texture(), modo heredado)*

muro

* 0 hasta max wall - 1 definido en el mundo

### ![icono](imagenes/iconos/16/mode8-flaticon.png) [mode8wall_set_texture()](mode8wall_set_texture)

Modifica la textura de una pared de un modo 8.

mode8wall_set_texture(**int** sector, **int** textura, **int** luminosidad)

set_wall_texture(**int** sector, **int** textura, **int** luminosidad) *-> (alias de mode8wall_set_texture(), solo modo heredado)*

muro

* 0 hasta max wall - 1 definido en el mundo

textura

* 1 hasta max map - 1 código utilizado en fpg de mode8, -1 = sin cambiar la textura del muro del sector

luminosidad

* 0 hasta 15, -1 = sin cambiar la luminosidad del muro

## ![icono](imagenes/iconos/32/mode8-flaticon.png) Gestión del mundo de Mode8

### ![icono](imagenes/iconos/16/mode8-flaticon.png) [mode8world_get_point()](mode8world_get_point)

Obtiene las coordenadas de un vértice de un mapa de modo 8.

mode8world_get_point(**int** vértice, **int** \*x, **int** \*y)

get_point_m8(**int** vértice, **int** \*x, **int** \*y) *-> (alias de mode8world_get_point(), solo modo heredado)*

vertex

* 0 hasta max vertex - 1 definido en el mundo

### ![icono](imagenes/iconos/16/mode8-flaticon.png) [mode8world_goto_flag()](mode8world_goto_flag)

Posiciona el proceso actual de un modo 8 en una bandera.

mode8world_goto_flag(**int** flag)

go_to_flag(**int** flag) *-> (alias de mode8world_goto_flag(), solo modo heredado)*

flag

* 0 hasta max flag - 1 definido en el mundo

### ![icono](imagenes/iconos/16/mode8-flaticon.png) [mode8world_load()](mode8world_load)

Carga un mapa de modo 8.

mode8world_load(**string** archivo)

load_wld(**string** archivo) *-> (alias de mode8world_load(), solo modo heredado)*

### ![icono](imagenes/iconos/16/mode8-flaticon.png) [mode8world_set_point()](mode8world_set_point)

Modifica las coordenadas de un vértice de un mapa tridimensional de modo 8.

mode8world_set_point(**int** vértice, **int** x, **int** y)

set_point_m8(**int** vértice, **int** x, **int** y) *-> (alias de mode8world_set_point(), solo modo heredado)*

vértice

* 1 hasta max vertex - 1 definido en el mundo

x, y

* 0 hasta 30200

## ![icono](imagenes/iconos/32/pathfind-flaticon.png) Búsqueda de caminos 2D

## ![icono](imagenes/iconos/32/pathfind-flaticon.png) Constantes de búsqueda de caminos 2D

* pf_fast  (0)
* pf_accurate  (1)
* pf_fast_nodiag (2)
* pf_accurate_nodiag (3)

## ![icono](imagenes/iconos/32/pathfind-flaticon.png) Funciones de búsqueda de caminos 2D

### ![icono](imagenes/iconos/16/pathfind-flaticon.png) [path_find()](path_find)

Busca una ruta desde las coordenadas actuales del proceso hasta un punto determinado, sorteando los obstáculos definidos en un mapa de búsqueda. Retorna el número de puntos de la ruta, o 0 si no se encontró ninguna.

**int** path_find(**int** modo, **int** fpg_id, **int** graph_id, **int** factor_size, **int** proc_dst_id, **void** \*struct, **int** sizeof(struct)) *-> (overload 1)*

**int** path_find(**int** modo, **int** fpg_id, **int** graph_id, **int** factor_size, **int** x, **int** y, **void** \*struct, **int** sizeof(struct))

**int** path_find(**int** modo, **int** fpg_id, **int** graph_id, **int** factor_size, **int** proc_src_id, **int** x, **int** y, **void** \*struct, **int** sizeof(struct)) *-> (overload 2)*

**int** path_find(**int** modo, **int** fpg_id, **int** graph_id, **int** factor_size, **int** src_x, **int** src_y, **int** dst_x, **int** dst_y, **void** \*struct, **int** sizeof(struct)) *-> (overload 3)*

modo

* pf_fast  (0)
* pf_accurate  (1)
* pf_fast_nodiag (2)
* pf_accurate_nodiag (3)

### ![icono](imagenes/iconos/16/pathfind-flaticon.png) [path_free()](path_free)

Determina si, dentro de un mapa de búsqueda, unas coordenadas están situadas en una zona acesible. Retorna: true (1), si un punto está libre (no es un obstáculo) en un mapa de búsqueda, o false (0) en caso contrario.

**int** path_free(**int** fpg_id, **int** graph_id, **int** factor_size, **int** x, **int** y)

### ![icono](imagenes/iconos/16/pathfind-flaticon.png) [path_line()](path_line)

Determina si, dentro de un mapa de búsqueda, se puede ir en linea recta hasta un punto (partiendo de las coordenadas actuales del proceso), sin atravesar ningún obstáculo del mapa de búsqueda. Retorna: true (1), si se puede ir hasta un punto sin atravesar ningún obstáculo, o false (0) en caso contrario.

**int** path_line(**int** fpg_id, **int** graph_id, **int** factor_size, **int** proc_dst) *-> (overload 1)*

**int** path_line(**int** fpg_id, **int** graph_id, **int** factor_size, **int** x, **int** y)

**int** path_line(**int** fpg_id, **int** graph_id, **int** factor_size, **int** proc_src, **int** x, **int** y) *-> (overload 2)*

**int** path_line(**int** fpg_id, **int** graph_id, **int** factor_size, **int** src_x, **int** src_y, **int** dst_x, **int** dst_y) *-> (overload 3)*

## ![icono](imagenes/iconos/32/scroll2d-evilpeibol.png) Scroll2D

## ![icono](imagenes/iconos/32/scroll2d-evilpeibol.png) Constantes de scroll2d

* all_scroll  (-1)
* c_scroll (1)
* scroll_normal (0)
* scroll_layers (1)
* scroll_normal_key (2)
* scroll_layers_key (3)

## ![icono](imagenes/iconos/32/scroll2d-evilpeibol.png) Variables de scroll2d

### ![icono](imagenes/iconos/16/scroll2d-evilpeibol.png) struct scroll[10]

* **int** camera (= 0)
* **int** ratio (= 200)
* **int** file (= 0)
* **int** graph1 (= 0)
* **int** graph2 (= 0)
* **int** region1 (= -1)
* **int** region2 (= -1)
* **int** speed (= 0)
* **int** x0 (= 0)
* **int** y0 (= 0)
* **int** x1 (= 0)
* **int** y1 (= 0)
* **int** z (= 512)
* **int** alpha (= 255, solo trabaja en 16/32 bits)
* **int** visible (= 1)

end

## ![icono](imagenes/iconos/32/scroll2d-evilpeibol.png) Funciones de scroll2d

### ![icono](imagenes/iconos/16/scroll2d-evilpeibol.png) [scroll_move()](scroll_move)

Fuerza a mover un scroll automático de forma inmediata. Esta función se utiliza cuando una región de scroll se controla automáticamente, por haber definido el campo camera de la estructura scroll correspondiente con el identificador de un proceso.

**int** scroll_move(**int** scroll)

**int** move_scroll(**int** scroll) *-> (alias de scroll_move(), solo modo heredado)

scroll

* 0 hasta 9

### ![icono](imagenes/iconos/16/scroll2d-evilpeibol.png) [scroll_refresh()](scroll_refresh)

Se utiliza cuando se ha modificado un gráfico que está siendo utilizado como fondo de una región de scroll, para actualizarlo.

**int** scroll_refresh(**int** scroll)

**int** refresh_scroll(**int** scroll) *-> (alias de scroll_refresh(), solo modo heredado)*

scroll

* 0 hasta 9

### ![icono](imagenes/iconos/16/scroll2d-evilpeibol.png) [scroll_set_target()](scroll_set_target)

**int** scroll_set_target(**int** scroll, **int** target_file, **int** target_graph, **int** region)

scroll

* all_scroll (-1)
* o 0 hasta 9

region

* -1 = automatico (destino_graph como region)
* o 0 hasta 65336

### ![icono](imagenes/iconos/16/scroll2d-evilpeibol.png) ![icono](imagenes/iconos/16/play-flaticon.png) [scroll_start()](scroll_start)

Crea una ventana de scroll, en la que se realizará una panorámica sobre un gráfico de fondo (el decorado del juego). Es decir, utilizando como fondo del juego un gráfico más grande que la ventana de visualización, se podrá mostrar una parte del mismo e ir desplazándolo en cualquier dirección.

**int** scroll_start(**int** scroll, **int** fpg_id, **int** grapg_id, **int** graph_back_id, **int** region, **int** flags)

**int** scroll_start(**int** scroll, **int** fpg_id, **int** grapg_id, **int** graph_back_id,
 int region, int flags, int scroll_mode) *-> (overload 1)*

**int** start_scroll(**int** scroll, **int** fpg_id, **int** grapg_id, **int** graph_back_id, **int** region, **int** flags) *-> (alias de scroll_start(), solo modo heredado)*

**int** start_scroll(**int** scroll, **int** fpg_id, **int** grapg_id, **int** graph_back_id, **int** region, **int** flags, **int** scroll_mode) *-> (overload 1, alias de scroll_start(), solo modo heredado)

scroll

* all_scroll (-1)
* o 0 hasta 9

region

* -1 = automatico (screen resolution como region)
* o 0 hasta 65336

flags combinación de los siguientes valores:

* 1 = tile horizontal del primer plano
* 2 = tile vertical del primer plano
* 4 = tile horizontal del segundo plano
* 8 = tile vertical del segundo plano

scroll_mode

* scroll_normal (0)
* scroll_layers (1)
* scroll_normal_key (2)
* scroll_layers_key (3)

### ![icono](imagenes/iconos/16/scroll2d-evilpeibol.png) ![icono](imagenes/iconos/16/stop-flaticon.png) [scroll_stop()](scroll_stop)

Elimina la ventana de scroll cuyo número (del 0 al 9) se pasa como parámetro. Este número de scroll es el que se indicó como primer parámetro en la función scroll_start().

**int** scroll_stop(**int** scroll)

**int** stop_scroll(**int** scroll) *-> (alias de scroll_stop(), solo modo heredado)

scroll

* all_scroll (-1)
* o 0 hasta 9

### ![icono](imagenes/iconos/16/scroll2d-evilpeibol.png) [scroll_to_screen()](scroll_to_screen)

**int** scroll_to_screen(**int** scroll, **int** x, **int** y, **int** \*screenx, **int** \*screeny)

**int** scroll_to_screen(**int** scroll, **real32** x, **real32** y, **real32** \*screenx, **real32** \*screeny) *-> overload 1 (solo modo moderno)*

**int** screen_to_scroll(**int** scroll, **int** screenx, **int** screeny, **int** \*scrollx, **int** \*scrolly)

**int** screen_to_scroll(**int** scroll, **real32** screenx, **real32** screeny, **real32** \*scrollx, **real32** \*scrolly) *-> overload 1 (solo modo moderno)*

## ![icono](imagenes/iconos/32/socket-flaticon.png) Socket

Los sockets son canales de comunicación que permiten que procesos no relacionados intercambien datos localmente y entre redes.

## ![icono](imagenes/iconos/32/socket-flaticon.png) Constantes de shocket

* socket_protocol_tcp (os value)
* socket_protocol_udp (os value)

## ![icono](imagenes/iconos/32/socket-flaticon.png) Funciones de shocket

## ![icono](imagenes/iconos/32/socket-flaticon.png) Gestión de shocket

### ![icono](imagenes/iconos/16/socket-flaticon.png) [socket_open()](socket_open)

**int** socket_open(**int** protocolo)

protocolo

* socket_protocol_tcp
* socket_protocol_udp

### ![icono](imagenes/iconos/16/socket-flaticon.png) [socket_bind()](socket_bind)

**int** socket_bind(**int** socket, **uint16** port)

### ![icono](imagenes/iconos/16/socket-flaticon.png) [socket_listen()](socket_listen)

**int** socket_listen(**int** socket, **int** backlog)

### ![icono](imagenes/iconos/16/socket-flaticon.png) [socket_connect()](socket_connect)

**int** socket_connect(**int** socket, **string** ip_or_domain, **uint16** port)

### ![icono](imagenes/iconos/16/socket-flaticon.png) [socket_accept()](socket_accept)

**int** socket_accept(**int** socket, **string** \*ip, **uint16** \*port)

### ![icono](imagenes/iconos/16/socket-flaticon.png) [socket_select()](socket_select)

**int** socket_select(**int** socketreads, **int** socketwrites, **int** socketerros, **int** wait_time)

### ![icono](imagenes/iconos/16/socket-flaticon.png) [socket_send()](socket_send)

**int** socket_send(**int** socket, **void** \*data, **uint32** data_len, **int** force_sentdall = false)

### ![icono](imagenes/iconos/16/socket-flaticon.png) [socket_sendto()](socket_sendto)

**int** socket_sendto(**int** socket, **void** \*data, **uint32** data_len, **string** ip_or_domain, **uint16** port, **int** force_sentdall = false)

### ![icono](imagenes/iconos/16/socket-flaticon.png) [socket_recv()](socket_recv)

**int** socket_recv(**int** socket, **void** \*data, **uint32** data_len)

### ![icono](imagenes/iconos/16/socket-flaticon.png) [socket_recvfrom()](socket_recvfrom)

int socket_recvfrom(int socket, void *data, uint32 data_len, string ip_or_domain, uint16 port)

### ![icono](imagenes/iconos/16/socket-flaticon.png) [socket_close()](socket_close)

**int** socket_close(**int** socket)

## ![icono](imagenes/iconos/32/socket-flaticon.png) Gestión de monitoreo de socket

### ![icono](imagenes/iconos/16/socket-flaticon.png) [socket_fd_zero()](socket_fd_zero)

**int** socket_fd_zero(**int** socketset)

### ![icono](imagenes/iconos/16/socket-flaticon.png) [socket_fd_set()](socket_fd_set)

**int** socket_fd_set(**int** socketset, **int** socket)

### ![icono](imagenes/iconos/16/socket-flaticon.png) [socket_fd_clear()](socket_fd_clear)

**int** socket_fd_clear(**int** socketset, **int** socket)

### ![icono](imagenes/iconos/16/socket-flaticon.png) [socket_fd_isset()](socket_fd_isset)

**int** socket_fd_isset(**int** socketset, **int** socket)

## ![icono](imagenes/iconos/32/socket-flaticon.png) Gestión de estrategias de I/O de bloqueo de sockets

Gestión de estrategias de entrada/salida de bloqueo de sockets.

### ![icono](imagenes/iconos/16/socket-flaticon.png) [socket_set_nonblocking()](socket_set_nonblocking)

**int** socket_set_nonblocking(**int** socket, **int** nonblocking)

## ![icono](imagenes/iconos/32/socket-flaticon.png) Gestión de host/peer sockets

Gestión de anfitrión/pares.

### ![icono](imagenes/iconos/16/socket-flaticon.png) [socket_get_hostname()](socket_get_hostname)

**string** socket_get_hostname()

### ![icono](imagenes/iconos/16/socket-flaticon.png) [socket_get_hostaddr()](socket_get_hostaddr)

**string** socket_get_hostaddr()

### ![icono](imagenes/iconos/16/socket-flaticon.png) [socket_get_peeraddr()](socket_get_peeraddr)

**string** socket_get_peeraddr(**int** socket)

### ![icono](imagenes/iconos/16/socket-flaticon.png) [socket_get_peerport()](socket_get_peerport)

**string** socket_get_peerport(**int** socket)

## ![icono](imagenes/iconos/32/socket-flaticon.png) Gestión de errores de socket

### ![icono](imagenes/iconos/16/socket-flaticon.png) [socket_get_errornum()](socket_get_errornum)

**int** socket_get_errornum()

### ![icono](imagenes/iconos/16/socket-flaticon.png) [socket_get_errormsg()](socket_get_errormsg)

**string** socket_get_errormsg()

## ![icono](imagenes/iconos/32/sound-flaticon.png) Sonido

## ![icono](imagenes/iconos/32/sound-flaticon.png) Constantes de sonido

* all_sound (-1)
* all_song (-1)
* all_cd (-1)
* all_channel (-1)
* fast_mixer (1) *-> (for only setup audio structure, solo modo heredado)*
* quality_mixer (2) *-> (for only setup audio structure, solo modo heredado)*
* sound_bits_8 (8) *-> (for only setup audio structure, solo modo heredado)*
* sound_bits_16 (16) *-> (for only setup audio structure, solo modo heredado)*
* audio_driver_default (0)
* audio_mixer_maxinterpolation (-1)
* audio_mixer_nointerpolation (0)
* audio_mixer_linearinterpolation (1)
* audio_mixer_cubicinterpolation (2)
* audio_mixer_splineinterpolation (3)
* audio_rate_8000 (8000)
* audio_rate_11025 (11025)
* audio_rate_22050 (22050)
* audio_rate_33075 (33075)
* audio_rate_44100 (44100)
* audio_rate_48000 (48000)
* audio_rate_65535 (65535)
* audio_rate_96000 (96000)
* audio_rate_192000 (192000)
* audio_bits_8 (8)
* audio_bits_16 (16)
* audio_bits_24 (24)
* audio_bits_32 (32)
* audio_bits_32real32 (33)
* audio_speaker_mono (1)
* audio_speaker_stereo (2)
* refresh_audio_engine (0)
* refresh_audio_volume (1)
* cd_playonce (0)*(solo modo heredado)*
* cd_playcontinuous (1)*(solo modo heredado)*
* cd_playlooped (2)*(solo modo heredado)*
* cd_playcontinuouslooped (3)*(solo modo heredado)*

## ![icono](imagenes/iconos/32/sound-flaticon.png) Typedefs de sonido

## ![icono](imagenes/iconos/32/sound-flaticon.png) Uso de sonido

### ![icono](imagenes/iconos/16/sound-flaticon.png) type audio_cpu_usage

* **real32** dsp
* **real32** stream
* **real32** geometry
* **real32** update
* **real32** total

end

### ![icono](imagenes/iconos/16/sound-flaticon.png) type audio_memory_usage (solo modo heredado por el momento)

* **uint32** other
* **uint32** stringdata
* **uint32** system
* **uint32** plugins
* **uint32** output
* **uint32** channel
* **uint32** channelgroup
* **uint32** codec
* **uint32** file
* **uint32** sound
* **uint32** secondaryram
* **uint32** soundgroup
* **uint32** streambuffer
* **uint32** dspconnection
* **uint32** dsp
* **uint32** dspcodec
* **uint32** profile
* **uint32** recordbuffer
* **uint32** reverb
* **uint32** reverbchannelprops
* **uint32** geometry
* **uint32** syncpoint
* **uint32** eventsystem
* **uint32** musicsystem
* **uint32** fev
* **uint32** memoryfsb
* **uint32** eventproject
* **uint32** eventgroupi
* **uint32** soundbankclass
* **uint32** soundbanklist
* **uint32** streaminstance
* **uint32** sounddefclass
* **uint32** sounddefdefclass
* **uint32** sounddefpool
* **uint32** reverbdef
* **uint32** eventreverb
* **uint32** eventinstance
* **uint32** eventinstance_complex
* **uint32** eventinstance_simple
* **uint32** eventinstance_layer
* **uint32** eventinstance_sound
* **uint32** eventenvelope
* **uint32** eventenvelopedef
* **uint32** eventparameter
* **uint32** eventcategory
* **uint32** eventenvelopepoint
* **uint32** eventinstancepool

 end

## ![icono](imagenes/iconos/32/sound-flaticon.png) Variables de sonido

**int** channel[352]  (= 0)**(solo modo heredado)**

### ![icono](imagenes/iconos/16/sound-flaticon.png) struct audio_setup

* **int** driver (= 0)
* **int** mixer (= 1)
* **int** mixerbuffer (= 1024)
* **int** mixerlatency (= 4)
* **int** streambuffer (= 16384)
* **int** rate (= 44100)
* **int** bits (= 16)
* **int** speaker (= 2)
* **int** sound_channels (= 64)
* **int** song_channels (= 1)
* **int** cd_channels (= 1)(solo modo heredado)
* **int** master_volume (= 256)
* **int** sound_volume (= 256)
* **int** song_volume (= 256)
* **int** cdaudio_volume (= 256)(solo modo heredado)

 end

## ![icono](imagenes/iconos/32/sound-flaticon.png) Antigua estructura del sistema de sonido (añadida por compatibilidad)

### ![icono](imagenes/iconos/16/sound-flaticon.png) struct setup (solo modo heredado)

* **int** card (= 0) *(obsoleto - no usado)*
* **int** port (= 0) *(obsoleto - no usado)*
* **int** irq (= 0) *(obsoleto - no usado)*
* **int** dma (= 0) *(obsoleto - no usado)*
* **int** dma2 (= 0) *(obsoleto - no usado)*
* **int** mixer (= 1)
* **int** rate (= 44100)
* **int** bits (= 16)
* **int** master (= 15)
* **int** sound_fx (= 15)
* **int** cd_audio (= 15)

end

## ![icono](imagenes/iconos/32/sound-flaticon.png) Funciones de sonido

## ![icono](imagenes/iconos/32/sound-flaticon.png) Gestión de audio y configuración

### ![icono](imagenes/iconos/16/informacion-flaticon.png) ![icono](imagenes/iconos/16/sound-flaticon.png) ![icono](imagenes/iconos/16/memoria-flaticon.png) [audio_get_memoryusage()](audio_get_memoryusage)

**uint32** audio_get_memoryusage(audio_memory_usage \*memusage)(solo modo heredado por el momento)

### ![icono](imagenes/iconos/16/informacion-flaticon.png) ![icono](imagenes/iconos/16/sound-flaticon.png) [audio_is_muted()](audio_is_muted)

**int** audio_is_muted()

### ![icono](imagenes/iconos/16/sound-flaticon.png) [audio_mute()](audio_mute)

**int** audio_mute()

### ![icono](imagenes/iconos/16/sound-flaticon.png) [audio_refresh_setup()](audio_refresh_setup)

**int** audio_refresh_setup() *-> (actualizar motor + volume)*

**int** audio_refresh_setup(**int** refresco_tipo) *-> (overload 1)*

refresco_tipo

* refresh_audio_engine (0)
* refresh_audio_volume (1)

### ![icono](imagenes/iconos/16/sound-flaticon.png) [audio_unmute()](audio_unmute)

**int** audio_unmute()

### ![icono](imagenes/iconos/16/sound-flaticon.png) [reset_sound()](reset_sound)

**int** reset_sound()(solo modo heredado)

### ![icono](imagenes/iconos/16/sound-flaticon.png) ![icono](imagenes/iconos/16/volumen-flaticon.png) [set_volume()](set_volume)

**int** set_volume()(solo modo heredado)

## ![icono](imagenes/iconos/32/sound-flaticon.png) Administración de recursos de sonido (pcm/wav/mp2/mp3/ogg)

### ![icono](imagenes/iconos/16/sound-flaticon.png) [load_pcm()](load_pcm)

**int** load_pcm(**string** archivonombre **int** loop)(solo modo heredado)

### ![icono](imagenes/iconos/16/sound-flaticon.png) [load_wav()](load_wav)

**int** load_wav(**string** archivonombre, **int** loop)(solo modo heredado)

### ![icono](imagenes/iconos/16/informacion-flaticon.png) ![icono](imagenes/iconos/16/sound-flaticon.png) [sound_get_format()](sound_get_format)

**string** sound_get_format(**int** sound_id)

### ![icono](imagenes/iconos/16/informacion-flaticon.png) ![icono](imagenes/iconos/16/sound-flaticon.png) [sound_get_frequency()](sound_get_frequency)

**int** sound_get_frequency(**int** sound_id)

### ![icono](imagenes/iconos/16/informacion-flaticon.png) ![icono](imagenes/iconos/16/sound-flaticon.png) [sound_get_length()](sound_get_length)

**int** sound_get_length(**int** sound_id)

### ![icono](imagenes/iconos/16/informacion-flaticon.png) ![icono](imagenes/iconos/16/sound-flaticon.png) [sound_get_lengthms()](sound_get_lengthms)

**int** sound_get_lengthms(**int** sound_id)

### ![icono](imagenes/iconos/16/informacion-flaticon.png) ![icono](imagenes/iconos/16/sound-flaticon.png) [sound_get_loop()](sound_get_loop)

**int** sound_get_loop(**int** sound_id)

### ![icono](imagenes/iconos/16/informacion-flaticon.png) ![icono](imagenes/iconos/16/sound-flaticon.png) [sound_get_loopcount()](sound_get_loopcount)

**int** sound_get_loopcount(**int** sound_id)

### ![icono](imagenes/iconos/16/informacion-flaticon.png) ![icono](imagenes/iconos/16/sound-flaticon.png) ![icono](imagenes/iconos/16/memoria-flaticon.png) [sound_get_memoryusage()](sound_get_memoryusage)

**uint32** sound_get_memoryusage(**int** sound_id, audio_memory_usage \*memusage)

### ![icono](imagenes/iconos/16/informacion-flaticon.png) ![icono](imagenes/iconos/16/sound-flaticon.png) [sound_get_name()](sound_get_name)

**string** sound_get_name(**int** sound_id)

### ![icono](imagenes/iconos/16/informacion-flaticon.png) ![icono](imagenes/iconos/16/sound-flaticon.png) [sound_get_pan()](sound_get_pan)

**int** sound_get_pan(**int** sound_id)

### ![icono](imagenes/iconos/16/informacion-flaticon.png) ![icono](imagenes/iconos/16/sound-flaticon.png) [sound_get_size()](sound_get_size)

**int** sound_get_size(**int** sound_id)

### ![icono](imagenes/iconos/16/informacion-flaticon.png) ![icono](imagenes/iconos/16/sound-flaticon.png) [sound_get_speed()](sound_get_speed)

**int** sound_get_speed(**int** sound_id)

### ![icono](imagenes/iconos/16/informacion-flaticon.png) ![icono](imagenes/iconos/16/sound-flaticon.png) [sound_get_type()](sound_get_type)

**string** sound_get_type(**int** sound_id)

### ![icono](imagenes/iconos/16/informacion-flaticon.png) ![icono](imagenes/iconos/16/sound-flaticon.png) ![icono](imagenes/iconos/16/volumen-flaticon.png) [sound_get_volume()](sound_get_volume)

**int** sound_get_volume(**int** sound_id)

### ![icono](imagenes/iconos/16/sound-flaticon.png) [sound_load()](sound_load)

**int** sound_load(**string** archivonombre, **int** loop)

**int** sound_load(**string** archivonombre)  *-> (overload 1, loop por defecto = 0)*

**int** sound_load(**string** archivonombre, **int** loop, **int** loopcount) *-> (overload 2, loopcount 0 = infinito)*

### ![icono](imagenes/iconos/16/sound-flaticon.png) ![icono](imagenes/iconos/16/play-flaticon.png) [sound_play()](sound_play)

**int** sound_play(**int** sound_id, **int** volumen, **int** velocidad)

**int** sound_play(**int** sound_id) *-> (overload 1)*

**int** sound_play(**int** sound_id, **int** canal) *-> (overload 2)*

**int** sound_play(**int** sound_id, **int** volumen, **int** velocidad, **int** loop)  *-> (overload 3)*

**int** sound_play(**int** sound_id, **int** volumen, **int** velocidad, **int** loop, **int** loopcount) *-> (overload 4)*

**int** sound_play(**int** sound_id, **int** volumen, **int** velocidad, **int** loop, **int** loopcount, **int** canal) *-> (overload 5)*

**int** sound(**int** sound_id, **int** volumen, **int** speed) *-> (alias de sound_play(), solo modo heredado)*

loop

* -1 = utilizar valores establecidos por sound_load() o sound_set_loop()
* 0 = no looping
* 1 = looping

loopcount

* -1 = utilizar valores establecidos por sound_load() o sound_set_loopcount()
* 0 = infinito looping
* n = n looping

volumen

* 0 hasta 256 (256 volumen normal)

velocidad

* 0 hasta 1024 (256 standard speed)

### ![icono](imagenes/iconos/16/sound-flaticon.png) [sound_reserve_channels()](sound_reserve_channels)

**int** sound_reserve_channels(**int** channels)

### ![icono](imagenes/iconos/16/sound-flaticon.png) ![icono](imagenes/iconos/16/loop-flaticon.png) [sound_set_loop()](sound_set_loop)

**int** sound_set_loop(**int** sound_id, **int** loop, **int** update_channels)

loop

 0 = no looping
 1 = looping

update_channels

 0 = no update sound channels playing
 1 = update sound channels playing

### ![icono](imagenes/iconos/16/sound-flaticon.png) ![icono](imagenes/iconos/16/loop-flaticon.png) [sound_set_loopcount()](sound_set_loopcount)

**int** sound_set_loopcount(**int** sound_id, **int** loopcount, **int** update_channels)

loopcount

 0 = infinite looping
 n = n looping

update_channels

 0 = no update sound channels playing
 1 = update sound channels playing

### ![icono](imagenes/iconos/16/sound-flaticon.png) [sound_set_pan()](sound_set_pan)

**int** sound_set_pan(**int** sound_id, **int** pan, **int** update_channels)

pan

 0 hasta 512 (256 panning estándar)

update_channels

* 0 = no actualizar canales de sonido reproduciéndose
* 1 = actualizar canales de sonido reproduciéndose

### ![icono](imagenes/iconos/16/sound-flaticon.png) [sound_set_speed()](sound_set_speed)

**int** sound_set_speed(**int** sound_id, **int** velocidad, **int** update_channels)

velocidad

* 0 hasta 1024 (256 velocidad estándar)

update_channels

* 0 = no actualizar canales de sonido reproduciéndose
* 1 = actualizar canales de sonido reproduciéndose

### ![icono](imagenes/iconos/16/sound-flaticon.png) ![icono](imagenes/iconos/16/volumen-flaticon.png) [sound_set_volume()](sound_set_volume)

**int** sound_set_volume(**int** sound_id, **int** volumen, **int** update_channels)

volumen

* 0 hasta 256 (256 volumen estándar)

update_channels

* 0 = no actualizar canales de sonido reproduciéndose
* 1 = actualizar canales de sonido reproduciéndose

### ![icono](imagenes/iconos/16/sound-flaticon.png) [unload_pcm()](unload_pcm)

**int** unload_pcm(**int** sound_id)(solo modo heredado)

sound_id

* all_sound (-1)
* o valor retornado por la función load_pcm()

### ![icono](imagenes/iconos/16/sound-flaticon.png) [sound_unload()](sound_unload)

**int** sound_unload(**int** sound_id)

sound_id

* all_sound (-1)
* o valor retornado por la función load_pcm()/load_wav()/sound_load()

### ![icono](imagenes/iconos/16/sound-flaticon.png) [unload_wav()](unload_wav)

**int** unload_wav(**int** sound_id)(solo modo heredado)

sound_id

* all_sound (-1)
* o valor retornado por la función load_wav()

## ![icono](imagenes/iconos/32/channel-flaticon.png) Gestión de canal de sonido

### ![icono](imagenes/iconos/16/channel-flaticon.png) [change_channel()](change_channel)

**int** change_channel(**int** channel_id, **int** volumen, **int** pan)(solo modo heredado)

### ![icono](imagenes/iconos/16/channel-flaticon.png) [soundchannel_change()](soundchannel_change)

**int** soundchannel_change(**int** channel_id, **int** volumen, **int** velocidad)

**int** change_sound(**int** channel_id, **int** volumen, **int** velocidad) *-> (alias de soundchannel_change(), solo modo heredado)*

### ![icono](imagenes/iconos/16/channel-flaticon.png) [soundchannel_fade()](soundchannel_fade)

**int** soundchannel_fade(**int** channel_id, **int** fade_type, **int** ms)

fade_type

* 0 = fade out
* 1 = fade in

ms

* 0 = fade inmediato
* n = n ms (1000 = 1 second)

### ![icono](imagenes/iconos/16/channel-flaticon.png) [soundchannel_fade_in()](soundchannel_fade_in)

**int** soundchannel_fade_in(**int** channel_id)

### ![icono](imagenes/iconos/16/channel-flaticon.png) [soundchannel_fade_out()](soundchannel_fade_out)

**int** soundchannel_fade_out(**int** channel_id)

### ![icono](imagenes/iconos/16/informacion-flaticon.png) ![icono](imagenes/iconos/16/channel-flaticon.png) [soundchannel_get_frequency()](soundchannel_get_frequency)

**int** soundchannel_get_frequency(**int** channel_id)

### ![icono](imagenes/iconos/16/informacion-flaticon.png) ![icono](imagenes/iconos/16/channel-flaticon.png) ![icono](imagenes/iconos/16/loop-flaticon.png) [soundchannel_get_loop()](soundchannel_get_loop)

**int** soundchannel_get_loop(**int** channel_id)

### ![icono](imagenes/iconos/16/informacion-flaticon.png) ![icono](imagenes/iconos/16/channel-flaticon.png) ![icono](imagenes/iconos/16/loop-flaticon.png) [soundchannel_get_loopcount()](soundchannel_get_loopcount)

**int** soundchannel_get_loopcount(**int** channel_id)

### ![icono](imagenes/iconos/16/informacion-flaticon.png) ![icono](imagenes/iconos/16/channel-flaticon.png) ![icono](imagenes/iconos/16/memoria-flaticon.png) [soundchannel_get_memoryusage()](soundchannel_get_memoryusage)

**uint32** soundchannel_get_memoryusage(**int** channel_id, audio_memory_usage \*memusage)

### ![icono](imagenes/iconos/16/informacion-flaticon.png) ![icono](imagenes/iconos/16/channel-flaticon.png) [soundchannel_get_pan()](soundchannel_get_pan)

**int** soundchannel_get_pan(**int** channel_id)

### ![icono](imagenes/iconos/16/informacion-flaticon.png) ![icono](imagenes/iconos/16/channel-flaticon.png) [soundchannel_get_pos()](soundchannel_get_pos)

**int** soundchannel_get_pos(**int** channel_id)

### ![icono](imagenes/iconos/16/informacion-flaticon.png) ![icono](imagenes/iconos/16/channel-flaticon.png) [soundchannel_get_sound()](soundchannel_get_sound)

**int** soundchannel_get_sound(**int** channel_id)

### ![icono](imagenes/iconos/16/informacion-flaticon.png) ![icono](imagenes/iconos/16/channel-flaticon.png) [soundchannel_get_speed()](soundchannel_get_speed)

**int** soundchannel_get_speed(**int** channel_id)

### ![icono](imagenes/iconos/16/informacion-flaticon.png) ![icono](imagenes/iconos/16/channel-flaticon.png) [soundchannel_get_time()](soundchannel_get_time)

**int** soundchannel_get_time(**int** channel_id)

### ![icono](imagenes/iconos/16/informacion-flaticon.png) ![icono](imagenes/iconos/16/channel-flaticon.png) [soundchannel_get_timems()](soundchannel_get_timems)

**int** soundchannel_get_timems(**int** channel_id)

### ![icono](imagenes/iconos/16/informacion-flaticon.png) ![icono](imagenes/iconos/16/channel-flaticon.png) ![icono](imagenes/iconos/16/volumen-flaticon.png) [soundchannel_get_volume()](soundchannel_get_volume)

**int** soundchannel_get_volume(**int** channel_id)

### ![icono](imagenes/iconos/16/informacion-flaticon.png) ![icono](imagenes/iconos/16/channel-flaticon.png) [soundchannel_is_fading()](soundchannel_is_fading)

**int** soundchannel_is_fading(**int** channel_id)

### ![icono](imagenes/iconos/16/informacion-flaticon.png) ![icono](imagenes/iconos/16/channel-flaticon.png) [soundchannel_is_muted()](soundchannel_is_muted)

**int** soundchannel_is_muted(**int** channel_id)

### ![icono](imagenes/iconos/16/informacion-flaticon.png) ![icono](imagenes/iconos/16/channel-flaticon.png) ![icono](imagenes/iconos/16/pause-flaticon.png) [soundchannel_is_paused()](soundchannel_is_paused)

**int** soundchannel_is_paused(**int** channel_id)

### ![icono](imagenes/iconos/16/informacion-flaticon.png) ![icono](imagenes/iconos/16/channel-flaticon.png) ![icono](imagenes/iconos/16/play-flaticon.png) [soundchannel_is_playing()](soundchannel_is_playing)

**int** soundchannel_is_playing(**int** channel_id)

**int** is_playing_sound(**int** channel_id) *-> (alias de soundchannel_is_playing(), solo modo heredado)*

### ![icono](imagenes/iconos/16/channel-flaticon.png)  [soundchannel_mute()](soundchannel_mute)

**int** soundchannel_mute(**int** channel_id)

channel_id

* all_channel (-1)
* o valor retornado por la función sound_play()

### ![icono](imagenes/iconos/16/channel-flaticon.png) ![icono](imagenes/iconos/16/pause-flaticon.png) [soundchannel_pause()](soundchannel_pause)

**int** soundchannel_pause(**int** channel_id)

channel_id

* all_channel (-1)
* o valor retornado por la función sound_play()

### ![icono](imagenes/iconos/16/channel-flaticon.png) [soundchannel_resume()](soundchannel_resume)

**int** soundchannel_resume(**int** channel_id)

channel_id

 all_channel (-1)
 o valor retornado por la función sound_play()

### ![icono](imagenes/iconos/16/channel-flaticon.png) ![icono](imagenes/iconos/16/loop-flaticon.png) [soundchannel_set_loop()](soundchannel_set_loop)

**int** soundchannel_set_loop(**int** channel_id, **int** loop)

loop

* 0 = no looping
* 1 = looping (predeterminado infinito o establecido por sound_set_loopcount)

### ![icono](imagenes/iconos/16/channel-flaticon.png) ![icono](imagenes/iconos/16/loop-flaticon.png) [soundchannel_set_loopcount()](soundchannel_set_loopcount)

**int** soundchannel_set_loopcount(**int** channel_id, **int** loopcount)

loopcount

* 0 = looping infinito
* n = n looping

### ![icono](imagenes/iconos/16/channel-flaticon.png) [soundchannel_set_pan()](soundchannel_set_pan)

**int** soundchannel_set_pan(**int** channel_id, **int** pan)

pan

* 0 hasta 512 (256 panning estándar)

### ![icono](imagenes/iconos/16/channel-flaticon.png) [soundchannel_set_pos()](soundchannel_set_pos)

**int** soundchannel_set_pos(**int** channel_id, **int** pos)

pos

* 0 hasta max value retornado por sound_get_size - 1

### ![icono](imagenes/iconos/16/channel-flaticon.png) [soundchannel_set_speed()](soundchannel_set_speed)

**int** soundchannel_set_speed(**int** channel_id, **int** velocidad)

velocidad

* 0 hasta 1024 (256 velocidad estándar)

### ![icono](imagenes/iconos/16/channel-flaticon.png) [soundchannel_set_time()](soundchannel_set_time)

**int** soundchannel_set_time(**int** channel_id, **int** tiempo)

tiempo

* 0 hasta max value retornada por sound_get_length - 1

### ![icono](imagenes/iconos/16/channel-flaticon.png) [soundchannel_set_timems()](soundchannel_set_timems)

**int** soundchannel_set_timems(**int** channel_id, **int** timems)

timems

* 0 hasta max value retornado por sound_get_lengthms - 1

### ![icono](imagenes/iconos/16/channel-flaticon.png) ![icono](imagenes/iconos/16/volumen-flaticon.png) [soundchannel_set_volume()](soundchannel_set_volume)

**int** soundchannel_set_volume(**int** channel_id, **int** volumen)

volumen

* 0 hasta 256 (256 volumen estándar)

### ![icono](imagenes/iconos/16/channel-flaticon.png) ![icono](imagenes/iconos/16/stop-flaticon.png) [soundchannel_stop()](soundchannel_stop)

**int** soundchannel_stop(**int** channel_id)

**int** stop_sound(**int** channel_id) *-> (alias de soundchannel_stop(), solo modo heredado)*

channel_id

* all_channel (-1)
* o valor retornado por la función sound_play()

### ![icono](imagenes/iconos/16/channel-flaticon.png) [soundchannel_unmute()](soundchannel_unmute)

**int** soundchannel_unmute(**int** channel_id)

channel_id

* all_channel (-1)
* o valor retornado por la función sound_play()

## ![icono](imagenes/iconos/32/song-flaticon.png) Gestión de recursos de canción (wav/mp2/mp3/ogg/mod/s3m/xm/it/mid)

### ![icono](imagenes/iconos/16/informacion-flaticon.png) ![icono](imagenes/iconos/16/song-flaticon.png) ![icono](imagenes/iconos/16/volumen-flaticon.png) [song_get_channelvolume()](song_get_channelvolume)

**int** song_get_channelvolume(**int** song_id, **int** channel_num)

channel_num

* 0 hasta valor retornado por song_get_numchannels - 1;

**Nota:** trabaja solo si el formato es mod, s3m, xm, it, mid; de lo contrario retorna -1

### ![icono](imagenes/iconos/16/informacion-flaticon.png) ![icono](imagenes/iconos/16/song-flaticon.png) [song_get_format()](song_get_format)

**string** song_get_format(**int** song_id)

### ![icono](imagenes/iconos/16/informacion-flaticon.png) ![icono](imagenes/iconos/16/song-flaticon.png) [song_get_frequency()](song_get_frequency)

**int** song_get_frequency(**int** song_id)

### ![icono](imagenes/iconos/16/informacion-flaticon.png) ![icono](imagenes/iconos/16/song-flaticon.png) [song_get_length()](song_get_length)

**int** song_get_length(**int** song_id)

### ![icono](imagenes/iconos/16/informacion-flaticon.png) ![icono](imagenes/iconos/16/song-flaticon.png) [song_get_lengthms()](song_get_lengthms)

**int** song_get_lengthms(**int** song_id)

### ![icono](imagenes/iconos/16/informacion-flaticon.png) ![icono](imagenes/iconos/16/song-flaticon.png) ![icono](imagenes/iconos/16/loop-flaticon.png) [song_get_loop()](song_get_loop)

**int** song_get_loop(**int** song_id)

### ![icono](imagenes/iconos/16/informacion-flaticon.png) ![icono](imagenes/iconos/16/song-flaticon.png)![icono](imagenes/iconos/16/loop-flaticon.png) [song_get_loopcount()](song_get_loopcount)

**int** song_get_loopcount(**int** song_id)

### ![icono](imagenes/iconos/16/informacion-flaticon.png) ![icono](imagenes/iconos/16/song-flaticon.png) ![icono](imagenes/iconos/16/memoria-flaticon.png) [song_get_memoryusage()](song_get_memoryusage)

**uint32** song_get_memoryusage(**int** song_id, audio_memory_usage \*memusage)

### ![icono](imagenes/iconos/16/informacion-flaticon.png) ![icono](imagenes/iconos/16/song-flaticon.png) [song_get_name()](song_get_name)

**string** song_get_name(**int** song_id)

### ![icono](imagenes/iconos/16/informacion-flaticon.png) ![icono](imagenes/iconos/16/song-flaticon.png) [song_get_numchannels()](song_get_numchannels)

**int** song_get_numchannels(**int** song_id)

**Nota:** trabaja solo si el formato es mod, s3m, xm, it, mid; de lo contrario retorna -1

### ![icono](imagenes/iconos/16/informacion-flaticon.png) ![icono](imagenes/iconos/16/song-flaticon.png) [song_get_numorders()](song_get_numorders)

**int** song_get_numorders(**int** song_id)

**Nota:** trabaja solo si el formato es mod, s3m, xm, it, mid; de lo contrario retorna -1

### ![icono](imagenes/iconos/16/informacion-flaticon.png) ![icono](imagenes/iconos/16/song-flaticon.png) [song_get_numpatterns()](song_get_numpatterns)

**int** song_get_numpatterns(**int** song_id)

**Nota:** trabaja solo si el formato es mod, s3m, xm, it, mid; de lo contrario retorna -1

### ![icono](imagenes/iconos/16/informacion-flaticon.png) ![icono](imagenes/iconos/16/song-flaticon.png) [song_get_pan()](song_get_pan)

**int** song_get_pan(**int** song_id)

### ![icono](imagenes/iconos/16/informacion-flaticon.png) ![icono](imagenes/iconos/16/song-flaticon.png) [song_get_pansep()](song_get_pansep)

**int** song_get_pansep(**int** song_id)

**Nota:** trabaja solo si el formato es mod, s3m, xm, it, mid; de lo contrario retorna -1

### ![icono](imagenes/iconos/16/informacion-flaticon.png) ![icono](imagenes/iconos/16/song-flaticon.png) [song_get_size()](song_get_size)

**int** song_get_size(**int** song_id)

### ![icono](imagenes/iconos/16/informacion-flaticon.png) ![icono](imagenes/iconos/16/song-flaticon.png) [song_get_speed()](song_get_speed)

**int** song_get_speed(**int** song_id)

### ![icono](imagenes/iconos/16/informacion-flaticon.png) ![icono](imagenes/iconos/16/song-flaticon.png) [song_get_type()](song_get_type)

**string**  song_get_type(**int** song_id)

### ![icono](imagenes/iconos/16/informacion-flaticon.png) ![icono](imagenes/iconos/16/song-flaticon.png) ![icono](imagenes/iconos/16/volumen-flaticon.png) [song_get_volume()](song_get_volume)

**int** song_get_volume(**int** song_id)

### ![icono](imagenes/iconos/16/informacion-flaticon.png) ![icono](imagenes/iconos/16/song-flaticon.png) ![icono](imagenes/iconos/16/channel-flaticon.png) [song_is_channelmuted()](song_is_channelmuted)

**int** song_is_channelmuted(**int** song_id, **int** channel_num)

channel_num

* 0 hasta valor retornado por song_get_numchannels - 1;

**Nota:** trabaja solo si el formato es mod, s3m, xm, it, mid; de lo contrario retorna -1

### ![icono](imagenes/iconos/16/song-flaticon.png) [song_load()](song_load)

**int** song_load(**string** archivonombre, **int** loop)

**int** song_load(**string** archivonombre)  *-> (overload 1, loop default = 0)*

**int** song_load(**string** archivonombre, **int** loop, **int** loopcount) *-> (overload 2, loopcount 0 = infinito)*

**int** load_song(**string** archivonombre, **int** loop) *-> (alias de song_load, solo modo heredado)*

### ![icono](imagenes/iconos/16/song-flaticon.png) ![icono](imagenes/iconos/16/channel-flaticon.png) [song_mutechannel()](song_mutechannel)

**int** song_mutechannel(**int** song_id, **int** channel_num)

song_id

* all_song (-1)
* o valor retornado por song_play()

channel_num

* 0 hasta valor retornado por song_get_numchannels - 1;

**Nota:** trabaja solo si el formato es mod, s3m, xm, it, mid; de lo contrario retorna -1

### ![icono](imagenes/iconos/16/song-flaticon.png) ![icono](imagenes/iconos/16/play-flaticon.png) [song_play()](song_play)

**int** song_play(**int** song_id)

**int** song_play(**int** song_id, **int** loop)  *-> (overload 1)

**int** song_play(**int** song_id, **int** loop, **int** loopcount) -> (overload 2)*

**int** song(**int** song_id)  *-> (alias de song_play(), solo modo heredado)*

loop

* -1 = utilizar valores establecidos por song_load() o song_set_loop()
* 0 = no looping
* 1 = looping

loopcount

* -1 = utilizar valores establecidos por song_load() o song_set_loopcount()
* 0 = looping infinito
* n = n looping

### ![icono](imagenes/iconos/16/song-flaticon.png) ![icono](imagenes/iconos/16/channel-flaticon.png) ![icono](imagenes/iconos/16/volumen-flaticon.png) [song_set_channelvolume()](song_set_channelvolume)

**int** song_set_channelvolume(**int** song_id, **int** channel_num, **int** volumen)

song_id

* all_song (-1)
* o valor retornado por song_play()

channel_num

* 0 hasta valor retornado por song_get_numchannels - 1;

volumen

* 0 hasta 256 (256 volumen estándar)

**Nota:** trabaja solo si el formato es mod, s3m, xm, it, mid; de lo contrario retorna -1

### ![icono](imagenes/iconos/16/song-flaticon.png) ![icono](imagenes/iconos/16/loop-flaticon.png) [song_set_loop()](song_set_loop)

**int** song_set_loop(**int** song_id, **int** loop, **int** update_channels)

loop

* 0 = no looping
* 1 = looping

update_channels

* 0 = no se reproducen canales de canciones actulizados
* 1 = reproducir canales de canciones actulizados

### ![icono](imagenes/iconos/16/song-flaticon.png) ![icono](imagenes/iconos/16/loop-flaticon.png) [song_set_loopcount()](song_set_loopcount)

**int** song_set_loopcount(**int** song_id, **int** loopcount, **int** update_channels)

loopcount

* 0 = infinite looping
* n = n looping

update_channels

* 0 = no se reproducen canales de canciones actulizados
* 1 = reproducir canales de canciones actulizados

### ![icono](imagenes/iconos/16/song-flaticon.png) [song_set_pan()](song_set_pan)

**int** song_set_pan(**int** song_id, **int** pan, **int** update_channels)

pan

* 0 hasta 512 (256 panning estándar)

update_channels

* 0 = no se reproducen canales de canciones actulizados
* 1 = reproducir canales de canciones actulizados

### ![icono](imagenes/iconos/16/song-flaticon.png) [song_set_speed()](song_set_speed)

**int** song_set_speed(**int** song_id, **int** velocidad, **int** update_channels)

velocidad

* 0 hasta 1024 (256 velocidad estándar)

update_channels

* 0 = no se reproducen canales de canciones actulizados
* 1 = reproducir canales de canciones actulizados

### ![icono](imagenes/iconos/16/song-flaticon.png) ![icono](imagenes/iconos/16/volumen-flaticon.png) [song_set_volume()](song_set_volume)

**int** song_set_volume(**int** song_id, **int** volumen, **int** update_channels)

volumen

* 0 hasta 256 (256 volumen estándar)

update_channels

* 0 = no se reproducen canales de canciones actulizados
* 1 = reproducir canales de canciones actulizados

### ![icono](imagenes/iconos/16/song-flaticon.png) [song_unload()](song_unload)

**int** song_unload(**int** song_id)

**int** unload_song(**int** song_id) *-> (alias de song_unload, solo modo heredado)*

song_id

* all_song (-1)
* o valor retornado por song_load()

### ![icono](imagenes/iconos/16/song-flaticon.png) ![icono](imagenes/iconos/16/channel-flaticon.png) [song_unmutechannel()](song_unmutechannel)

**int** song_unmutechannel(**int** song_id, **int** channel_num)

song_id

* all_song (-1)
* o valor retornado por song_play()

channel_num

* 0 hasta valor retornado por song_get_numchannels - 1;

**Nota:** trabaja solo si el formato es mod, s3m, xm, it, mid; de lo contrario retorna -1

## ![icono](imagenes/iconos/32/song-flaticon.png) Gestión de canal de canción

### ![icono](imagenes/iconos/16/song-flaticon.png) ![icono](imagenes/iconos/16/channel-flaticon.png) [songchannel_fade()](songchannel_fade)

**int** songchannel_fade(**int** channel_id, **int** fade_type, **int** ms)

fade_type

* 0 = fade out
* 1 = fade in

ms

* 0 = fade inmediatamente
* n = n ms (1000 = 1 segundo)

### ![icono](imagenes/iconos/16/song-flaticon.png) [songchannel_fade_in()](songchannel_fade_in)

**int** songchannel_fade_in(**int** channel_id)

### ![icono](imagenes/iconos/16/song-flaticon.png) ![icono](imagenes/iconos/16/channel-flaticon.png) [songchannel_fade_out()](songchannel_fade_out)

**int** songchannel_fade_out(**int** channel_id)

### ![icono](imagenes/iconos/16/informacion-flaticon.png) ![icono](imagenes/iconos/16/song-flaticon.png) ![icono](imagenes/iconos/16/channel-flaticon.png) [songchannel_get_frequency()](songchannel_get_frequency)

**int** songchannel_get_frequency(**int** channel_id)

### ![icono](imagenes/iconos/16/informacion-flaticon.png) ![icono](imagenes/iconos/16/song-flaticon.png) ![icono](imagenes/iconos/16/channel-flaticon.png) ![icono](imagenes/iconos/16/loop-flaticon.png) [songchannel_get_loop()](songchannel_get_loop)

**int** songchannel_get_loop(**int** channel_id)

### ![icono](imagenes/iconos/16/informacion-flaticon.png) ![icono](imagenes/iconos/16/song-flaticon.png) ![icono](imagenes/iconos/16/channel-flaticon.png) ![icono](imagenes/iconos/16/loop-flaticon.png) [songchannel_get_loopcount()](songchannel_get_loopcount)

**int** songchannel_get_loopcount(**int** channel_id)

### ![icono](imagenes/iconos/16/informacion-flaticon.png) ![icono](imagenes/iconos/16/song-flaticon.png) ![icono](imagenes/iconos/16/channel-flaticon.png) ![icono](imagenes/iconos/16/memoria-flaticon.png) [songchannel_get_memoryusage()](songchannel_get_memoryusage)

**uint32** songchannel_get_memoryusage(**int** channel_id, audio_memory_usage \*memusage)

### ![icono](imagenes/iconos/16/song-flaticon.png) ![icono](imagenes/iconos/16/channel-flaticon.png) [songchannel_get_numrows()](songchannel_get_numrows)

**int** songchannel_get_numrows(**int** channel_id)

**Nota:** trabaja solo si el formato es mod, s3m, xm, it, mid; de lo contrario retorna -1

### ![icono](imagenes/iconos/16/informacion-flaticon.png) ![icono](imagenes/iconos/16/song-flaticon.png) ![icono](imagenes/iconos/16/channel-flaticon.png) [songchannel_get_order()](songchannel_get_order)

**int** songchannel_get_order(**int** channel_id)

**Nota:** trabaja solo si el formato es mod, s3m, xm, it, mid; de lo contrario retorna -1

### ![icono](imagenes/iconos/16/informacion-flaticon.png) ![icono](imagenes/iconos/16/song-flaticon.png) ![icono](imagenes/iconos/16/channel-flaticon.png) [songchannel_get_pan()](songchannel_get_pan)

**int** songchannel_get_pan(**int** channel_id)

### ![icono](imagenes/iconos/16/informacion-flaticon.png) ![icono](imagenes/iconos/16/song-flaticon.png) ![icono](imagenes/iconos/16/channel-flaticon.png) [songchannel_get_pattern()](songchannel_get_pattern)

**int** songchannel_get_pattern(**int** channel_id)

**Nota:** trabaja solo si el formato es mod, s3m, xm, it, mid; de lo contrario retorna -1

### ![icono](imagenes/iconos/16/informacion-flaticon.png) ![icono](imagenes/iconos/16/song-flaticon.png) ![icono](imagenes/iconos/16/channel-flaticon.png) [songchannel_get_pos()](songchannel_get_pos)

**int** songchannel_get_pos()

**int** songchannel_get_pos(**int** channel_id) *-> (overload 1)*

**int** get_song_pos() *-> (alias de songchannel_get_pos(), solo modo heredado)*

### ![icono](imagenes/iconos/16/informacion-flaticon.png) ![icono](imagenes/iconos/16/song-flaticon.png) ![icono](imagenes/iconos/16/channel-flaticon.png) [songchannel_get_row()](songchannel_get_row)

**int** songchannel_get_row()

**int** songchannel_get_row(**int** channel_id) *-> (overload 1)*

**int** get_song_line() *-> (alias de songchannel_get_row(), solo modo heredado)*

**Nota:** trabaja solo si el formato es mod, s3m, xm, it, mid; de lo contrario retorna -1

### ![icono](imagenes/iconos/16/informacion-flaticon.png) ![icono](imagenes/iconos/16/song-flaticon.png) ![icono](imagenes/iconos/16/channel-flaticon.png) [songchannel_get_song()](songchannel_get_song)

**int** songchannel_get_song(**int** channel_id)

### ![icono](imagenes/iconos/16/song-flaticon.png) ![icono](imagenes/iconos/16/channel-flaticon.png) [songchannel_get_speed()](songchannel_get_speed)

**int** songchannel_get_speed(**int** channel_id)

### ![icono](imagenes/iconos/16/informacion-flaticon.png) ![icono](imagenes/iconos/16/song-flaticon.png) ![icono](imagenes/iconos/16/channel-flaticon.png) [songchannel_get_time()](songchannel_get_time)

**int** songchannel_get_time(**int** channel_id)

### ![icono](imagenes/iconos/16/informacion-flaticon.png) ![icono](imagenes/iconos/16/song-flaticon.png) ![icono](imagenes/iconos/16/channel-flaticon.png) [songchannel_get_timems()](songchannel_get_timems)

**int** songchannel_get_timems(**int** channel_id)

### ![icono](imagenes/iconos/16/informacion-flaticon.png) ![icono](imagenes/iconos/16/song-flaticon.png) ![icono](imagenes/iconos/16/channel-flaticon.png) ![icono](imagenes/iconos/16/volumen-flaticon.png) [songchannel_get_volume()](songchannel_get_volume)

**int** songchannel_get_volume(**int** channel_id)

### ![icono](imagenes/iconos/16/informacion-flaticon.png) ![icono](imagenes/iconos/16/song-flaticon.png) ![icono](imagenes/iconos/16/channel-flaticon.png) [songchannel_is_fading()](songchannel_is_fading)

**int** songchannel_is_fading(**int** channel_id)

### ![icono](imagenes/iconos/16/informacion-flaticon.png) ![icono](imagenes/iconos/16/song-flaticon.png) ![icono](imagenes/iconos/16/channel-flaticon.png) [songchannel_is_muted()](songchannel_is_muted)

**int** songchannel_is_muted(**int** channel_id)

### ![icono](imagenes/iconos/16/informacion-flaticon.png) ![icono](imagenes/iconos/16/song-flaticon.png) ![icono](imagenes/iconos/16/channel-flaticon.png) ![icono](imagenes/iconos/16/pause-flaticon.png) [songchannel_is_paused()](songchannel_is_paused)

**int** songchannel_is_paused(**int** channel_id)

### ![icono](imagenes/iconos/16/informacion-flaticon.png) ![icono](imagenes/iconos/16/song-flaticon.png) ![icono](imagenes/iconos/16/channel-flaticon.png) ![icono](imagenes/iconos/16/play-flaticon.png) [songchannel_is_playing()](songchannel_is_playing)

**int** songchannel_is_playing()

**int** songchannel_is_playing(**int** channel_id) *-> (overload 1)*

**int** is_playing_song() *-> (alias de songchannel_is_playing(), solo modo heredado)*

### ![icono](imagenes/iconos/16/song-flaticon.png) ![icono](imagenes/iconos/16/channel-flaticon.png) [songchannel_mute()](songchannel_mute)

**int** songchannel_mute(**int** channel_id)

channel_id

* all_channel (-1)
* o valor retornado por song_play()

### ![icono](imagenes/iconos/16/song-flaticon.png) ![icono](imagenes/iconos/16/channel-flaticon.png) ![icono](imagenes/iconos/16/pause-flaticon.png) [songchannel_pause()](songchannel_pause)

**int** songchannel_pause(**int** channel_id)

channel_id

* all_channel (-1)
* o valor retornado por song_play()

### ![icono](imagenes/iconos/16/song-flaticon.png) ![icono](imagenes/iconos/16/channel-flaticon.png) [songchannel_resume()](songchannel_resume)

**int** songchannel_resume(**int** channel_id)

channel_id

* all_channel (-1)
* o valor retornado por song_play()

### ![icono](imagenes/iconos/16/song-flaticon.png) ![icono](imagenes/iconos/16/channel-flaticon.png) ![icono](imagenes/iconos/16/loop-flaticon.png) [songchannel_set_loop()](songchannel_set_loop)

**int** songchannel_set_loop(**int** channel_id, **int** loop)

loop

* 0 = no looping
* 1 = looping (por defecto infinito o definido por song_set_loopcount)

### ![icono](imagenes/iconos/16/song-flaticon.png) ![icono](imagenes/iconos/16/channel-flaticon.png) ![icono](imagenes/iconos/16/loop-flaticon.png) [songchannel_set_loopcount()](songchannel_set_loopcount)

**int** songchannel_set_loopcount(**int** channel_id, **int** loopcount)

loopcount

* 0 = looping infinito
* n = n looping

### ![icono](imagenes/iconos/16/song-flaticon.png) ![icono](imagenes/iconos/16/channel-flaticon.png) [songchannel_set_pan()](songchannel_set_pan)

**int** songchannel_set_pan(**int** channel_id, **int** pan)

pan

* 0 hasta 512 (256 panning estándar)

### ![icono](imagenes/iconos/16/song-flaticon.png) ![icono](imagenes/iconos/16/channel-flaticon.png) [songchannel_set_pos()](songchannel_set_pos)

**int** songchannel_set_pos(**int** pos)

**int** songchannel_set_pos(**int** channel_id, **int** pos) *-> (overload 1)*

**int** set_song_pos(**int** pos) *-> (alias de songchannel_set_pos(), solo modo heredado)*

### ![icono](imagenes/iconos/16/song-flaticon.png) ![icono](imagenes/iconos/16/channel-flaticon.png) [songchannel_set_speed()](songchannel_set_speed)

**int** songchannel_set_speed(**int** channel_id, **int** velocidad)

velocidad

* 0 hasta 1024 (256 velocidad estándar)

### ![icono](imagenes/iconos/16/song-flaticon.png) ![icono](imagenes/iconos/16/channel-flaticon.png) [songchannel_set_time()](songchannel_set_time)

**int** songchannel_set_time(**int** channel_id, **int** tiempo)

tiempo

* 0 hasta max value retornado por song_get_length - 1

### ![icono](imagenes/iconos/16/song-flaticon.png) ![icono](imagenes/iconos/16/channel-flaticon.png) [songchannel_set_timems()](songchannel_set_timems)

**int** songchannel_set_timems(**int** channel_id, **int** tiempoms)

tiempoms

* 0 hasta max value retornado por song_get_lengthms - 1

### ![icono](imagenes/iconos/16/song-flaticon.png) ![icono](imagenes/iconos/16/channel-flaticon.png) ![icono](imagenes/iconos/16/volumen-flaticon.png) [songchannel_set_volume()](songchannel_set_volume)

**int** songchannel_set_volume(**int** channel_id, **int** volumen)

volumen

* 0 hasta 256 (256 volumen estándar)

### ![icono](imagenes/iconos/16/song-flaticon.png) ![icono](imagenes/iconos/16/channel-flaticon.png) ![icono](imagenes/iconos/16/stop-flaticon.png) [songchannel_stop()](songchannel_stop)

**int** songchannel_stop()

**int** songchannel_stop(**int** channel_id) *-> (overload 1)*

**int** stop_song() *-> (alias de songchannel_stop(), solo modo heredado)*

channel_id

* all_channel (-1)
* o valor retornado por song_play() o song()

### ![icono](imagenes/iconos/16/song-flaticon.png) ![icono](imagenes/iconos/16/channel-flaticon.png) [songchannel_unmute()](songchannel_unmute)

**int** songchannel_unmute(**int** channel_id)

channel_id

* all_channel (-1)
* o valor retornado por song_play() o song()
