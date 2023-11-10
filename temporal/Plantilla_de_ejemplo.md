# ABS

## Definición

**INT** ABS(**INT** valor)

## Parámetros

**INT** valor

## Retorna

**INT** - El valor absoluto del valor dado.

## Descripción

Calcula el valor absoluto de la expresión pasada como parámetro. Si el resultado de la expresión es negativo lo cambiará de signo, si es positivo lo dejará igual.

## Ejemplo

Este programa imprimirá en pantalla una lista de valores que pueden ser positivos o negativos, como se le aplica la función **Abs()** a todos los valores, estos se mostrarán como números positivos.

```javascript copy
PROGRAM Gemix_ejemplo_abs_01;
    GLOBAL
        INT valor1;
        INT valor2;
        INT valor3;
    BEGIN 
        valor1 = abs(-2147483648);
        valor2 = abs(4547483);
        valor3 = abs(-1276);
                   
         
        write(0,10,10,0,"RESULTADOS");
        write(0,10,30,0,&valor1);     
        write(0,10,50,0,&valor2);
        write(0,10,70,0,&valor3);

        REPEAT    
            FRAME;
        UNTIL (key(_esc));
    END
```

# Otra información

## [Sobrecarga de la función](../definiciones/overload)

**INT32** ABS(**INT32** valor)

**I32VEC2** ABS(**I32VEC2** valor) *-> (sobrecarga 1)*

**I32VEC3** ABS(**I32VEC3** valor) *-> (sobrecarga 2)*

**I32VEC4** ABS(**I32VEC4** valor) *-> (sobrecarga 3)*

**INT64** ABS(**INT64** valor) *-> (sobrecarga 4)*

**I64VEC2** ABS(**I64VEC2** valor) *-> (sobrecarga 5)*

**I64VEC3** ABS(**I64VEC3** valor) *-> (sobrecarga 6)*

**I64VEC4** ABS(**I64VEC4** valor) *-> (sobrecarga 7)*

**REAL32** ABS(**REAL32** valor) *-> (sobrecarga 8)*

**R32VEC2** ABS(**R32VEC2** valor) *-> (sobrecarga 9)*

**R32VEC3** ABS(**R32VEC3** valor) *-> (sobrecarga 10)*

**R32VEC4** ABS(**R32VEC4** valor) *-> (sobrecarga 11)*

**REAL64** ABS(**REAL64** valor) *-> (sobrecarga 12)*

**R64VEC2** ABS(**R64VEC2** valor) *-> (sobrecarga 13)*

**R64VEC3** ABS(**R64VEC3** valor) *-> (sobrecarga 14)*

**R64VEC4** ABS(**R64VEC4** valor) *-> (sobrecarga 15)*

## Alias

**INT** ABS(**INT** valor)

**IVEC2** ABS(**IVEC2** valor)

**IVEC3** ABS(**IVEC3** valor)

**IVEC4** ABS(**IVEC4** valor)

**REAL** ABS(**REAL** valor)

**RVEC2** ABS(**RVEC2** valor)

**RVEC3** ABS(**RVEC3** valor)

**RVEC4** ABS(**RVEC4** valor)

## Ejemplo (no está terminado el ejemplo)

```javascript copy
PROGRAM Gemix_ejemplo_abs_02;
    GLOBAL
        INT32 valor_int32;
        INT64 valor_int64;
        FLOAT valor_float;
        I32VEC2 valor_i32vec2;
    BEGIN 
        valor_int32 = abs(-2147483648);
        valor_int64 = abs(-9223372036854775808);  
        valor_float = abs(-4.0); 
                   
        write(0,10,10,0,"RESULTADOS");
        write(0,10,30,0,&valor_int32);     
        write(0,10,50,0,&valor_int64);
        write(0,10,70,0,&valor_float);
        write(0,10,90,0,&valor_i32vec2);

        REPEAT    
            FRAME;
        UNTIL(key(_esc));
    END
```

## Módulo al que pertenecen

[GMX_mod_math](module/GMX_mod_math/GMX_mod_math)

---

Ver: [write()](write) - [key()](key) - [Tipos de datos](../tipos_de_datos)