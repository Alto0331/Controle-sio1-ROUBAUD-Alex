const readline = require("readline");
const rl = readline.createInterface({ input: process.stdin, output: process.stdout });

rl.question("Montant HT (en euros) : ", (saisie) => {
    const montantHt = parseFloat(saisie);

    let remise;
    if (montantHt >= 500) {
        remise = montantHt * 0.10;
    } else if (montantHt >= 100) {
        remise = montantHt * 0.05;
    } else {
        remise = 0;
    }

    const netHt = montantHt - remise;
    const tva = netHt * 0.20;
    const ttc = netHt + tva;

    console.log("Remise : " + remise.toFixed(2) + " €");
    console.log("Montant net HT : " + netHt.toFixed(2) + " €");
    console.log("TVA (20 %) : " + tva.toFixed(2) + " €");
    console.log("Montant TTC : " + ttc.toFixed(2) + " €");

    rl.close();
});
