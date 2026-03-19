***** LAB 2 - MOEG GII 2025-26
***** Ejemplo 3 - Planificacion de plantillas (IP entero)

* xC  = trabajadores a jornada completa (coste 50/periodo)
* x9..x13 = trabajadores a tiempo parcial por turno (coste 16/turno)
* Se deben cubrir 8 franjas horarias con demandas crecientes y decrecientes

Free Variables
    z coste total de personal;

Integer Variables
    xC   personal de jornada completa
    x9   personal a tiempo parcial turno desde las 9h
    x10  personal a tiempo parcial turno desde las 10h
    x11  personal a tiempo parcial turno desde las 11h
    x12  personal a tiempo parcial turno desde las 12h
    x13  personal a tiempo parcial turno desde las 13h;

xC.lo  = 0; x9.lo  = 0; x10.lo = 0;
x11.lo = 0; x12.lo = 0; x13.lo = 0;

Equations
    objetivo
    franja1   cobertura franja horaria 1
    franja2   cobertura franja horaria 2
    franja3   cobertura franja horaria 3
    franja4   cobertura franja horaria 4
    franja5   cobertura franja horaria 5
    franja6   cobertura franja horaria 6
    franja7   cobertura franja horaria 7
    franja8   cobertura franja horaria 8
    max_fijos        maximo de trabajadores fijos
    max_parciales    maximo de horas parciales totales;

objetivo..        z =e= 50*xC + 16*(x9+x10+x11+x12+x13);
franja1..         xC + x9 =g= 10;
franja2..         xC + x9 + x10 =g= 12;
franja3..         0.5*xC + x9 + x10 + x11 =g= 14;
franja4..         0.5*xC + x9 + x10 + x11 + x12 =g= 16;
franja5..         xC + x10 + x11 + x12 + x13 =g= 18;
franja6..         xC + x11 + x12 + x13 =g= 17;
franja7..         xC + x12 + x13 =g= 15;
franja8..         xC + x13 =g= 10;
max_fijos..       xC =l= 12;
max_parciales..   4*(x9+x10+x11+x12+x13) =l= 56;

Model Lab2_Ej3 /all/;
Solve Lab2_Ej3 using mip minimizing z;

Display xC.l, x9.l, x10.l, x11.l, x12.l, x13.l, z.l;
