***** LAB 2 - MOEG GII 2025-26
***** Ejercicio pagina 28 del apunte - VERSION MAXIMIZACION
***** Formato estandar - Rardin pag 181, Ejercicio 5.3b (Ejemplo 11)

* MISMO MODELO que la minimizacion, pero ahora max z = 30x1 + 120x2 - 4x3
* s.a. 2(10-x1) + x2 + 5(9-x3) >= 10
*      x1 - 2x3 <= x3          (equivalente: x1 - 3x3 <= 0)
*      2x2 + 18x3 = 50
*      x1, x2, x3 >= 0

Free Variables
    z funcion objetivo;

Positive Variables
    x1, x2, x3;

Equations
    objetivo
    R1   restriccion 1
    R2   restriccion 2 (x1 - 3x3 <= 0)
    R3   restriccion 3 (igualdad);

objetivo..  z =e= 30*x1 + 120*x2 - 4*x3;
R1..        2*(10-x1) + x2 + 5*(9-x3) =g= 10;
R2..        x1 - 2*x3 =l= x3;
R3..        2*x2 + 18*x3 =e= 50;

Model Lab2_pag28_MAX /all/;
Solve Lab2_pag28_MAX using lp maximizing z;

Display x1.l, x2.l, x3.l, z.l;
* Solucion optima: x1=0, x2=25, x3=0, z=3000
