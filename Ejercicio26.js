//Funcion Verificar si los parentesis estan balanceados
function balanceados(texto) {
    let contador = 0;

    for (let letra of texto) {
        if (letra === "(") contador++;
        if (letra === ")") contador--;

        if (contador < 0) return false;
    }

    return contador === 0;
}

console.log(balanceados("(())"));