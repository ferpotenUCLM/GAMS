***** LAB 2 - MOEG GII 2025-26
***** Ejercicio pagina 8 del apunte
***** Asignacion de horas de estudio (Ejemplo 1 del apunte)

Sets
    j asignaturas / IO, IE, ES, PR /;

Parameters
    c(j) incremento por hora de estudio en porcentaje
         / IO 2, IE 3, ES 1, PR 5 /;

Free Variables
    z incremento total en porcentaje;

Positive Variables
    x(j) horas de estudio dedicadas a cada asignatura;

Equations
    objetivo         funcion objetivo: maximizar incremento total
    asignacion       total de horas disponibles
    IO_mayor(j)      IO dedica al menos tantas horas como el resto
    max_horas(j)     maximo 10 horas por asignatura;

objetivo..           z =e= sum(j, c(j)*x(j));
asignacion..         sum(j, x(j)) =e= 30;
IO_mayor(j)$(not sameas(j,'IO'))..  x('IO') =g= x(j);
max_horas(j)..       x(j) =l= 10;

Model Lab2_pag8 /all/;
Solve Lab2_pag8 using lp maximizing z;

Display x.l, z.l;
* Solucion optima: x_IO=10, x_IE=10, x_ES=0, x_PR=10, z=100
