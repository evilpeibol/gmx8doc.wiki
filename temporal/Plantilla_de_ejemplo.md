# ABS

## Descripción

Calcula el valor absoluto de la expresión pasada como parámetro. Si el resultado de la expresión es negativo lo cambiará de signo, si es positivo lo dejará igual.

## Definición

**INT** ABS(**INT** valor)

## Parámetros

**INT** valor

## Retorna

**INT** - El valor absoluto del valor dado.

## Ejemplo

Este programa imprimirá en pantalla una lista de valores que pueden ser positivos o negativos, como se le aplica la función **Abs()** a todos los valores, estos se mostrarán como números positivos.

```
PROGRAM Gemix_ejemplo_ABS_01;
    GLOBAL
        INT valor1;
        INT valor2;
        INT valor3;
    BEGIN 
        valor1 = Abs(-2147483648);
        valor2 = Abs(4547483);
        valor3 = Abs(-1276);
                   
        Write(0,10,10,0,"RESULTADOS");
        Write(0,10,30,0,&valor1);     
        Write(0,10,50,0,&valor2);
        Write(0,10,70,0,&valor3);

        REPEAT    
            FRAME;
        UNTIL(Key(_ESC));
    END
```

## Sobrecarga de la función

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

```
PROGRAM Gemix_ejemplo_ABS_02;
    GLOBAL
        INT32 valor_int32;
        INT64 valor_int64;
        FLOAT valor_float;
        I32VEC2 valor_i32vec2;
    BEGIN 
        valor_int32 = Abs(-2147483648);
        valor_int64 = Abs(-9223372036854775808);  
        valor_float = Abs(-4.0); 
                   
        Write(0,10,10,0,"RESULTADOS");
        Write(0,10,30,0,&valor_int32);     
        Write(0,10,50,0,&valor_int64);
        Write(0,10,70,0,&valor_float);
        Write(0,10,90,0,&valor_i32vec2);

        REPEAT    
            FRAME;
        UNTIL(Key(_ESC));
    END
```

## Módulo al que pertenecen

[GMX_mod_math](modulos/GMX_mod_math/GMX_mod_math)