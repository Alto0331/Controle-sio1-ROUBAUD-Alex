# Contrôle SIO 1 — Git, SQL (MySQL) et algorithmique

Dépôt de rendu du contrôle de la spécialité SIO 1.

## Identité

- **Nom :** ROUBAUD
- **Prénom :** Alex
- **Option :** SISR (Solutions d'infrastructure, systèmes et réseaux)

## Contenu du dépôt

| Dossier | Contenu |
| --- | --- |
| `exercice1/reponses.md` | Réponses aux questions sur Git + preuve du dépôt (`git branch`) |
| `exercice2/01_creation_base.sql` | Script de création de la base `facturation` (utf8mb4, 3 tables) |
| `exercice2/02_jeu_de_test.sql` | Jeu de test de la base `facturation` |
| `exercice3/` | Exercices d'algorithmique (`pseudo_code.md` + 3 scripts) |

## Rappel d'exécution de l'exercice 2

```bash
# Création de la base et des tables
mysql -u root -p < exercice2/01_creation_base.sql

# Insertion du jeu de test
mysql -u root -p facturation < exercice2/02_jeu_de_test.sql
```
