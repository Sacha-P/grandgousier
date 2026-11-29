:- module(conversation, [
    produire_reponse/2
]).

:- use_module(library(lists)).
:- use_module(sommelier).

:- dynamic regle_rep/4.

/* --------------------------------------------------------------------- */
/*                                                                       */
/*        PRODUIRE_REPONSE(L_Mots,L_Lignes_reponse) :                    */
/*                                                                       */
/*        Input : une liste de mots L_Mots representant la question      */
/*                de l'utilisateur                                       */
/*        Output : une liste de listes de mots correspondant a la        */
/*                 reponse fournie par le bot                            */
/*                                                                       */
/* --------------------------------------------------------------------- */

produire_reponse(L,[L1]) :-
   member(fin,L),
   L1 = [merci, de, m, '\'', avoir, consulte, '.'], !.

produire_reponse(L,Rep) :-
   trouver_mclefs(L,L_Mclefs),
   sortkeywords(L_Mclefs,L_Mclefs_Tries),
   member([M,_],L_Mclefs_Tries),
   clause(regle_rep(M,_,Pattern,Rep),Body),
   match_pattern(Pattern,L),
   call(Body), !.

produire_reponse(_,[L1,L2]) :-
   L1 = [je, ne, sais, pas, '.'],
   L2 = [pourriez, vous, reformuler, votre, question, '?'].


/* --------------------------------------------------------------------- */
/*                 EXTRACTION ET TRI DES MOTS-CLEFS                      */
/* --------------------------------------------------------------------- */

trouver_mclefs([],[]).
trouver_mclefs([M|T],[[M,I]|T1]) :- mclef(M,I), !, trouver_mclefs(T,T1).
trouver_mclefs([_|T],T1) :- trouver_mclefs(T,T1).

/****************************************************************************/
% sortkeywords(+KeyWordList,?SortedList)
%    returns a list with the keywords sorted according to their importance
%    this routine implements a simple bubble sort, customized for this
%    application

sortkeywords(X,Y) :- sort_aux(X,A,1), !, sortkeywords(A,Y).
sortkeywords(X,Y) :- sort_aux(X,Y,_).

sort_aux([],[],0).
sort_aux([X],[X],0).
sort_aux([[A,X],[B,Y]|T],[[B,Y],[A,X]|T],1) :- X < Y.
sort_aux([X,Y|T],[X|T2],S) :- sort_aux([Y|T],T2,S).


/* --------------------------------------------------------------------- */
/*                    CORRESPONDANCE DE PATTERNS                         */
/* --------------------------------------------------------------------- */

match_pattern(Pattern,Lmots) :-
   nom_vins_uniforme(Lmots,L_mots_unif),
   sublist(Pattern,L_mots_unif).

match_pattern(LPatterns,Lmots) :-
   nom_vins_uniforme(Lmots,L_mots_unif),
   match_pattern_dist([100|LPatterns],L_mots_unif).

match_pattern_dist([],_).
match_pattern_dist([N,Pattern|Lpatterns],Lmots) :-
   within_dist(N,Pattern,Lmots,Lmots_rem),
   match_pattern_dist(Lpatterns,Lmots_rem).

within_dist(_,Pattern,Lmots,Lmots_rem) :-
   prefixrem(Pattern,Lmots,Lmots_rem).
within_dist(N,Pattern,[_|Lmots],Lmots_rem) :-
   N > 1, Naux is N-1,
  within_dist(Naux,Pattern,Lmots,Lmots_rem).

sublist(SL,L) :-
   prefix(SL,L), !.
sublist(SL,[_|T]) :- sublist(SL,T).

sublistrem(SL,L,Lr) :-
   prefixrem(SL,L,Lr), !.
sublistrem(SL,[_|T],Lr) :- sublistrem(SL,T,Lr).

prefixrem([],L,L).
prefixrem([H|T],[H|L],Lr) :- prefixrem(T,L,Lr).

nom_vins_uniforme(Lmots,L_mots_unif) :-
   L1 = Lmots,
   replace_vin([la,fleur,de,pomys,2012],la_fleur_de_pomys_2012,L1,L2),
   replace_vin([la,fleur,de,pomys],la_fleur_de_pomys_2012,L2,L3),
   replace_vin([nuitssaintgeorges],nuits_saint_georges_2013,L3,L4),
   replace_vin([nuits,saint,georges],nuits_saint_georges_2013,L4,L5),
   replace_vin([chambollemusigny],chambolle_musigny_2012,L5,L6),
   replace_vin([chambolle,musigny],chambolle_musigny_2012,L6,L7),
   replace_vin([hautmedoc],haut_medoc,L7,L8),
   replace_vin([haut,medoc],haut_medoc,L8,L9),
   replace_vin([coteaux,bourguignons],coteaux_bourguignons_2014,L9,L10),
   replace_vin([bourgogne,pinot,noir],bourgogne_pinot_noir_2014,L10,L11),
   replace_vin([hautes,cotes,de,nuits],hautes_cotes_de_nuits_2014,L11,L12),
   replace_vin([hermitage,rouge],hermitage_rouge_2007,L12,L13),
   replace_vin([ch,'.',menota],ch_menota_2014,L13,L14),
   L_mots_unif = L14.

