//Funcion Sumar los digitos de un numero
function sumaDigitos(numero) {
    return numero
        .toString()
        .split("")
        .reduce((a,b) => a + Number(b), 0);
}

console.log(sumaDigitos(1234));