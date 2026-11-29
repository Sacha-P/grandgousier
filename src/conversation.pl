:- module(conversation, [repondre/2, init_dialogue/0]).

:- dynamic utilisateur_nom/1.
:- dynamic dernier_sujet/1.

init_dialogue :-
    retractall(utilisateur_nom(_)),
    retractall(dernier_sujet(_)).

% --- Règles de réponse selon l'intention ---

repondre(saluer, Reponse) :-
    ( utilisateur_nom(Nom) ->
        format(atom(Reponse), 'Salut ~w ! De quoi veux-tu parler ?', [Nom])
    ;
        Reponse = 'Bonjour ! Comment t\'appelles-tu ?'
    ).

repondre(se_presenter(Nom), Reponse) :-
    retractall(utilisateur_nom(_)),
    assertz(utilisateur_nom(Nom)),
    format(atom(Reponse), 'Enchante ~w ! Comment puis-je t\'aider aujourd\'hui ?', [Nom]).

repondre(etat_utilisateur(fatigue), 'Tu devrais faire une pause, Prolog ne va pas s\'envoler.') :- !.
repondre(etat_utilisateur(stresse), 'Respire un coup, on avance etape par etape.') :- !.
repondre(etat_utilisateur(Etat), Reponse) :-
    format(atom(Reponse), 'Pourquoi te sens-tu ~w ?', [Etat]).

repondre(demande_identite, 'Je suis un agent conversationnel symbolique ecrit en SWI-Prolog.').

repondre(temps_musicien(M), Reponse) :-
    temps_u2(M, T),
    format(atom(Reponse), '~w met ~w minute(s) pour traverser le pont.', [M, T]).

repondre(inconnu, 'Je n\'ai pas compris. Peux-tu reformuler plus simplement ?').

% Base de faits
temps_u2(adam, 1).
temps_u2(bono, 2).
temps_u2(edge, 5).
temps_u2(larry, 10).