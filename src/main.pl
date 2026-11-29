:- use_module(parser).
:- use_module(conversation).   % requiert ajouter méthodes requises 

/****************************************************/
% départ du programme le grand Gousier
main :-
    write('Bonjour, je suis Grandgousier, GGS pour les intimes,'),nl,
    write('conseiller en vin. En quoi puis-je vous etre utile ?'),nl,
    boucle_principale.

boucle_principale :-
    write('Vous :'), flush_output,
    read_line_to_string(user_input, String),
    analyser_phrase(String, Intention),       
    ( Intention == stop ->
        writeln('Merci de m\'avoir consulte.')
    ;
        repondre(Intention, Reponse),
        format('GGS : ~w~n', [Reponse]),
        boucle_principale    
    ).


% lance main sans demande explicite dans l'interpreteur
:- main,nl,nl.