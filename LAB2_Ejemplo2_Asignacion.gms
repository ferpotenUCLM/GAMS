***** LAB 2 - MOEG GII 2025-26
***** Ejemplo 2 - Problema de Asignacion (Programacion entera 0-1)
***** FE DE ERRATA: coeficientes en fila i2 corregidos (5x23 + 8x24)

* Matriz de beneficios corregida:
*         j1   j2   j3   j4
*   i1     6    2    8    5
*   i2     9    3    5    8   <- correcto (errata decia 5x33+8x44)
*   i3     4    8    3    4
*   i4     6    7    6    4

Sets
    i trabajadores / i1, i2, i3, i4 /
    j tareas       / j1, j2, j3, j4 /;

Table beneficio(i,j) beneficio de asignar trabajador i a tarea j
          j1    j2    j3    j4
    i1     6     2     8     5
    i2     9     3     5     8
    i3     4     8     3     4
    i4     6     7     6     4;

Free Variables
    z beneficio total;

Binary Variables
    x(i,j) 1 si el trabajador i realiza la tarea j;

Equations
    objetivo                        maximizar beneficio total
    una_tarea_por_trabajador(i)     cada trabajador hace exactamente una tarea
    un_trabajador_por_tarea(j)      cada tarea la hace exactamente un trabajador;

objetivo..                          z =e= sum((i,j), beneficio(i,j)*x(i,j));
una_tarea_por_trabajador(i)..       sum(j, x(i,j)) =e= 1;
un_trabajador_por_tarea(j)..        sum(i, x(i,j)) =e= 1;

Model Lab2_Ej2 /all/;
Solve Lab2_Ej2 using mip maximizing z;

Display x.l, z.l;
* Solucion optima: i1->j3(8), i2->j4(8), i3->j2(8), i4->j1(6) => z=30
