:- use_module(library(lists)).

% La base de connaissances (regions, appellations, vins, plats)
:- consult(vins).

/* --------------------------------------------------------------------- */
/*                                                                       */
/*        PRODUIRE_REPONSE(L_Mots,L_Lignes_reponse) :                    */
/*                                                                       */
/*        Input : une liste de mots L_Mots representant la question      */
/*                de l'utilisateur                                       */
/*        Output : une liste de liste de lignes correspondant a la       */
/*                 reponse fournie par le bot                            */
/*                                                                       */
/* --------------------------------------------------------------------- */

:- dynamic regle_rep/4.
:- discontiguous regle_rep/4.

produire_reponse([fin],[L1]) :-
   L1 = [merci, de, m, '\'', avoir, consulte, '.'], !.

produire_reponse(L,Rep) :-
   simplifier(L,Ls),
   uniformiser(Ls,Lu),
   mots_clefs(Lu,Clefs),
   member(M,Clefs),
   clause(regle_rep(M,_,Pattern,Rep),Condition),
   correspond(Pattern,Lu),
   call(Condition), !.

produire_reponse(_,[L1,L2,L3,L4]) :-
   L1 = [je, ne, suis, pas, sur, d, '\'', avoir, bien, compris, '.'],
   L2 = ['Vous pouvez me demander les vins d\'une region ou d\'une'],
   L3 = ['appellation, des vins entre deux prix, la description, le nez'],
   L4 = ['ou la bouche d\'un vin, ou un conseil pour accompagner un plat.'].


/* --------------------------------------------------------------------- */
/*                                                                       */
/*   SIMPLIFIER(L_Mots,L_Simpl) : ramene les mots de meme sens a un      */
/*   seul mot                                                            */
/*                                                                       */
/* --------------------------------------------------------------------- */

% simplification(Mot,Mot_retenu)

simplification(vins,vin).
simplification(autres,autre).
simplification(st,saint).
simplification(conseilleriez,conseillez).
simplification(recommandez,conseillez).
simplification(proposez,conseillez).
simplification(suggerez,conseillez).
simplification(parlez,decrivez).
simplification(presentez,decrivez).
simplification(preparer,cuisiner).
simplification(manger,cuisiner).
simplification(servir,cuisiner).
simplification(coute,prix).
simplification(combien,prix).

simplifier([],[]).
simplifier([M|L],[S|Ls]) :-
   simplification(M,S), !,
   simplifier(L,Ls).
simplifier([M|L],[M|Ls]) :-
   simplifier(L,Ls).


/* --------------------------------------------------------------------- */
/*                                                                       */
/*   UNIFORMISER(L_Mots,L_Unif) : remplace les noms de vins,             */
/*   d'appellations, de regions et de plats par un terme                 */
/*                                                                       */
/*   Ex : [le,nuits,saint,georges] devient                               */
/*        [le,vin(nuits_saint_georges_2013)]                             */
/*                                                                       */
/* --------------------------------------------------------------------- */

% entite(Mots,Terme) : la suite de mots Mots designe l'entite Terme

entite(Mots,vin(Id))          :- alias(Id,Mots).
entite(Mots,appellation(App)) :- alias_appellation(App,Mots).
entite(Mots,region(Reg))      :- alias_region(Reg,Mots).
entite(Mots,plat(Plat))       :- alias_plat(Plat,Mots).

uniformiser([],[]).
uniformiser(L,[Terme|Lu]) :-
   plus_long_alias(L,Terme,Reste), !,
   uniformiser(Reste,Lu).
uniformiser([M|L],[M|Lu]) :-
   uniformiser(L,Lu).

% plus_long_alias(L,Terme,Reste) : Terme est l'entite designee par le
% plus long alias qui commence la liste L ; Reste est la suite de L

plus_long_alias(L,Terme,Reste) :-
   findall(N-T-R,
           ( entite(Mots,T), append(Mots,R,L), length(Mots,N) ),
           Candidats),
   Candidats = [_|_],
   findall(N, member(N-_-_,Candidats), Longueurs),
   max_list(Longueurs,Max),
   member(Max-Terme-Reste,Candidats), !.


