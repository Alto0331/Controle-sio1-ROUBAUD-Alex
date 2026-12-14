const readline = require("readline");
const rl = readline.createInterface({ input: process.stdin, output: process.stdout });

rl.question("Saisissez une phrase : ", (phrase) => {
    const voyelles = "aeiouyAEIOUY";
    let compteur = 0;

    for (let i = 0; i < phrase.length; i++) {
        if (voyelles.includes(phrase[i])) {
            compteur++;
        }
    }

    console.log("Nombre de voyelles : " + compteur);

    rl.close();
});
