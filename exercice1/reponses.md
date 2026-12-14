# Exercice 1 — Questions sur Git

## Question 11 — Lecture d'un `git status`

Affichage étudié :

```text
On branch main

Changes to be committed:
  (use "git restore --staged <file>..." to unstage)
        modified:   index.html

Changes not staged for commit:
  (use "git add <file>..." to update what will be committed)
        modified:   style.css

Untracked files:
  (use "git add <file>..." to include in what will be committed)
        script.js
```

### Situation de chacun des trois fichiers

- **`index.html` — modifié et déjà indexé (« Changes to be committed »).**
  Le fichier est suivi par Git, il a été modifié puis ajouté à l'index (`git add index.html` a
  déjà été fait). La nouvelle version est donc prête : elle partira telle quelle dans le prochain
  commit. Il ne reste plus rien en attente de validation pour ce fichier (le contenu de l'index et
  celui du répertoire de travail sont identiques).

- **`style.css` — modifié mais non indexé (« Changes not staged for commit »).**
  Le fichier est suivi par Git, il a été modifié dans le répertoire de travail, mais la
  modification n'a pas été ajoutée à l'index. Si l'on tape `git commit` maintenant, cette
  modification **ne sera pas** enregistrée : il faut d'abord `git add style.css`. À noter que
  `git status` propose aussi `git restore style.css` pour annuler la modification.

- **`script.js` — non suivi (« Untracked files »).**
  Ce fichier vient d'être créé : Git ne le connaît pas encore, il n'est donc ni indexé ni versionné.
  `git commit` l'ignorera complètement tant qu'il n'aura pas été ajouté avec `git add script.js`.

### Commandes pour enregistrer les trois fichiers dans un même commit

```bash
# 1. index.html est déjà dans l'index, il ne reste que style.css et script.js à ajouter
git add style.css script.js

# 2. vérification : les trois fichiers doivent apparaître sous "Changes to be committed"
git status

# 3. le commit unique contenant les trois fichiers
git commit -m "Ajout du script JS, mise à jour de index.html et du style"
```

Variante équivalente, en indexant tout le répertoire de travail d'un seul coup :

```bash
git add -A
git commit -m "Ajout du script JS, mise à jour de index.html et du style"
```

**Piège à éviter :** `git commit -a` (ou `-am`) ne suffit pas ici. Cette option n'indexe que les
fichiers **déjà suivis** : elle enregistrerait `index.html` et `style.css`, mais **oublierait
`script.js`**, qui est non suivi. Il faut obligatoirement un `git add` explicite (ou `git add -A`).

## Question 12 — Historique des commits, une ligne par commit

```bash
git log --oneline
```

Cette commande affiche un commit par ligne, sous la forme abrégée du SHA suivie du message du
commit (`a1b2c3d Ajout du script JS`).

Équivalents possibles :

```bash
git log --pretty=oneline                  # version longue du SHA
git log --format="%h %s"                  # même rendu, personnalisable
git log --oneline --graph --decorate      # avec la branche courante et un graphe
```

## Partie B — Preuve du dépôt

Résultat de la commande `git branch` exécutée dans le dépôt (question 5) :

```text
* main
```

L'astérisque indique la branche courante : le dépôt ne contient ici qu'une seule branche, `main`,
celle sur laquelle les commits ont été réalisés puis poussés vers `origin`.
