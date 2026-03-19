***** LAB 2 - MOEG GII 2025-26
***** Ejercicio pagina 15 del apunte
***** Planificacion multiperiodo - palas para la nieve (Ejemplo 5)

* Demandas por trimestre: T1=11000, T2=48000, T3=64000, T4=15000
* Costes de produccion: T1=13, T2=12, T3=11, T4=10 euros/pala
* Stock inicial = 0

Free Variables
    z coste total de produccion en euros;

Positive Variables
    x1  palas producidas en trimestre 1
    x2  palas producidas en trimestre 2
    x3  palas producidas en trimestre 3
    x4  palas producidas en trimestre 4
    s1  stock al final del trimestre 1
    s2  stock al final del trimestre 2
    s3  stock al final del trimestre 3
    s4  stock al final del trimestre 4;

Equations
    objetivo
    balance_T1   balance de inventario trimestre 1
    balance_T2   balance de inventario trimestre 2
    balance_T3   balance de inventario trimestre 3
    balance_T4   balance de inventario trimestre 4;

objetivo..      z =e= 13*x1 + 12*x2 + 11*x3 + 10*x4;
* s0 = 0 (stock inicial nulo)
balance_T1..    0 + x1 =e= 11000 + s1;
balance_T2..    s1 + x2 =e= 48000 + s2;
balance_T3..    s2 + x3 =e= 64000 + s3;
balance_T4..    s3 + x4 =e= 15000 + s4;

Model Lab2_pag15 /all/;
Solve Lab2_pag15 using lp minimizing z;

Display x1.l, x2.l, x3.l, x4.l, s1.l, s2.l, s3.l, s4.l, z.l;
* Solucion optima: produccion just-in-time, z=1573000 euros