replace_vin(L,X,In,Out) :-
   append(L,Suf,In), !, Out = [X|Suf].
replace_vin(_,_,[],[]) :- !.
replace_vin(L,X,[H|In],[H|Out]) :-
   replace_vin(L,X,In,Out).


/* --------------------------------------------------------------------- */
/*                       MOTS-CLEFS ET PRIORITES                         */
/* --------------------------------------------------------------------- */

mclef(canard,20).
mclef(lappellation,15).
mclef(appellation,15).
mclef(bouche,12).
mclef(nez,12).
mclef(plus,12).
mclef(description,12).
mclef(entre,12).
mclef(dautres,11).
mclef(autres,11).
mclef(graves,10).
mclef(bourgogne,8).
mclef(bordeaux,8).
mclef(rhone,8).
mclef(prix,8).
mclef(vin,5).
mclef(vins,5).
mclef(bonjour,1).


/* --------------------------------------------------------------------- */
/*                        REGLES DE CONVERSATION                         */
/* --------------------------------------------------------------------- */

% --- Accords mets-vins ---

regle_rep(canard,1,
  [ canard ],
  Rep) :-
     accord_met(canard,Rep).

% --- Informations sur une appellation ---

regle_rep(lappellation,1,
  [ lappellation, App ],
  Rep) :-
     info_appellation(App,Rep).

regle_rep(appellation,1,
  [ appellation, App ],
  Rep) :-
     info_appellation(App,Rep).

% --- Impression en bouche ---

regle_rep(bouche,1,
  [ que, donne, le, Vin, en, bouche ],
  Rep) :-
     bouche(Vin,Rep).

regle_rep(bouche,2,
  [ bouche, Vin ],
  Rep) :-
     bouche(Vin,Rep).

% --- Impression au nez ---

regle_rep(nez,1,
  [ quel, nez, presente, le, Vin ],
  Rep) :-
     nez(Vin,Rep).

regle_rep(nez,2,
  [ nez, du, Vin ],
  Rep) :-
     nez(Vin,Rep).

% --- Description detaillee d'un vin ---

regle_rep(plus,1,
  [ dire, plus, sur, Vin ],
  Rep) :-
     description(Vin,Rep).

regle_rep(description,1,
  [ description, Vin ],
  Rep) :-
     description(Vin,Rep).

% --- Recherche par fourchette de prix ---

regle_rep(entre,1,
  [ vins, entre, X, et, Y, eur ],
  Rep) :-
     lvins_prix_min_max(X,Y,Lvins),
     rep_lvins_min_max(Lvins,Rep).

regle_rep(entre,2,
  [ vins, entre, X, et, Y ],
  Rep) :-
     lvins_prix_min_max(X,Y,Lvins),
     rep_lvins_min_max(Lvins,Rep).

% --- Autres vins d'une region ---

regle_rep(dautres,1,
  [ dautres, vins, de, Region ],
  Rep) :-
     lvins_region(Region,autre,Lvins),
     rep_lvins_region(Lvins,autre,Rep).

regle_rep(autres,1,
  [ autres, vins, de, Region ],
  Rep) :-
     lvins_region(Region,autre,Lvins),
     rep_lvins_region(Lvins,autre,Rep).

% --- Recherche par appellation ---

regle_rep(graves,1,
  [ graves ],
  Rep) :-
     lvins_appellation(graves,Lvins),
     rep_lvins_appellation(Lvins,Rep).

% --- Premier conseil par region ---

regle_rep(bourgogne,1,
  [ vins, de, bourgogne ],
  Rep) :-
     lvins_region(bourgogne,premier_conseil,Lvins),
     rep_lvins_region(Lvins,premier_conseil,Rep).

regle_rep(bordeaux,1,
  [ vins, de, bordeaux ],
  Rep) :-
     lvins_region(bordeaux,premier_conseil,Lvins),
     rep_lvins_region(Lvins,premier_conseil,Rep).

regle_rep(rhone,1,
  [ vins, du, rhone ],
  Rep) :-
     lvins_region(rhone,premier_conseil,Lvins),
     rep_lvins_region(Lvins,premier_conseil,Rep).

% --- Prix d'un vin specifique ---

regle_rep(prix,1,
  [ prix, du, Vin ],
  [ [ 'le', Nom, 'coute', P, 'EUR', Cond, '.' ] ]) :-
     nom(Vin,Nom),
     prix(Vin,P),
     conditionnement(Vin,Cond).

% --- Salutation ---

regle_rep(bonjour,1,
  [ bonjour ],
  [ [ 'bonjour, en quoi puis-je vous etre utile ?' ] ]).
