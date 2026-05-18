//Funcion Sumar elementos en un arreglo
function sumarArreglo(arreglo) {
    return arreglo.reduce((a, b) => a + b, 0);
}

console.log(sumarArreglo([1,2,3,4]));