/* --------------------------------------------------------------------- */
/*                                                                       */
/*   MOTS_CLEFS(L_Unif,Clefs) : les mots-clefs de la question, du plus   */
/*   important au moins important                                        */
/*                                                                       */
/* --------------------------------------------------------------------- */

mots_clefs(L,Clefs) :-
   findall(I-C, ( member(M,L), clef_de(M,C), mclef(C,I) ), Paires),
   sort(0, @>, Paires, Triees),
   findall(C, member(_-C,Triees), Clefs).

% clef_de(Element,Clef) : un mot donne lui-meme, un terme donne son nom
%   Ex : clef_de(bouche,bouche), clef_de(region(bourgogne),region)

clef_de(M,M) :- atom(M).
clef_de(T,C) :- compound(T), functor(T,C,1).


/* --------------------------------------------------------------------- */
/*                                                                       */
/*   CORRESPOND(Pattern,L_Unif) : les elements de Pattern se retrouvent  */
/*   dans la question, dans le meme ordre                                */
/*                                                                       */
/*   Ex : [vin(V),bouche] correspond a [que,donne,le,vin(x),en,bouche]   */
/*                                                                       */
/* --------------------------------------------------------------------- */

% CORRECTION 1 : remplace match_pattern/2 du squelette

correspond([],_).
correspond([E|Es],[E|Ms]) :-
   correspond(Es,Ms).
correspond([E|Es],[_|Ms]) :-
   correspond([E|Es],Ms).


/* --------------------------------------------------------------------- */
/*                                                                       */
/*                          LES MOTS-CLEFS                               */
/*                                                                       */
/*   mclef(Mot,Importance)                                               */
/*                                                                       */
/* --------------------------------------------------------------------- */

mclef(autre,12).
mclef(entre,11).
mclef(bouche,10).
mclef(nez,10).
mclef(prix,10).
mclef(plus,9).
mclef(decrivez,9).
mclef(plat,9).
mclef(cuisiner,8).
mclef(appellation,6).
mclef(region,5).
mclef(vin,4).
mclef(conseillez,3).


/* --------------------------------------------------------------------- */
/*                                                                       */
/*                     OUTILS DE PRESENTATION                            */
/*                                                                       */
/* --------------------------------------------------------------------- */

% nb_max_vins(N) : nombre de vins proposes dans une meme reponse
nb_max_vins(3).

% texte_prix(Prix,Texte) : ecrit un prix avec une virgule
%   Ex : texte_prix(7.99,T) donne T = '7,99'
texte_prix(Prix,Texte) :-
   format(atom(A),'~2f',[Prix]),
   atomic_list_concat(Morceaux,'.',A),
   atomic_list_concat(Morceaux,',',Texte).

% lignes_vin(Id,Lignes) : les deux lignes qui presentent un vin
lignes_vin(Id,[ ['-',Nom,','], [Ligne2] ]) :-
   nom(Id,Nom),
   resume(Id,Resume),
   prix(Id,Prix),
   texte_prix(Prix,TexteP),
   format(atom(Ligne2),'  ~w (~w EUR la bouteille)',[Resume,TexteP]).

% lignes_vins(Ids,Lignes) : les lignes qui presentent une liste de vins
lignes_vins([],[]).
lignes_vins([Id|Ids],Lignes) :-
   lignes_vin(Id,L1),
   lignes_vins(Ids,L2),
   append(L1,L2,Lignes).

% premiers(N,L,Debut,Reste) : Debut contient les N premiers elements
% de L, Reste contient les suivants
premiers(0,L,[],L) :- !.
premiers(_,[],[],[]) :- !.
premiers(N,[X|L],[X|Debut],Reste) :-
   N1 is N-1,
   premiers(N1,L,Debut,Reste).

% le_nom(Id,Mots) : le nom du vin precede de "le", sauf s'il commence
% deja par "La"
le_nom(Id,[Nom]) :-
   nom(Id,Nom),
   sub_atom(Nom,0,_,_,'La '), !.
