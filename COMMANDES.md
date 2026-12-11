# Grandgousier — commandes pour tester (Ubuntu / WSL)

## 1. Préparer le dossier

Les fichiers `grandgousier.pl`, `vins.pl` et `dialogue_enonce.txt` doivent
être dans le **même dossier**.

```bash
mkdir -p ~/grandgousier
```

```bash
cp /mnt/c/Users/VOTRE_NOM/Downloads/grandgousier.pl /mnt/c/Users/VOTRE_NOM/Downloads/vins.pl /mnt/c/Users/VOTRE_NOM/Downloads/dialogue_enonce.txt ~/grandgousier/
```

```bash
cd ~/grandgousier
```

## 2. Lancer le bot (mode interactif)

```bash
swipl grandgousier.pl
```

Le bot démarre tout seul et affiche `Vous :`. On tape une question, puis Entrée.

- `Fin.` termine le dialogue (on arrive alors à l'invite `?-` de Prolog).
- Pour relancer un dialogue sans quitter Prolog :

```prolog
grandgousier.
```

- Pour quitter Prolog :

```prolog
halt.
```

## 3. Rejouer tout le dialogue de l'énoncé d'un coup

```bash
swipl -q grandgousier.pl < dialogue_enonce.txt
```

Les questions ne sont pas réaffichées (elles viennent du fichier) : on voit
les 10 réponses dans l'ordre. Pour les garder dans un fichier :

```bash
swipl -q grandgousier.pl < dialogue_enonce.txt > resultat.txt
```

## 4. Après une modification du code

Si Prolog est encore ouvert (invite `?-`) :

```prolog
make.
```

Sinon, relancer simplement `swipl grandgousier.pl`.

## 5. Tester un prédicat à la main

À l'invite `?-` (après un `Fin.`) :

```prolog
simplifier([auriez,vous,d,autres,vins,de,bourgogne],L).
```

```prolog
uniformiser([que,donne,le,nuits,saint,georges,en,bouche],L).
```

```prolog
mots_clefs([quels,vin,de,region(bourgogne),me,conseillez,vous],C).
```

```prolog
produire_reponse([vous,auriez,un,graves],R).
```

```prolog
vins_selon(entre(20,35),L).
```

## 6. Questions à essayer

Dialogue de l'énoncé :

    Quels vins de Bourgogne me conseillez-vous ?
    Auriez-vous d'autres vins de Bourgogne ?
    Auriez-vous des vins entre 20 et 35 EUR ?
    Pourriez-vous m'en dire plus sur La Fleur de Pomys ?
    Que donne le Nuits-Saint-Georges en bouche ?
    Quel nez présente le Chambolle-Musigny ?
    Pour Noël, j'envisage de cuisiner du canard. Quel vin me conseillez-vous ?
    Vous auriez un Graves ?
    Que recouvre l'appellation Haut-Médoc ?
    Fin.

Autres questions comprises :

    Quels vins du Rhône me recommandez-vous ?
    En auriez-vous d'autres ?
    Avez-vous des vins entre 5 et 20 euros ?
    Auriez-vous d'autres vins entre 5 et 20 euros ?
    Combien coûte l'Hermitage ?
    Parlez-moi du Chambolle-Musigny.
    Auriez-vous du St Joseph ?
    Que donne le Saint-Joseph au nez ?
    Je vais cuisiner du poulet, quel vin me conseillez-vous ?
    Je cherche un vin fin
    Bonjour
