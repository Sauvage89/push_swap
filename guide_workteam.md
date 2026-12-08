# Bosser à plusieurs sur le même Git : branch et merge

On va être plusieurs à bosser sur le même repo, donc on va s'intéresser au
fonctionnement des `branch` et des `merge`.

---
## Le problème : tout le monde sur `main`

Pendant la piscine, on travaillait sur une seule et même branch : la `main`.
Le souci, c'est que là on sera deux à bosser sur la même branch.

**Exemple :**

1. worker1 et worker2 clonent le projet en même temps.
2. worker1 bosse et push son travail.
3. worker2 essaie de push aussi, mais il se prend une erreur disant que son
   `historique git n'est pas à jour`.

En fait, worker2 n'est plus à jour avec GitHub : il essaie de push à partir
d'un commit qui a déjà une « suite ». C'est ça qui fait planter le push.

---
## La solution : une branch par personne

On va donc utiliser les `branch`.

**Exemple :**

1. worker1 et worker2 clonent le projet en même temps.
2. worker1 crée sa propre branch `fix/logtime`.
3. worker1 push son travail sur `fix/logtime`.
4. worker2 crée sa propre branch `fix/pc_r3-r11-p5`.
5. worker2 push son travail sur `fix/pc_r3-r11-p5`.
6. worker2 appelle worker1 pour merge son travail sur `main`. Le merge se fait.
7. worker1 appelle worker2 pour merge son travail sur `main`. Le merge se fait.

---
## Le merge : là où ça peut se corser

Le `merge`, c'est le moment où on s'occupe des potentiels conflits de fichiers.
Cette étape peut être compliquée si le travail des deux personnes se touche de
près (même fichier, mêmes lignes...). C'est pour ça qu'il vaut toujours mieux
faire le `merge` à deux.
