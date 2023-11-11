# X

[LOCAL](local) x

`x=0;` // Coordenada horizontal del gráfico

Esta variable predefinida es [LOCAL](local), lo que significa que cada proceso tendrá su propio valor en su variable x.

Las [variables](variable) locales [x](x) e [y](y) de los [procesos](process) definen dónde debe situarse el gráfico de los mismos (definido en la variable local [graph](graph)).

La [variable](variable) [local](local) [x](x) define la coordenada horizontal del proceso, que se puede definir como un número entero dentro del rango ([min_int](min_int) ... [max_int](max_int)), situándose las coordenadas positivas hacia la derecha y las negativas hacia la izquierda.

Por defecto, estas coordenadas se especificarán en puntos ([píxeles](pixel)), referidos a coordenadas de pantalla, donde la esquina superior izquierda es el punto situado en (0, 0).

## Tipo de coordenadas

Hay varios sistemas de coordenadas que pueden ser utilizados por los [procesos](process) y que se definen con la [variable](variable) [local](local) [ctype](ctype), el sistema por defecto son las coordenadas relativas a la pantalla.

## Resolución de las coordenadas

La [variable](variable) [local](local) [resolution](resolution) indica la precisión de las coordenadas del proceso; por defecto, esta variable valdrá 0 y las coordenadas ([x](x), [y](y)) se especifican en puntos.

Cuanto mayor sea el valor de [resolution](resolution), más pequeña (y precisa) será la unidad en la que se interpretan las coordenadas, a continuación se muestran algunos ejemplos:

`resolution=1;` - Las coordenadas se especifican en puntos.

`resolution=10;` - Se especifican en décimas de puntos.

`resolution=100;` - Se especifican en centésimas de puntos.

`resolution=2;` - Se especifican en mitades de punto.

...

**Nota:** Se puede definir para cada proceso un tipo y resolución de coordenadas diferente, así como cambiarlos en tiempo de ejecución cuando sea necesario.

**Importante:** Cuando se sitúa un gráfico en unas coordenadas determinadas, normalmente será el centro del gráfico el que se sitúe en dichas coordenadas.

Esto se puede cambiar definiendo en el editor gráfico el [punto de control](punto_de_control) número 0 del gráfico del proceso (cuyo código de gráfico se indica en la variable graph).

Si se ha definido el [punto de control](punto_de_control), será éste el que se sitúe en las coordenadas especificadas.

Por ejemplo, si se sitúa el punto de control 0 en la esquina superior izquierda del gráfico y, posteriormente, se pone el gráfico en las coordenadas (100, 100), se posicionará la esquina superior izquierda del gráfico en dichas coordenadas.

---

Ver: [Datos locales](local) - [ctype](ctype) - [resolution](resolution)
