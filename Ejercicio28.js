// Funcion Busqueda Binaria
function busquedaBinaria(arreglo, objetivo) {

    let inicio = 0;
    let fin = arreglo.length - 1;

    while (inicio <= fin) {

        let medio = Math.floor((inicio + fin) / 2);

        if (arreglo[medio] === objetivo) {
            return medio;
        }

        if (arreglo[medio] < objetivo) {
            inicio = medio + 1;
        } else {
            fin = medio - 1;
        }
    }

    return -1;
}

console.log(busquedaBinaria([1,2,3,4,5], 4));