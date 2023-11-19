# ![Gemix Studio](imagenes/logos/gemix_logo.png)

## Tipos de archivo soportados

Gemix Studio soporta archivos de distinta índole para la creación de videojuegos:

* **Imágenes:** Map, Fpg, Bmp, Jpeg , Pcx, Png, Tga, Flic.
* **Paletas de color:** Pal.
* **Documentos de código fuente:** Prg.
* **Audio digital:** Compac Disk (CD), Ogg, Wav, Pcm, Mp2, Mp3, Mod, S3m, Xm, It, Mid.
* **Fuentes tipográficas:** Fnt.
* **Bases de datos:** Sql.

## Imágenes soportadas ![Icono de imagen](imagenes/iconos/32/imagen-flaticon.png)

Map, Fpg, Bmp, Jpeg , Pcx, Png, Tga

### MAP ![Icono de Map editor](imagenes/iconos/32/map_editor.png)

Formato de imagen creado para Div Games Studio. Gemix Studio es compatible con archivos map creados con Div Games Studio, aunque ha generado sus propias implementaciones respecto a este formato, dotándole de la posibilidad de usar 8 bit, 16 bit, 24 bit y 32 bit de profundidad en la paleta de colores.

Div Games Studio no está capacitado para trabajar con imágenes con una profundidad de colores
de más de 8 bit.

### FPG ![Icono de Fpg editor](imagenes/iconos/32/fpg_editor.png)

