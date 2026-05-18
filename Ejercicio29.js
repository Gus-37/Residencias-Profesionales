//Funcion Subsecuencia contigua con suma más grande
function maxSubArreglo(arreglo) {

    let maxActual = arreglo[0];
    let maxGlobal = arreglo[0];

    for (let i = 1; i < arreglo.length; i++) {

        maxActual = Math.max(arreglo[i], maxActual + arreglo[i]);

        if (maxActual > maxGlobal) {
            maxGlobal = maxActual;
        }
    }

    return maxGlobal;
}

console.log(maxSubArreglo([-2,1,-3,4,-1,2,1,-5,4]));