le_nom(Id,[le,Nom]) :-
   nom(Id,Nom).

% phrase_vin(Id,Lignes) : propose un seul vin, en une phrase
phrase_vin(Id,[L1,[L2]]) :-
   le_nom(Id,LeNom),
   append([oui, ',', je, vous, conseille],LeNom,L1),
   prix(Id,Prix),
   texte_prix(Prix,TexteP),
   format(atom(L2),'(~w EUR la bouteille).',[TexteP]).


/* --------------------------------------------------------------------- */
/*                                                                       */
/*                 CHOIX DES VINS ET MEMOIRE DU DIALOGUE                 */
/*                                                                       */
/*   Un critere de choix est un terme : region(Reg), appellation(App)    */
/*   ou entre(Min,Max)                                                   */
/*                                                                       */
/* --------------------------------------------------------------------- */

% satisfait(Id,Critere) : le vin Id repond au critere
satisfait(Id,region(Reg))      :- region(Id,Reg).
satisfait(Id,appellation(App)) :- appellation(Id,App).
satisfait(Id,entre(Min,Max))   :- prix(Id,P), Min =< P, P =< Max.

% vins_selon(Critere,Ids) : les vins qui repondent au critere, du moins
% cher au plus cher
vins_selon(Critere,Ids) :-
   findall(Prix-Id, ( satisfait(Id,Critere), prix(Id,Prix) ), Paires),
   keysort(Paires,Triees),
   findall(Id, member(_-Id,Triees), Ids).

% memoire_vins(Critere,Reste) : le dernier critere utilise et les vins
% pas encore presentes pour ce critere
:- dynamic memoire_vins/2.

memoriser(Critere,Reste) :-
   retractall(memoire_vins(_,_)),
   assertz(memoire_vins(Critere,Reste)).

% intro(Critere,Ligne) : la premiere ligne de la reponse
intro(region(_),      [en, premier, conseil, ',', je, vous, propose, les, vins, suivants]).
intro(appellation(_), [oui, ',', je, vous, conseille]).
intro(entre(_,_),     [oui, ',', je, vous, conseille]).

% proposer(Critere,Rep) : premiere reponse pour un critere
proposer(Critere,Rep) :-
   vins_selon(Critere,Ids),
   rep_proposer(Ids,Critere,Rep).

% aucun vin, un seul vin, plusieurs vins
rep_proposer([],_,[L1,L2]) :-
   L1 = [non, ',', desole, ',', je, n, '\'', ai, pas, de, vin, qui, corresponde],
   L2 = [a, votre, demande, '.'].
rep_proposer([Id],Critere,Rep) :-
   memoriser(Critere,[]),
   phrase_vin(Id,Rep).
rep_proposer([Id1,Id2|Ids],Critere,[Intro|Lignes]) :-
   nb_max_vins(N),
   premiers(N,[Id1,Id2|Ids],Premiers,Reste),
   lignes_vins(Premiers,Lignes),
   memoriser(Critere,Reste),
   intro(Critere,Intro).

% autres(Rep) : la suite de la derniere liste presentee
autres(Rep) :-
   memoire_vins(Critere,Reste), !,
   rep_autres(Reste,Critere,Rep).
autres([L1,L2]) :-
   L1 = [je, ne, vous, ai, pas, encore, propose, de, vins, '.'],
   L2 = ['Demandez-moi par exemple les vins d\'une region.'].

rep_autres([],_,[L1,L2]) :-
   L1 = [non, ',', je, vous, ai, presente, tous, les, vins, qui],
   L2 = [correspondent, a, votre, demande, '.'].
rep_autres([Id|Ids],Critere,[Intro|Lignes]) :-
   nb_max_vins(N),
   premiers(N,[Id|Ids],Suivants,Reste),
   lignes_vins(Suivants,Lignes),
   memoriser(Critere,Reste),
   Intro = [oui, '.', je, dispose, aussi, de].

% autres_selon(Critere,Rep) : la suite si c'est le critere de la
% derniere liste, une nouvelle liste sinon
autres_selon(Critere,Rep) :-
   memoire_vins(Critere,_), !,
   autres(Rep).
