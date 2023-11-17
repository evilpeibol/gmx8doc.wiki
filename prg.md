# Prg ![Icono Gemix Studio](imagenes/iconos/32/gemix.png)

Contiene código programado en Gemix Studio.

## Ejemplo

Fragmento de código fuente en Gemix Studio.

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

Se puede generar un videojuego con Gemix Studio utilizando un único archivo **prg**, donde estará escrito el código fuente al completo.

También existe la posibilidad de separar el código en distintos archivos: Para ello, en el archivo **prg** principal, se deberá  indicar que estos archivos van a ser incluidos; con esta acción, se unirán todos los archivos en uno solo al ser compilados para generar un videojuego.