Conjunto de imágenes empaquetadas en un único archivo. Se necesita FPG editor para poder trabajar
con el formato Fpg. Este editor se puede encontrar en el interior del paquete:
Gemix Studio Tools BETA 7.5 Win32,
[Descargar](http://www.gemixstudio.com/space/gemixstudiobetas/final/GemixStudioBetaTools7.5_WIN32.zip)

### BMP ![Icono de imagen](imagenes/iconos/32/imagen-flaticon.png)

Formato de imagen rasterizada de mapa de bits, del ingles bit map (Bmp). Creado por para el sistema Microsoft Windows en 1986, soporta diferentes paletas de colores, que van desde los 8 bit hasta los 24 bit. La ventaja de este formato de imágen es que no hay pérdida de calidad al no usar compresión, como contrapartida se obtienen imágenes de un mayor tamaño que en otros tipos de formato. Otro factor a tener en cuenta es que no permite guardar transparencias en las imágenes.

### JPEG (JPG) ![Icono de imagen](imagenes/iconos/32/imagen-flaticon.png)

Formato de imagen rasterizada, creada por Joint Photographic Experts Group (JPEG) en 1992.
En español: Grupo mixto de expertos en fotografía.

**¿Cuáles son las diferencias entre Jpeg y Jpg?**

El formato Jpg existe porque las particiones FAT-16 que usaba el sistema operativo MS-DOS 8.3 tenían un límite máximo de 3 letras para los nombres de archivo, de ahí que acortaran sus siglas. Por tanto, no existe ninguna diferencia interna entre estas dos extensiones de archivo, tan solo en en número de caracteres que da nombre a
la extensión en sí.

Jpeg guarda el contenido de la imágen empleando diferentes métodos de compresión, la mayoría con pérdida de datos, que en principio son despreciables para el ojo humano. La paleta de colores empleada en una imagen puede oscilar entre los 8 bit hasta llegar a los 24 bit, dependiendo de las opciones con las que el usuario guardó la imagen.

La pérdida de datos en la imágen por la compresión puede provocar que se observen artefactos en algunos archivos a en el momento de ser mostrados en pantalla.

Jpeg permite la lectura y escritura de metadatos Exif, que puede albergar en su interior fecha y hora de creación de la imágen, información del copyright, geoetiquetas, datos de la cámara procedentes de la cámara que realizó la imágen, una vista previa en miniatura...

### PCX ![Icono de imagen](imagenes/iconos/32/imagen-flaticon.png)

El formato Pcx (de PiCture eXchange) es un formato de imagen digital, creado en 1985 por ZSoft Corporation en Marietta, Georgia (Estados Unidos). Fue el formato nativo del programa PC Paintbrush, uno de los primeros programas de gráficos populares que funcionaban bajo DOS en los primeros PCs. Su popularidad también se debe a que era uno de los formatos utilizados por el Deluxe Paint, junto con el ILBM. Admite imágenes en blanco y negro, en escala de grises y en color de hasta 24 bits. Usa la forma simple de la codificación run-length (un tipo de compresión sin pérdidas), aunque también admite compresión RLE (Run Length Encoding), lo que lo hace útil para reducir el tamaño de los archivos de imagen.

### PNG ![Icono de imagen](imagenes/iconos/32/imagen-flaticon.png)

El formato PNG (siglas en inglés de Portable Network Graphics, Gráficos de Red Portátiles) es un formato gráfico de imagen rasterizada basado en un algoritmo de compresión sin pérdida para bitmaps no sujeto a patentes. Este formato fue desarrollado en buena parte para solventar las deficiencias del formato GIF y permite almacenar imágenes con una mayor profundidad de contraste y otros datos importantes.

Fue desarrollado en 1996 por PNG Development Group y donado posteriormente a W3C.

Png no soporta metadatos Exif, utilizados en cámaras digitales.

Admiten transparencias en las imágenes. También una paleta de color que va desde los 8 bit hasta los 32 bit.

![Imagen](imagenes/entorno/formato-imagenes.png)

La diferencia entre la calidad de imágen entre Jpg y Png es notoria puesto que PNG ofrece una compresión sin pérdida de información y JPG no lo hace. Como resultado, el tamaño de los archivos PNG será mayor que los JPG.

### TGA ![Icono de imagen](imagenes/iconos/32/imagen-flaticon.png)

Truevision TGA es un formato de fichero digital para imágenes rasterizadas o de mapas de bits. Fue el formato nativo para las tarjetas TARGA de Truevision Inc., que fueron unas de las primeras tarjetas gráficas para ordenadores personales en soportar imágenes truecolor o en millones de colores, lo que significa que es muy útil para digitalizar imágenes teniendo en cuenta la importancia de los archivos. Los ficheros TGA tienen la extensión ".tga" en los sistemas DOS y Windows de PC, y ".tpic" en los viejos sistemas Macintosh (Mac OS X usa la extensión ".tga"). El formato puede almacenar datos de imágenes de 1 a 32 bits de profundidad de color. Opcionalmente se puede utilizar la compresión sin pérdidas RLE. Según la versión inglesa de este mismo artículo, también puede incluir un canal alfa de 8 bits para transparencia.

TARGA es un acrónimo de Truevision Advanced Raster Graphics Adapter; TGA es un acrónimo de Truevision Graphics Adapter.

El formato TGA fue definido originalmente por Truevision Inc. en 1984. Algunas mejoras como la incorporación de miniaturas (también llamadas thumbnails), el canal alfa, los valores de gamma y los metadatos en forma de texto fueron añadidos en 1989.

Admite las siguientes características:

* Imágenes de mapa de bits no comprimidas.
* Imágenes RGB no comprimidas.
* Imágenes de mapa de bits comprimidas con RLE (Run-length encoding).
* Imágenes RGB comprimidas con RLE (tipos 1, 2, 9 y 10 según definición del Electronic Photography and Imaging Center de AT&T).
* Máscaras.
  
El tipo de archivo que se genera depende del número de colores exportado. Por ejemplo, los archivos TARGA (TGA) en color de 24 bits se exportan como imágenes de mapa de bits RGB comprimidas con RLE.

Puede importar desde archivos TGA en escala de grises de 8 bits hasta archivos en color RGB de 24 bits.

Las máscaras no se guardan en los archivos en blanco y negro de 1 bit ni en los archivos con paleta de 8 bits.

Se admite la compresión RLE y el tamaño de imagen máximo es de 64.535 × 64.535 píxeles.

### FLIC

Los formatos de archivo FLIC más conocidos en la extensión .FLI y .FLC, utilizados para almacenar archivos de animación. Es similar al GIF animado. El formato de animación FLIC fue desarrollado originalmente por Autodesk para su uso con Autodesk Animator y Autodesk Animator Pro.

### Paletas de color ![Icono de paleta de color](imagenes/iconos/16/pal-flaticon.png)

Cantidad de colores que podrá mostrar una imagen.

* **Ejemplo:** En 8 bit caben únicamente 256 colores para mostrar en pantalla.

#### Cantidad de colores por paleta de color

* 8 bits, 2^8 = 256 colores.

* 16 bits, 2^16 = 65.536 colores.

* 24 bits, 2^24 = 16.777.216 colores.

* 32 bits, 2^32 = 16.777.216 colores + 256 niveles de transparencia.

**Ejemplo:** paleta de 16 bit:

![Imagen de paleta de 16 bit](imagenes/entorno/16bit-paleta.png)

### PAL ![Icono de paleta de color](imagenes/iconos/16/pal-flaticon.png)

Un archivo PAL define qué colores van a ser elegidos para mostrar en pantalla, con un máximo de 256 colores.

Únicamente es válido para trabajar con modos de pantalla con una profundidad de color de 8 bit e imágenes con la misma profundidad.

Contienen la paleta de colores de las imágenes rasterizadas. Una paleta suele comprender una tabla de búsqueda de colores utilizada para referenciar una gama de colores en un espacio de color determinado de una imagen. En lugar de describir cada color en un espacio de color, se asigna a cada color un índice (referencia), reduciendo así la cantidad de datos necesarios para reproducir ese espacio de color cuando se muestra la imagen.

**Ejemplo:** paleta de colores utilizada por el videojuego Doom:

![Icono de formato pal](imagenes/entorno/formato-pal.png)

### Código fuente

#### PRG ![Icono de Gemix Studio](imagenes/iconos/32/gemix.png)

Contiene código programado en Gemix Studio.

**Ejemplo:** fragmento de código fuente en Gemix Studio.

```gemix copy
program ejemplo;
begin
    mode_set(1280, 720, 16, mode_fullscreen);
    loop
        write(0, 100, 100, 0, "Hola Mundo");
        frame;
    end
end
```

Se puede generar un videojuego con Gemix Studio utilizando un único archivo PRG, donde estará escrito el código fuente al completo.

También existe la posibilidad de separar el código en distintos archivos: Para ello, en el archivo PRG principal, se deberá  indicar que estos archivos van a ser incluidos; con esta acción, se unirán todos los archivos en uno solo al ser compilados para generar un videojuego.

### Fuentes de tipográficas

#### FNT ![Icono formato fnt](imagenes/iconos/16/fnt-flaticon.png)

Contiene archivos de imágenes que componen la estructura de un tipo de fuente, empleada para texto.

**Vista previa de una fuente tipográfica FNT:**

![Imagen de una fuente tipográfica e formato fnt](imagenes/entorno/fnt-ejemplo.png)

Se necesita GemixStudio.FntGenerator para trabajar con este tipo de archivos.
Puede encontrarlo en interior del paquete:

[Gemix Studio Tools BETA 7.5 Win32](http://www.gemixstudio.com/space/gemixstudiobetas/final/GemixStudioBetaTools7.5_WIN32.zip)

### Sistema de audio ![Icono de audio](imagenes/iconos/16/audio-flaticon.png)

Dentro del apartado de archivos de audio que el lenguaje soporta, hay que diferenciar entre los archivos destinados a reproducción de música y los encargados a reproducir  efectos de sonido, como puede ser el que se escucha cuando un personaje está realizando un salto, o el producido por un enemigo al ser golpeado.

#### Música procedente de CD ![Icono de cd-rom](imagenes/iconos/16/musica-flaticon.png)

El lenguaje de Gemix Studio, soporta manejo de pistas de audio procedente de unidades antiguas de Compac Disc. Esto se debe a que Div Games Studio ofrecía esta peculiaridad, adecuada para la época en la que se desarrolló, y Gemix Studio ha dado compatibilidad a esta y otras características del lenguaje.

#### Música

Wav, Mp2, Mp3, Ogg, Mod, S3m, Xm, It, Mid ![Icono de música](imagenes/iconos/16/musica-flaticon.png)

Estos son los tipos de archivo que se pueden utilizar como música.

#### Sonidos

PCM, WAV, MP2, MP3, OGG ![Icono de audio](imagenes/iconos/16/audio-flaticon.png)

Estos son los tipos de archivo que se pueden utilizar como sonidos.

### Bases de datos ![Icono de sql](imagenes/iconos/16/sql-flaticon.png)

Recopilación de datos sistemática y almacenada electrónicamente. Puede contener cualquier tipo de datos, incluidos palabras, números, imágenes, vídeos y archivos.

Gemix utiliza el sistema SQLite para gestión de bases de datos.

#### SQLite ![Icono de sql](imagenes/iconos/16/sql-flaticon.png)

SQLite es un sistema de gestión de bases de datos relacional compatible con ACID, contenida en una relativamente pequeña (~275 kiB)​ biblioteca escrita en C. SQLite es un proyecto de dominio público​ creado por D. Richard Hipp.

Es un ligero motor de bases de datos de código abierto, que se caracteriza por mantener el almacenamiento de información persistente de forma sencilla.

A diferencia de otros Sistemas gestores de bases de datos como MySQL, SQL Server y Oracle DB, SQLite tiene las siguientes ventajas:

No requiere el soporte de un servidor: SQLite no ejecuta un proceso para administrar la información, si no que implementa un conjunto de librerías encargadas de la gestión.

No necesita configuración: Libera al programador de todo tipo de configuraciones de puertos, tamaños, ubicaciones, etc.

Usa un archivo para el esquema: Crea un archivo para el esquema completo de una base de datos, lo que permite ahorrarse preocupaciones de seguridad, ya que los datos de las aplicaciones Android no pueden ser accedidos por contextos externos.

Es de Código Abierto: Esta disponible al dominio público de los desarrolladores al igual que sus archivos de compilación e instrucciones de escalabilidad.

Su simplicidad, rapidez y usabilidad permiten un desarrollo muy amigable.
