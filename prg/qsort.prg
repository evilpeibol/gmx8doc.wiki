program Gemix_ejemplo_qsort;
   global
      struc miestructura[9];
         string nombre[32];
         puntos;
         x,y;
      end
   begin 
      // Ordena los registros de
      // miestructura, de forma que
      // se sitúen los de mayor
      // puntuación al principio.
      
      qsort(miestructura,puntos,1);
   end
   