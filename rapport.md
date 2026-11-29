# Le Grandgousier

Ce rapport a pour but de mettre en avant les étapes de développement de Grandgousier.

Ce dernier sera converti en PDF une fois le projet terminé.

## 1. La structure du projet

### main.pl

Sert de point d'entrée au programme, gère une boucle principale de dialogue et fait appel aux autres fichiers pour gérer les entrées/sorties conversationnelles.

### parser.pl

Sert à établir une série de modifications et de nettoyages des diverses chaînes de caractères :
* Gestion des majuscules et des minuscules
* Gestion de la ponctuation
* ...

### conversation.pl

Sert à définir une série de règles métier sur les opérations.
Reçoit un tableau des caractéristiques et du contexte de la conversation et renvoie une réponse adéquate.

Capable de :
* Vérifier une intention
* Deviner le contexte
* Formuler les réponses

### sommelier.pl

Sert à deviner quel vin est le plus adapté en fonction des propriétés du tableau de contexte.

Sera probablement basé sur une recherche en profondeur standard, vu qu'il n'y a pas des milliers de vins codés en dur dans cet exemple.
