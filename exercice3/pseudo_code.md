# Exercice 3 — Pseudo-code

## Algorithme 1 — Prix TTC avec remise

ENTRÉE : montant HT
remise ← 0
SI montant HT ≥ 500 ALORS remise ← montant HT × 10 %
SINON SI montant HT ≥ 100 ALORS remise ← montant HT × 5 %
net HT ← montant HT − remise
TVA ← net HT × 20 %
TTC ← net HT + TVA
AFFICHER remise, net HT, TVA, TTC (arrondis à 2 décimales)

## Algorithme 2 — Statistiques sur des notes

notes ← [12, 8.5, 15, 10, 17, 6]
somme ← 0, min ← notes[0], max ← notes[0], compteur ← 0
POUR CHAQUE note DANS notes
    somme ← somme + note
    SI note < min ALORS min ← note
    SI note > max ALORS max ← note
    SI note ≥ 10 ALORS compteur ← compteur + 1
FIN POUR
moyenne ← somme / nombre de notes
AFFICHER moyenne (2 décimales), min, max, compteur

## Algorithme 3 — Compter les voyelles

ENTRÉE : phrase
voyelles ← "aeiouyAEIOUY"
compteur ← 0
POUR CHAQUE lettre DANS phrase
    SI lettre est dans voyelles ALORS compteur ← compteur + 1
FIN POUR
AFFICHER compteur