autres_selon(Critere,Rep) :-
   proposer(Critere,Rep).

% bornes(X,Y,Min,Max) : range deux prix dans l'ordre croissant
bornes(X,Y,Min,Max) :-
   number(X), number(Y),
   Min is min(X,Y),
   Max is max(X,Y).


/* --------------------------------------------------------------------- */
/*                                                                       */
/*                            LES REGLES                                 */
/*                                                                       */
/*   regle_rep(Mot_clef,Numero,Pattern,Reponse) :- Condition.            */
/*                                                                       */
/* --------------------------------------------------------------------- */

% ----------------------------------------------------------------%
% D'autres vins
%   Ex : Auriez-vous d'autres vins de Bourgogne ?

regle_rep(autre,1,
  [ autre, region(Region) ],
  Rep ) :-

     autres_selon(region(Region),Rep).

regle_rep(autre,2,
  [ autre, entre, X, et, Y ],
  Rep ) :-

     bornes(X,Y,Min,Max),
     autres_selon(entre(Min,Max),Rep).

regle_rep(autre,3,
  [ autre, appellation(App) ],
  Rep ) :-

     autres_selon(appellation(App),Rep).

regle_rep(autre,4,
  [ autre ],
  Rep ) :-

     autres(Rep).

% ----------------------------------------------------------------%
% Les vins entre deux prix (remplace la regle vins/2 du squelette)
%   Ex : Auriez-vous des vins entre 20 et 35 EUR ?

regle_rep(entre,1,
  [ entre, X, et, Y ],
  Rep ) :-

     bornes(X,Y,Min,Max),
     proposer(entre(Min,Max),Rep).

% ----------------------------------------------------------------%
% La bouche d'un vin
%   Ex : Que donne le Nuits-Saint-Georges en bouche ?

regle_rep(bouche,1,
  [ vin(Vin), bouche ],
  Rep ) :-

     rep_bouche(Vin,Rep).

regle_rep(bouche,2,
  [ bouche, vin(Vin) ],
  Rep ) :-

     rep_bouche(Vin,Rep).

regle_rep(bouche,3,
  [ bouche ],
  [ [de, quel, vin, souhaitez, vous, connaitre, la, bouche, '?'] ]).

rep_bouche(Vin,Rep) :-
   bouche(Vin,Rep), !.
rep_bouche(Vin,[L1,L2]) :-
   nom(Vin,Nom),
   L1 = [desole, ',', mon, catalogue, ne, decrit, pas, la, bouche, du],
   L2 = [Nom, '.'].

% ----------------------------------------------------------------%
% Le nez d'un vin
%   Ex : Quel nez presente le Chambolle-Musigny ?

regle_rep(nez,1,
  [ nez, vin(Vin) ],
  Rep ) :-

     rep_nez(Vin,Rep).

regle_rep(nez,2,
  [ vin(Vin), nez ],
  Rep ) :-

     rep_nez(Vin,Rep).

regle_rep(nez,3,
  [ nez ],
  [ [de, quel, vin, souhaitez, vous, connaitre, le, nez, '?'] ]).

rep_nez(Vin,Rep) :-
   nez(Vin,Rep), !.
rep_nez(Vin,[L1,L2]) :-
   nom(Vin,Nom),
   L1 = [desole, ',', mon, catalogue, ne, decrit, pas, le, nez, du],
   L2 = [Nom, '.'].

% ----------------------------------------------------------------%
% Le prix d'un vin
%   Ex : Combien coute l'Hermitage ?

regle_rep(prix,1,
  [ prix, vin(Vin) ],
  Rep ) :-

     rep_prix(Vin,Rep).

regle_rep(prix,2,
  [ vin(Vin), prix ],
  Rep ) :-

     rep_prix(Vin,Rep).

regle_rep(prix,3,
  [ prix ],
  [ [de, quel, vin, souhaitez, vous, connaitre, le, prix, '?'] ]).

