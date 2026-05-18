//Funcion Verificar si dos palabras son anagramas
function sonAnagramas(a, b) {
    let texto1 = a.split("").sort().join("");
    let texto2 = b.split("").sort().join("");

    return texto1 === texto2;
}

console.log(sonAnagramas("juegos", "videos"));