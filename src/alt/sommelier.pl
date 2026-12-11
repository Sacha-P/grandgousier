:- module(sommelier, [
    nom/2,
    prix/2,
    region/2,
    appellation/2,
    categorie/2,
    resume/2,
    conditionnement/2,
    bouche/2,
    nez/2,
    description/2,
    info_appellation/2,
    accord_met/2,
    prix_vin_min_max/4,
    lvins_prix_min_max/3,
    rep_lvins_min_max/2,
    rep_litems_vin_min_max/2,
    lvins_region/3,
    lvins_appellation/2,
    rep_lvins_region/3,
    rep_lvins_appellation/2
]).

/* --------------------------------------------------------------------- */
/*                                                                       */
/*                      BASE DE CONNAISSANCES VINS                       */
/*                                                                       */
/* --------------------------------------------------------------------- */

nom(coteaux_bourguignons_2014, 'Coteaux Bourguignons 2014').
nom(bourgogne_pinot_noir_2014, 'Bourgogne Pinot Noir 2014 - Cuvee les Marnes').
nom(hautes_cotes_de_nuits_2014, 'Hautes Cotes de Nuits 2014').
nom(nuits_saint_georges_2013, 'Nuits-Saint-Georges 1er cru 2013 "Les chatboeufs"').
nom(chambolle_musigny_2012, 'Chambolle-Musigny 1er cru 2012 - Les Noirots').
nom(la_fleur_de_pomys_2012, 'La Fleur de Pomys 2012 - Saint-Estephe').
nom(hermitage_rouge_2007, 'Hermitage rouge 2007').
nom(ch_menota_2014, 'Ch. Menota Cuvee Montgarede 2014').

prix(coteaux_bourguignons_2014, 7.99).
prix(bourgogne_pinot_noir_2014, 11.92).
prix(hautes_cotes_de_nuits_2014, 15.16).
prix(nuits_saint_georges_2013, 42.35).
prix(chambolle_musigny_2012, 63.85).
prix(la_fleur_de_pomys_2012, 21.36).
prix(hermitage_rouge_2007, 33.98).
prix(ch_menota_2014, 9.46).

region(coteaux_bourguignons_2014, bourgogne).
region(bourgogne_pinot_noir_2014, bourgogne).
region(hautes_cotes_de_nuits_2014, bourgogne).
region(nuits_saint_georges_2013, bourgogne).
region(chambolle_musigny_2012, bourgogne).
region(la_fleur_de_pomys_2012, bordeaux).
region(hermitage_rouge_2007, rhone).
region(ch_menota_2014, bordeaux).

appellation(coteaux_bourguignons_2014, coteaux_bourguignons).
appellation(bourgogne_pinot_noir_2014, bourgogne).
appellation(hautes_cotes_de_nuits_2014, hautes_cotes_de_nuits).
appellation(nuits_saint_georges_2013, nuits_saint_georges).
appellation(chambolle_musigny_2012, chambolle_musigny).
appellation(la_fleur_de_pomys_2012, saint_estephe).
appellation(hermitage_rouge_2007, hermitage).
appellation(ch_menota_2014, graves).

categorie(coteaux_bourguignons_2014, premier_conseil).
categorie(bourgogne_pinot_noir_2014, premier_conseil).
categorie(hautes_cotes_de_nuits_2014, premier_conseil).
categorie(nuits_saint_georges_2013, autre).
categorie(chambolle_musigny_2012, autre).
categorie(la_fleur_de_pomys_2012, premier_conseil).
categorie(hermitage_rouge_2007, premier_conseil).
categorie(ch_menota_2014, premier_conseil).

resume(coteaux_bourguignons_2014, 'un vin tres plaisant').
resume(bourgogne_pinot_noir_2014, 'un vin tres polyvalent').
resume(hautes_cotes_de_nuits_2014, 'un vin fin et de grande personnalite').
resume(nuits_saint_georges_2013, 'un vin superbe').
resume(chambolle_musigny_2012, 'un grand vin opulent, puissant et race').
resume(la_fleur_de_pomys_2012, 'un vin dense et race').
resume(hermitage_rouge_2007, 'un grand vin').
resume(ch_menota_2014, 'un vin de Graves equilibre').