rep_prix(Vin,[Ligne]) :-
   le_nom(Vin,LeNom),
   prix(Vin,Prix),
   texte_prix(Prix,TexteP),
   append(LeNom,[coute, TexteP, 'EUR', la, bouteille, '.'],Ligne).

% ----------------------------------------------------------------%
% En dire plus sur un vin ou sur une appellation
%   Ex : Pourriez-vous m'en dire plus sur La Fleur de Pomys ?
%        Parlez-moi du Chambolle-Musigny.

regle_rep(plus,1,
  [ plus, vin(Vin) ],
  Rep ) :-

     rep_description(Vin,Rep).

regle_rep(plus,2,
  [ plus, appellation(App) ],
  Rep ) :-

     rep_appellation(App,Rep).

regle_rep(decrivez,1,
  [ decrivez, vin(Vin) ],
  Rep ) :-

     rep_description(Vin,Rep).

regle_rep(decrivez,2,
  [ decrivez, appellation(App) ],
  Rep ) :-

     rep_appellation(App,Rep).

% la reponse commence par la region du vin
rep_description(Vin,[ [NomRegion,'.'] | Lignes ]) :-
   description(Vin,Lignes), !,
   region(Vin,Region),
   nom_region(Region,NomRegion).
rep_description(Vin,[L1,L2]) :-
   nom(Vin,Nom),
   L1 = [desole, ',', mon, catalogue, ne, donne, pas, de, description, du],
   L2 = [Nom, '.'].

% ----------------------------------------------------------------%
% Le vin qui accompagne un plat
%   Ex : J'envisage de cuisiner du canard. Quel vin me conseillez-vous ?

regle_rep(plat,1,
  [ plat(Plat) ],
  Rep ) :-

     accord(Plat,Rep).

% le plat n'est pas dans la base
regle_rep(cuisiner,1,
  [ cuisiner ],
  [ [desole, ',', je, n, '\'', ai, pas, encore, de, conseil, pour, ce, plat, '.'] ]).

% ----------------------------------------------------------------%
% Les appellations
%   Ex : Que recouvre l'appellation Haut-Medoc ?
%        Vous auriez un Graves ?

regle_rep(appellation,1,
  [ appellation, appellation(App) ],
  Rep ) :-

     rep_appellation(App,Rep).

% "Hermitage" est reconnu comme un vin : on retrouve son appellation
regle_rep(appellation,2,
  [ appellation, vin(Vin) ],
  Rep ) :-

     appellation(Vin,App),
     rep_appellation(App,Rep).

% le nom d'une appellation seul : on propose ses vins
regle_rep(appellation,3,
  [ appellation(App) ],
  Rep ) :-

     proposer(appellation(App),Rep).

regle_rep(appellation,4,
  [ appellation ],
  [ [quelle, appellation, vous, interesse, '?'] ]).

rep_appellation(App,Rep) :-
   description_appellation(App,Rep), !.
rep_appellation(App,[L1,L2]) :-
   nom_appellation(App,Nom),
   L1 = [desole, ',', je, n, '\'', ai, pas, de, description, de, l, '\'', appellation],
   L2 = [Nom, '.'].

% ----------------------------------------------------------------%
% Les vins d'une region
%   Ex : Quels vins de Bourgogne me conseillez-vous ?

regle_rep(region,1,
  [ region(Region) ],
  Rep ) :-

     proposer(region(Region),Rep).

% ----------------------------------------------------------------%
% Un vin cite par son nom, sans autre precision
%   Ex : Auriez-vous du Saint-Joseph ?

regle_rep(vin,1,
  [ vin(Vin) ],
  Rep ) :-

     phrase_vin(Vin,Rep).

% ----------------------------------------------------------------%
% Une demande de conseil sans critere
%   Ex : Quel vin me conseillez-vous ?

regle_rep(vin,2,
  [ vin ],
  Rep ) :-

     rep_precisez(Rep).

regle_rep(conseillez,1,
  [ conseillez ],
  Rep ) :-

     rep_precisez(Rep).

rep_precisez([L1,L2]) :-
   L1 = [pour, vous, conseiller, un, vin, ',', 'dites-moi', une, region, ','],
   L2 = [une, tranche, de, prix, ou, le, plat, que, vous, cuisinez, '.'].




