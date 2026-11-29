# Le grand gousier 

ce rapport a pour but de mettre en avances les étapes de développmetn du grand gousier.

ce derniers seras traduis en pdf une fois le projet terminer.

## 1. La structure du projet

### main.pl

    Sert de point d'entrée au programme, gère une boule principale de dialogue et fait appels aux autres fichier pour gérer les input outputs conversationnels.

### parser.pl

    Sert à établir une série de modification nettoyage des diversers string:
        * Gestion des majuscules minuscules
        * Gestion de la ponctuation
        * ....

### conversation.pl

    Sert a définir une série de regles métier sur les opération.
    recoit un tableaux des caractéristique et du contexte de la conversation et renvoie une réponse adéquate

    Capable de :
        * vérifier une intention 
        * deviner le contexte
        * formuler les réponses

### somelier.pl

    Sert à deviner quel vin est le plus adapté en fonction des propriéter du tableaux contexte.

    seras probablement basé sur une recherche par arbre en profondeur standart vu qu'il n'y as pas de millier de vin hardcodé dans cet exemple 