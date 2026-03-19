***** LAB 2 - MOEG GII 2025-26
***** Ejercicio pagina 11 del apunte
***** Problema de la dieta (Ejemplo 2 del apunte)

Sets
    i ingredientes / maiz, trigo, avena /;

Parameters
    coste(i)  euros por kg de ingrediente
        / maiz 0.15, trigo 0.12, avena 0.20 /
    fibra(i)  gramos de fibra por kg de ingrediente
        / maiz 40, trigo 90, avena 30 /
    sodio(i)  mg de sodio por kg de ingrediente
        / maiz 10, trigo 15, avena 5 /;

Free Variables
    z coste total del pienso en euros por kg;

Positive Variables
    x(i) proporcion en kg de cada ingrediente por kg de pienso;

Equations
    objetivo         minimizar coste del pienso
    composicion      la mezcla suma 1 kg
    max_sodio        sodio maximo 10 mg por kg
    min_fibra        fibra minima 50 g por kg
    min_maiz         al menos 400 g de maiz por kg;

objetivo..      z =e= sum(i, coste(i)*x(i));
composicion..   sum(i, x(i)) =e= 1;
max_sodio..     sum(i, sodio(i)*x(i)) =l= 10;
min_fibra..     sum(i, fibra(i)*x(i)) =g= 50;
min_maiz..      x('maiz') =g= 0.4;

Model Lab2_pag11 /all/;
Solve Lab2_pag11 using lp minimizing z;

Display x.l, z.l;
* Solucion optima: maiz=0.4, trigo=0.3, avena=0.3, z=0.156 euros/kg