/* --------------------------------------------------------------------- */
/*                                                                       */
/*          CONVERSION D'UNE QUESTION DE L'UTILISATEUR EN                */
/*                        LISTE DE MOTS                                  */
/*                                                                       */
/* --------------------------------------------------------------------- */

% lire_question(L_Mots)

lire_question(LMots) :- read_atomics(LMots).



/*****************************************************************************/
% my_char_type(+Char,?Type)
%    Char is an ASCII code.
%    Type is whitespace, punctuation, numeric, alphabetic, or special.

my_char_type(46,period) :- !.
my_char_type(X,alphanumeric) :- X >= 65, X =< 90, !.
% CORRECTION 2 : la borne est 122 (z) et non 123
my_char_type(X,alphanumeric) :- X >= 97, X =< 122, !.
my_char_type(X,alphanumeric) :- X >= 48, X =< 57, !.
my_char_type(X,whitespace) :- X =< 32, !.
my_char_type(X,punctuation) :- X >= 33, X =< 47, !.
my_char_type(X,punctuation) :- X >= 58, X =< 64, !.
my_char_type(X,punctuation) :- X >= 91, X =< 96, !.
my_char_type(X,punctuation) :- X >= 123, X =< 126, !.
my_char_type(_,special).


/*****************************************************************************/
% lower_case(+C,?L)
%   If ASCII code C is an upper-case letter, then L is the
%   corresponding lower-case letter. Otherwise L=C.

lower_case(X,Y) :-
	X >= 65,
	X =< 90,
	Y is X + 32, !.

lower_case(X,X).


/*****************************************************************************/
% read_lc_string(-String)
%  Reads a line of input into String as a list of ASCII codes,
%  with all capital letters changed to lower case.

% CORRECTION 3 : les lettres accentuees perdent leur accent (sans_accent/2)
read_lc_string(String) :-
	get0(FirstChar),
	lower_case(FirstChar,LChar),
	sans_accent(LChar,NChar),
	read_lc_string_aux(NChar,String).

read_lc_string_aux(10,[]) :- !.  % end of line

% CORRECTION 4 : la fin de fichier est traitee comme le mot "fin"
read_lc_string_aux(-1,[32,102,105,110]) :- !.  % end of file : " fin"

read_lc_string_aux(LChar,[LChar|Rest]) :- read_lc_string(Rest).


/*****************************************************************************/
% sans_accent(+C,?N)
%   N est le code de la lettre C sans son accent. Sinon N=C.
%   (ajoute pour la CORRECTION 3)

sans_accent(224,97)  :- !.   % a accent grave
sans_accent(226,97)  :- !.   % a accent circonflexe
sans_accent(228,97)  :- !.   % a trema
sans_accent(231,99)  :- !.   % c cedille
sans_accent(232,101) :- !.   % e accent grave
sans_accent(233,101) :- !.   % e accent aigu
sans_accent(234,101) :- !.   % e accent circonflexe
sans_accent(235,101) :- !.   % e trema
sans_accent(238,105) :- !.   % i accent circonflexe
sans_accent(239,105) :- !.   % i trema
sans_accent(244,111) :- !.   % o accent circonflexe
sans_accent(246,111) :- !.   % o trema
sans_accent(249,117) :- !.   % u accent grave
sans_accent(251,117) :- !.   % u accent circonflexe
sans_accent(252,117) :- !.   % u trema
sans_accent(192,97)  :- !.   % A accent grave
sans_accent(194,97)  :- !.   % A accent circonflexe
sans_accent(196,97)  :- !.   % A trema
sans_accent(199,99)  :- !.   % C cedille
sans_accent(200,101) :- !.   % E accent grave
sans_accent(201,101) :- !.   % E accent aigu
sans_accent(202,101) :- !.   % E accent circonflexe
sans_accent(203,101) :- !.   % E trema
sans_accent(206,105) :- !.   % I accent circonflexe
sans_accent(207,105) :- !.   % I trema
sans_accent(212,111) :- !.   % O accent circonflexe
sans_accent(214,111) :- !.   % O trema
sans_accent(217,117) :- !.   % U accent grave
sans_accent(219,117) :- !.   % U accent circonflexe
sans_accent(220,117) :- !.   % U trema
sans_accent(X,X).


