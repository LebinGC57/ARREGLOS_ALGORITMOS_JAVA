Algoritmo SegundoMayorYMenor
    Definir n, i Como Entero
    Definir max1, max2, min1, min2 Como Entero
    Definir arreglo Como Entero
    
	//  EXPLICACIÓN DE FUNCIONAMIENTO 
	// El algoritmo funciona mediante un "podio" de 4 posiciones (max1, max2, min1, min2).
	// Al recorrer el arreglo una sola vez, comparamos cada numero con los líderes actuales
	// Si un número supera al "campeón", el que estaba en primer lugar baja al segundo
	// Esto garantiza eficiencia O(n) porque no requiere reordenar la lista
	
    Escribir "Ingrese la cantidad de elementos del arreglo:"
    Leer n
    
    Dimension arreglo[n]
    
    Para i <- 0 Hasta n-1 Hacer
        Escribir "Ingrese el número en la posición ", i + 1, ":"
        Leer arreglo[i]
    FinPara
    
    // Inicialización con valores extremos
    max1 <- -999999
    max2 <- -999999
    min1 <- 999999
    min2 <- 999999
    
    // Recorrido único (O(n))
    Para i <- 0 Hasta n-1 Hacer
        // Lógica de Mayores
        Si arreglo[i] > max1 Entonces
            max2 <- max1
            max1 <- arreglo[i]
        Sino
            Si arreglo[i] > max2 Y arreglo[i] <> max1 Entonces
                max2 <- arreglo[i]
            FinSi
        FinSi
        
        // Lógica de Menores
        Si arreglo[i] < min1 Entonces
            min2 <- min1
            min1 <- arreglo[i]
        Sino
            Si arreglo[i] < min2 Y arreglo[i] <> min1 Entonces
                min2 <- arreglo[i]
            FinSi
        FinSi
    FinPara
	
    // PASO 4: Entrega de resultados
    Escribir "El segundo número MAYOR es: ", max2
    Escribir "El segundo número MENOR es: ", min2
FinAlgoritmo