***** LAB 2 - MOEG GII 2025-26
***** Ejercicio pagina 22 del apunte
***** Resolucion grafica de un PL con semiplanos (Ejemplo 8)

Free Variables
    z funcion objetivo;

Positive Variables
    x1, x2;

Equations
    objetivo
    S1       semiplano S1
    S2       semiplano S2;

objetivo..  z =e= 2*x1 + 3*x2;
S1..        2*x1 + x2 =l= 6;
S2..        x1 + 2*x2 =l= 6;

Model Lab2_pag22 /all/;
Solve Lab2_pag22 using lp maximizing z;

Display x1.l, x2.l, z.l;
* Solucion optima: x1=2, x2=2, z=10