/*****************************************************************************/
% extract_word(+String,-Rest,-Word) (final version)
%  Extracts the first Word from String; Rest is rest of String.
%  A word is a series of contiguous letters, or a series
%  of contiguous digits, or a single special character.
%  Assumes String does not begin with whitespace.

extract_word([C|Chars],Rest,[C|RestOfWord]) :-
	my_char_type(C,Type),
	extract_word_aux(Type,Chars,Rest,RestOfWord).

extract_word_aux(special,Rest,Rest,[]) :- !.
   % if Char is special, don't read more chars.

extract_word_aux(Type,[C|Chars],Rest,[C|RestOfWord]) :-
	my_char_type(C,Type), !,
	extract_word_aux(Type,Chars,Rest,RestOfWord).

extract_word_aux(_,Rest,Rest,[]).   % if previous clause did not succeed.


/*****************************************************************************/
% remove_initial_blanks(+X,?Y)
%   Removes whitespace characters from the
%   beginning of string X, giving string Y.

remove_initial_blanks([C|Chars],Result) :-
	my_char_type(C,whitespace), !,
	remove_initial_blanks(Chars,Result).

remove_initial_blanks(X,X).   % if previous clause did not succeed.


/*****************************************************************************/
% digit_value(?D,?V)
%  Where D is the ASCII code of a digit,
%  V is the corresponding number.

digit_value(48,0).
digit_value(49,1).
digit_value(50,2).
digit_value(51,3).
digit_value(52,4).
digit_value(53,5).
digit_value(54,6).
digit_value(55,7).
digit_value(56,8).
digit_value(57,9).


/*****************************************************************************/
% string_to_number(+S,-N)
%  Converts string S to the number that it
%  represents, e.g., "234" to 234.
%  Fails if S does not represent a nonnegative integer.

string_to_number(S,N) :-
	string_to_number_aux(S,0,N).

string_to_number_aux([D|Digits],ValueSoFar,Result) :-
	digit_value(D,V),
	NewValueSoFar is 10*ValueSoFar + V,
	string_to_number_aux(Digits,NewValueSoFar,Result).

string_to_number_aux([],Result,Result).


/*****************************************************************************/
% string_to_atomic(+String,-Atomic)
%  Converts String into the atom or number of
%  which it is the written representation.

string_to_atomic([C|Chars],Number) :-
	string_to_number([C|Chars],Number), !.

string_to_atomic(String,Atom) :- name(Atom,String).
  % assuming previous clause failed.


/*****************************************************************************/
% extract_atomics(+String,-ListOfAtomics) (second version)
%  Breaks String up into ListOfAtomics
%  e.g., " abc def  123 " into [abc,def,123].

extract_atomics(String,ListOfAtomics) :-
	remove_initial_blanks(String,NewString),
	extract_atomics_aux(NewString,ListOfAtomics).

extract_atomics_aux([C|Chars],[A|Atomics]) :-
	extract_word([C|Chars],Rest,Word),
	string_to_atomic(Word,A),       % <- this is the only change
	extract_atomics(Rest,Atomics).

extract_atomics_aux([],[]).


/*****************************************************************************/
% clean_string(+String,-Cleanstring)
%  replaces all punctuation characters of String by a space
%
% CORRECTION 5 : la ponctuation est remplacee par un espace au lieu
% d'etre supprimee

clean_string([],[]).
clean_string([C|Chars],[32|L]) :-
	my_char_type(C,punctuation), !,
	clean_string(Chars,L).
clean_string([C|Chars],[C|L]) :-
	clean_string(Chars,L).


/*****************************************************************************/
% read_atomics(-ListOfAtomics)
%  Reads a line of input, removes all punctuation characters, and converts
%  it into a list of atomic terms, e.g., [this,is,an,example].

