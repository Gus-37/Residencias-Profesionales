//Funcion Calcular media, mediana y moda de un arreglo de numeros
function estadisticas(arreglo) {

    let media = arreglo.reduce((a,b) => a + b, 0) / arreglo.length;

    let ordenado = [...arreglo].sort((a,b) => a - b);

    let mediana = ordenado[Math.floor(ordenado.length / 2)];

    let frecuencia = {};
    let moda = arreglo[0];
    let maxFrecuencia = 0;

    for (let num of arreglo) {
        frecuencia[num] = (frecuencia[num] || 0) + 1;

        if (frecuencia[num] > maxFrecuencia) {
            maxFrecuencia = frecuencia[num];
            moda = num;
        }
    }

    return {
        media,
        mediana,
        moda
    };
}

console.log(estadisticas([1,2,2,3,4]));