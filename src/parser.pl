:- module(parser, [analyser_phrase/2]).

% Point d'entrée : convertit une chaîne en liste de mots minuscules, puis parse
analyser_phrase(Chaine, Intention) :-
    string_lower(Chaine, Min),
    split_string(Min, " ", " .,?!;:'\"", MotsStr),
    exclude(=(""), MotsStr, MotsFiltres),
    maplist(atom_string, Mots, MotsFiltres),
    phrase(commande(Intention), Mots), !.

analyser_phrase(_, inconnu).

% --- Règles DCG (Syntaxe + Extraction d'intention) ---

% Salutations
commande(saluer) --> salutation.
commande(quitter) --> [au, revoir] ; [bye] ; [quit] ; [exit].

% Présentation : "je m'appelle timothy" / "je suis timothy"
commande(se_presenter(Nom)) -->
    [je, m, appelle], [Nom] ;
    [je, suis], [Nom], { \+ adjectif_etat(Nom) }.

% État émotionnel : "je suis fatigue" / "je me sens bien"
commande(etat_utilisateur(Etat)) -->
    ([je, suis] ; [je, me, sens]),
    adjectif_etat_mot(Etat).

% Question sur le bot : "qui es tu" / "comment tu t'appelles"
commande(demande_identite) -->
    ([qui, es, tu] ; [comment, tu, t, appelles] ; [quel, est, ton, nom]).

% Requête métier : "quel est le temps de bono"
commande(temps_musicien(M)) -->
    [quel, est, le, temps, de], musicien(M).

% --- Lexique ---
salutation --> [bonjour] ; [salut] ; [hello] ; [coucou].

adjectif_etat(fatigue).
adjectif_etat(content).
adjectif_etat(stresse).
adjectif_etat_mot(E) --> [E], { adjectif_etat(E) }.

musicien(adam)  --> [adam].
musicien(bono)  --> [bono].
musicien(edge)  --> [edge].
musicien(larry) --> [larry].