read_atomics(ListOfAtomics) :-
	read_lc_string(String),
	clean_string(String,Cleanstring),
	extract_atomics(Cleanstring,ListOfAtomics).



/* --------------------------------------------------------------------- */
/*                                                                       */
/*        ECRIRE_REPONSE : ecrit une suite de lignes de texte            */
/*                                                                       */
/* --------------------------------------------------------------------- */

ecrire_reponse(L) :-
   nl, write('GGS :'),
   ecrire_li_reponse(L,1,1).

% ecrire_li_reponse(Ll,M,E)
% input : Ll, liste de listes de mots (tout en minuscules)
%         M, indique si le premier caractere du premier mot de
%            la premiere ligne doit etre mis en majuscule (1 si oui, 0 si non)
%         E, indique le nombre d'espaces avant ce premier mot

ecrire_li_reponse([],_,_) :-
    nl.

ecrire_li_reponse([Li|Lls],Mi,Ei) :-
   ecrire_ligne(Li,Mi,Ei,Mf),
   ecrire_li_reponse(Lls,Mf,2).

% ecrire_ligne(Li,Mi,Ei,Mf)
% input : Li, liste de mots a ecrire
%         Mi, Ei booleens tels que decrits ci-dessus
% output : Mf, booleen tel que decrit ci-dessus a appliquer
%          a la ligne suivante, si elle existe

ecrire_ligne([],M,_,M) :-
   nl.

ecrire_ligne([M|L],Mi,Ei,Mf) :-
   ecrire_mot(M,Mi,Maux,Ei,Eaux),
   ecrire_ligne(L,Maux,Eaux,Mf).

% ecrire_mot(M,B1,B2,E1,E2)
% input : M, le mot a ecrire
%         B1, indique s'il faut une majuscule (1 si oui, 0 si non)
%         E1, indique s'il faut un espace avant le mot (1 si oui, 0 si non)
% output : B2, indique si le mot suivant prend une majuscule
%          E2, indique si le mot suivant doit etre precede d'un espace

% CORRECTION 6 : un seul espace apres le point
ecrire_mot('.',_,1,_,1) :-
   write('.'), !.
ecrire_mot('\'',X,X,_,0) :-
   write('\''), !.
% CORRECTION 7 : pas d'espace avant la virgule
ecrire_mot(',',X,X,_,1) :-
   write(','), !.
% CORRECTION 8 : la majuscule n'est appliquee qu'aux lettres de a a z
ecrire_mot(M,1,0,E,1) :-
   name(M,[C|L]),
   C >= 97, C =< 122, !,
   D is C - 32,
   name(N,[D|L]),
   espace(E), write(N).
ecrire_mot(M,_,0,E,1) :-
   espace(E), write(M).

espace(0).
espace(N) :- N>0, Nn is N-1, write(' '), espace(Nn).


/* --------------------------------------------------------------------- */
/*                                                                       */
/*                            TEST DE FIN                                */
/*                                                                       */
/* --------------------------------------------------------------------- */

% CORRECTION 9 : le dialogue s'arrete si la question est exactement "fin"
fin(L) :- L == [fin].


/* --------------------------------------------------------------------- */
/*                                                                       */
/*                         BOUCLE PRINCIPALE                             */
/*                                                                       */
/* --------------------------------------------------------------------- */

grandgousier :-

   % nouveau dialogue : la memoire est videe
   retractall(memoire_vins(_,_)),

   nl, nl, nl,
   write('Bonjour, je suis Grandgousier, GGS pour les intimes,'), nl,
   write('conseiller en vin. En quoi puis-je vous etre utile ?'),
   nl, nl,

   repeat,
      write('Vous : '),
      lire_question(L_Mots),
      produire_reponse(L_Mots,L_ligne_reponse),
      ecrire_reponse(L_ligne_reponse),
   fin(L_Mots), !.


/* --------------------------------------------------------------------- */
/*                                                                       */
/*             ACTIVATION DU PROGRAMME APRES COMPILATION                 */
/*                                                                       */
/* --------------------------------------------------------------------- */

:- grandgousier.
