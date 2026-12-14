const notes = [12, 8.5, 15, 10, 17, 6];

let somme = 0;
let min = notes[0];
let max = notes[0];
let compteur = 0;

for (let i = 0; i < notes.length; i++) {
    somme += notes[i];
    if (notes[i] < min) min = notes[i];
    if (notes[i] > max) max = notes[i];
    if (notes[i] >= 10) compteur++;
}

const moyenne = somme / notes.length;

console.log("Moyenne : " + moyenne.toFixed(2));
console.log("Note la plus basse : " + min);
console.log("Note la plus haute : " + max);
console.log("Notes >= 10 : " + compteur);
