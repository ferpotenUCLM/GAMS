***** LAB 2 - MOEG GII 2025-26
***** Ejemplo 1 - Problema de Transporte

* Dos origenes con oferta: S1=103, S2=197
* Tres destinos con demanda: D1=71, D2=133, D3=96
* Matriz de costes:
*         D1   D2   D3
*    S1    9   16   28
*    S2   14   29   19

Sets
    i origenes / S1, S2 /
    j destinos / D1, D2, D3 /;

Parameters
    oferta(i)  capacidad de cada origen en unidades
        / S1 103, S2 197 /
    demanda(j) necesidades de cada destino en unidades
        / D1 71, D2 133, D3 96 /;

Table coste(i,j) coste de transporte por unidad
          D1    D2    D3
    S1     9    16    28
    S2    14    29    19;

Free Variables
    z coste total de transporte;

Positive Variables
    x(i,j) unidades enviadas desde origen i hasta destino j;

Equations
    objetivo            minimizar coste total de transporte
    cap_oferta(i)       no superar la capacidad del origen i
    req_demanda(j)      satisfacer la demanda del destino j;

objetivo..          z =e= sum((i,j), coste(i,j)*x(i,j));
cap_oferta(i)..     sum(j, x(i,j)) =l= oferta(i);
req_demanda(j)..    sum(i, x(i,j)) =g= demanda(j);

Model Lab2_Ej1 /all/;
Solve Lab2_Ej1 using lp minimizing z;

Display x.l, z.l;
* Solucion optima:
* x(S1,D2)=103, x(S2,D1)=71, x(S2,D2)=30, x(S2,D3)=96
* z = 1648 + 994 + 870 + 1824 = 5336