conditionnement(coteaux_bourguignons_2014, 'la bouteille').
conditionnement(bourgogne_pinot_noir_2014, 'la bouteille').
conditionnement(hautes_cotes_de_nuits_2014, 'le demi-litre').
conditionnement(nuits_saint_georges_2013, 'la bouteille').
conditionnement(chambolle_musigny_2012, 'la bouteille').
conditionnement(la_fleur_de_pomys_2012, 'la bouteille').
conditionnement(hermitage_rouge_2007, 'la bouteille').
conditionnement(ch_menota_2014, 'la bouteille').

/* --------------------------------------------------------------------- */
/*                        IMPRESSIONS EN BOUCHE                          */
/* --------------------------------------------------------------------- */

bouche(nuits_saint_georges_2013,
  [ [ 'en bouche, la texture est d\'une belle epaisseur, reunissant' ],
    [ 'toutes les qualites attendues : puissance, richesse, rondeur,' ],
    [ 'generosite et longueur', '.' ]
  ]).

bouche(la_fleur_de_pomys_2012,
  [ [ 'en bouche, les saveurs sont riches et concentrees, avec beaucoup' ],
    [ 'de densite. La finale laisse le souvenir du Saint-Estephe a la' ],
    [ 'fois complet, dense et race', '.' ]
  ]).

/* --------------------------------------------------------------------- */
/*                          IMPRESSIONS AU NEZ                           */
/* --------------------------------------------------------------------- */

nez(chambolle_musigny_2012,
  [ [ 'nez complexe, intense de fruits rouges, d\'epices (notes de' ],
    [ 'poivre) meles a des nuances empyreumatiques et de sous-bois', '.' ]
  ]).

nez(la_fleur_de_pomys_2012,
  [ [ 'le nez empyreumatique annonce un vin complexe et concentre.' ],
    [ 'Les aromes de myrtille et cassis se melent a des notes florales' ],
    [ 'et a un boise bien integre', '.' ]
  ]).

/* --------------------------------------------------------------------- */
/*                             DESCRIPTIONS                              */
/* --------------------------------------------------------------------- */

description(la_fleur_de_pomys_2012,
  [ [ 'bordeaux. Propriete du Nord du Haut-Medoc, reposant sur un' ],
    [ 'terroir argilo-graveleux a l\'origine de vins plus charpentes. La robe' ],
    [ 'est profonde. Le nez empyreumatique annonce un vin complexe et' ],
    [ 'concentre. Les aromes de myrtille et cassis se melent a des notes' ],
    [ 'florales et a un boise bien integre. En bouche, les saveurs sont' ],
    [ 'riches et concentrees, avec beaucoup de densite. La finale laisse le' ],
    [ 'souvenir du Saint-Estephe a la fois complet, dense et race', '.' ]
  ]).

description(nuits_saint_georges_2013,
  [ [ 'bourgogne. Nuits-Saint-Georges 1er cru 2013 "Les chatboeufs",' ],
    [ 'un vin superbe, puissant, riche, rond et genereux', '.' ]
  ]).

description(chambolle_musigny_2012,
  [ [ 'bourgogne. Chambolle-Musigny 1er cru 2012 - Les Noirots,' ],
    [ 'un grand vin opulent, puissant et race', '.' ]
  ]).

/* --------------------------------------------------------------------- */
/*                             APPELLATIONS                              */
/* --------------------------------------------------------------------- */

