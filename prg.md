# PRG ![](imagenes/iconos/32/gemix.png)

Contiene código programado en Gemix Studio.

**Ejemplo:** fragmento de código fuente en Gemix Studio.

```javascript copy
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