info_appellation(haut_medoc,
  [ [ 'l\'appellation Haut-Medoc recouvre les vins produits sur la moitie sud' ],
    [ 'du vignoble du Medoc, une des subdivisions du vignoble de Bordeaux. Il s\'agit' ],
    [ 'd\'une appellation regionale, avec six appellations communales enclavees dans' ],
    [ 'son aire d\'appellation : Saint-Estephe, Pauillac, Saint-Julien, Moulis-en-Medoc,' ],
    [ 'Listrac-Medoc et Margaux', '.' ]
  ]).

info_appellation(graves,
  [ [ 'l\'appellation Graves est une appellation regionale du vignoble de Bordeaux,' ],
    [ 'reputee pour ses sols graveleux produisant des vins rouges et blancs equilibres', '.' ]
  ]).

/* --------------------------------------------------------------------- */
/*                           ACCORDS METS-VINS                           */
/* --------------------------------------------------------------------- */

accord_met(canard,
  [ [ 'idealement, un vin rouge puissant, epice et fume, reposant sur une' ],
    [ 'fin de bouche autoritaire tannique. Par exemple,' ],
    [ '- ', 'Haut Medoc, Graves, St Emilion, Pomerol (Bordeaux)' ],
    [ '- ', 'Marsannay, Fixin, Nuits St Georges, Gevrey Chambertin (Bourgogne)' ],
    [ '- ', 'Cote Rotie, St Joseph, Hermitage (Rhone Nord)' ]
  ]).

/* --------------------------------------------------------------------- */
/*                  RECHERCHE ET FORMATAGE DES VINS                      */
/* --------------------------------------------------------------------- */

rep_lvins_min_max([], [[ non, '.' ]]).
rep_lvins_min_max([H|T], [ [ oui, '.', je, dispose, de ] | L]) :-
   rep_litems_vin_min_max([H|T],L).

rep_litems_vin_min_max([],[]) :- !.
rep_litems_vin_min_max([(V,P)|L], [Irep|Ll]) :-
   nom(V,Appellation),
   Irep = [ '- ', Appellation, '(', P, ' EUR )' ],
   rep_litems_vin_min_max(L,Ll).

prix_vin_min_max(Vin,P,Min,Max) :-
   prix(Vin,P),
   Min =< P, P =< Max.

lvins_prix_min_max(Min,Max,Lvins) :-
   findall( (Vin,P) , prix_vin_min_max(Vin,P,Min,Max), Lvins ).

lvins_region(Region, Cat, Lvins) :-
   findall( Vin, (region(Vin, Region), categorie(Vin, Cat)), Lvins ).

lvins_appellation(App, Lvins) :-
   findall( Vin, appellation(Vin, App), Lvins ).

rep_lvins_region([], _, [[ 'je ne dispose pas de vins pour cette region', '.' ]]).
rep_lvins_region([H|T], premier_conseil, [ [ 'en premier conseil, je vous propose les vins suivants' ] | L ]) :-
   rep_litems_vin_detail([H|T], L).
rep_lvins_region([H|T], autre, [ [ oui, '.', je, dispose, aussi, de ] | L ]) :-
   rep_litems_vin_detail([H|T], L).

rep_litems_vin_detail([], []) :- !.
rep_litems_vin_detail([V|L], [Irep|Ll]) :-
   nom(V, Nom),
   resume(V, Res),
   prix(V, P),
   conditionnement(V, Cond),
   atomic_list_concat([Nom, ', ', Res, ' (', P, ' EUR ', Cond, ')'], Texte),
   Irep = [ '- ', Texte ],
   rep_litems_vin_detail(L, Ll).

rep_lvins_appellation([], [[ non, ',', je, ne, dispose, pas, de, cette, appellation, '.' ]]).
rep_lvins_appellation([V], [ [ 'oui, je vous conseille le', Texte, '.' ] ]) :- !,
   nom(V, Nom),
   prix(V, P),
   conditionnement(V, Cond),
   atomic_list_concat([Nom, ' (', P, ' EUR ', Cond, ')'], Texte).
rep_lvins_appellation([H|T], [ [ 'oui, je vous conseille' ] | L ]) :-
   rep_litems_vin_detail([H|T], L).
