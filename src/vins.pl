/* --------------------------------------------------------------------- */
/*                                                                       */
/*                 VINS.PL : LA BASE DE CONNAISSANCES                    */
/*                                                                       */
/*   Ce fichier contient ce que Grandgousier sait : les regions, les     */
/*   appellations, les vins et les accords avec les plats. Il ne         */
/*   contient aucun raisonnement. Il est charge par grandgousier.pl.     */
/*                                                                       */
/*   Les textes viennent du catalogue des Ets. Grafe Lecocq. Ils sont    */
/*   ecrits sans accents, comme dans l'enonce.                           */
/*                                                                       */
/* --------------------------------------------------------------------- */

% Les faits sont regroupes par vin et non par predicat.

:- discontiguous nom/2, region/2, appellation/2, couleur/2, prix/2,
                 resume/2, alias/2, description/2, nez/2, bouche/2.
:- discontiguous nom_region/2, alias_region/2.
:- discontiguous nom_appellation/2, alias_appellation/2,
                 region_appellation/2, description_appellation/2.
:- discontiguous nom_plat/2, alias_plat/2, accord/2.


/* --------------------------------------------------------------------- */
/*                                                                       */
/*                            LES REGIONS                                */
/*                                                                       */
/*   nom_region(Region, Nom)     : le nom affiche                        */
/*   alias_region(Region, Mots)  : les mots qui designent la region      */
/*                                 dans une question                     */
/*                                                                       */
/* --------------------------------------------------------------------- */

nom_region(bourgogne, 'Bourgogne').
alias_region(bourgogne, [bourgogne]).

nom_region(bordeaux, 'Bordeaux').
alias_region(bordeaux, [bordeaux]).

nom_region(rhone, 'Vallee du Rhone').
alias_region(rhone, [vallee, du, rhone]).
alias_region(rhone, [cotes, du, rhone]).
alias_region(rhone, [rhone]).


/* --------------------------------------------------------------------- */
/*                                                                       */
/*                          LES APPELLATIONS                             */
/*                                                                       */
/*   nom_appellation(App, Nom)           : le nom affiche                */
/*   alias_appellation(App, Mots)        : les mots qui la designent     */
/*   region_appellation(App, Region)     : la region ou elle se trouve   */
/*   description_appellation(App, Lignes): un texte de presentation      */
/*                                         (facultatif)                  */
/*                                                                       */
/* --------------------------------------------------------------------- */

nom_appellation(haut_medoc, 'Haut-Medoc').
alias_appellation(haut_medoc, [haut, medoc]).
region_appellation(haut_medoc, bordeaux).
description_appellation(haut_medoc,
  [ [ 'L\'appellation Haut-Medoc recouvre les vins produits sur la' ],
    [ 'moitie sud du vignoble du Medoc, une des subdivisions du' ],
    [ 'vignoble de Bordeaux. Il s\'agit d\'une appellation regionale,' ],
    [ 'avec six appellations communales enclavees dans son aire' ],
    [ 'd\'appellation : Saint-Estephe, Pauillac, Saint-Julien,' ],
    [ 'Moulis-en-Medoc, Listrac-Medoc et Margaux.' ] ]).

nom_appellation(graves, 'Graves').
alias_appellation(graves, [graves]).
region_appellation(graves, bordeaux).
description_appellation(graves,
  [ [ 'L\'appellation Graves s\'etend au sud de Bordeaux, sur la rive' ],
    [ 'gauche de la Garonne. Elle doit son nom a ses sols de graviers' ],
    [ 'et produit des vins rouges et des vins blancs.' ] ]).

nom_appellation(saint_estephe, 'Saint-Estephe').
alias_appellation(saint_estephe, [saint, estephe]).
region_appellation(saint_estephe, bordeaux).
description_appellation(saint_estephe,
  [ [ 'Saint-Estephe est l\'appellation communale la plus au nord du' ],
    [ 'Haut-Medoc, sur la rive gauche de la Gironde. Elle donne des' ],
    [ 'vins rouges charpentes, de longue garde.' ] ]).

nom_appellation(saint_emilion, 'Saint-Emilion').
alias_appellation(saint_emilion, [saint, emilion]).
region_appellation(saint_emilion, bordeaux).
description_appellation(saint_emilion,
  [ [ 'Saint-Emilion est une appellation de la rive droite de la' ],
    [ 'Dordogne, pres de Libourne. Le merlot y domine et donne des vins' ],
    [ 'rouges ronds et genereux.' ] ]).

nom_appellation(hermitage, 'Hermitage').
alias_appellation(hermitage, [hermitage]).
region_appellation(hermitage, rhone).
description_appellation(hermitage,
  [ [ 'L\'Hermitage est une appellation du nord de la vallee du Rhone,' ],
    [ 'sur la colline qui domine Tain-l\'Hermitage. Les vins rouges y' ],
    [ 'sont issus de la syrah.' ] ]).

nom_appellation(saint_joseph, 'Saint-Joseph').
alias_appellation(saint_joseph, [saint, joseph]).
region_appellation(saint_joseph, rhone).
description_appellation(saint_joseph,
  [ [ 'Saint-Joseph est une appellation du nord de la vallee du Rhone,' ],
    [ 'sur la rive droite du fleuve. Les vins rouges y sont issus de la' ],
    [ 'syrah.' ] ]).

nom_appellation(beaumes_de_venise, 'Beaumes-de-Venise').
alias_appellation(beaumes_de_venise, [beaumes, de, venise]).
region_appellation(beaumes_de_venise, rhone).
description_appellation(beaumes_de_venise,
  [ [ 'Beaumes-de-Venise est une appellation du sud de la vallee du' ],
    [ 'Rhone, dans le Vaucluse, au pied des Dentelles de Montmirail.' ] ]).

nom_appellation(nuits_saint_georges, 'Nuits-Saint-Georges').
alias_appellation(nuits_saint_georges, [nuits, saint, georges]).
region_appellation(nuits_saint_georges, bourgogne).
description_appellation(nuits_saint_georges,
  [ [ 'Nuits-Saint-Georges est une appellation communale de la Cote de' ],
    [ 'Nuits, en Bourgogne. Elle produit surtout des vins rouges de' ],
    [ 'pinot noir.' ] ]).

nom_appellation(chambolle_musigny, 'Chambolle-Musigny').
alias_appellation(chambolle_musigny, [chambolle, musigny]).
region_appellation(chambolle_musigny, bourgogne).
description_appellation(chambolle_musigny,
  [ [ 'Chambolle-Musigny est une appellation communale de la Cote de' ],
    [ 'Nuits, en Bourgogne, reputee pour ses vins rouges de pinot noir,' ],
    [ 'fins et elegants.' ] ]).

nom_appellation(hautes_cotes_de_nuits, 'Hautes Cotes de Nuits').
alias_appellation(hautes_cotes_de_nuits, [hautes, cotes, de, nuits]).
region_appellation(hautes_cotes_de_nuits, bourgogne).
description_appellation(hautes_cotes_de_nuits,
  [ [ 'Les Hautes Cotes de Nuits sont une appellation regionale de' ],
    [ 'Bourgogne, situee sur les hauteurs qui dominent la Cote de' ],
    [ 'Nuits.' ] ]).

nom_appellation(coteaux_bourguignons, 'Coteaux Bourguignons').
alias_appellation(coteaux_bourguignons, [coteaux, bourguignons]).
region_appellation(coteaux_bourguignons, bourgogne).
description_appellation(coteaux_bourguignons,
  [ [ 'Coteaux Bourguignons est une appellation regionale qui couvre' ],
    [ 'l\'ensemble du vignoble de Bourgogne.' ] ]).

nom_appellation(bourgogne_pinot_noir, 'Bourgogne Pinot Noir').
alias_appellation(bourgogne_pinot_noir, [bourgogne, pinot, noir]).
region_appellation(bourgogne_pinot_noir, bourgogne).


/* --------------------------------------------------------------------- */
/*                                                                       */
/*                              LES VINS                                 */
/*                                                                       */
/*   nom(Id, Nom)            : le nom affiche                            */
/*   region(Id, Region)      : la region du vin                          */
/*   appellation(Id, App)    : son appellation                           */
/*   couleur(Id, Couleur)    : rouge ou blanc                            */
/*   prix(Id, Prix)          : le prix TVAC de la bouteille, en euros    */
/*   resume(Id, Texte)       : une appreciation en quelques mots         */
/*   alias(Id, Mots)         : les mots qui designent le vin dans une    */
/*                             question (plusieurs alias possibles)      */
/*   description(Id, Lignes) : le texte complet du catalogue             */
/*   nez(Id, Lignes)         : ce que le catalogue dit du nez            */
/*                             (facultatif)                              */
/*   bouche(Id, Lignes)      : ce que le catalogue dit de la bouche      */
/*                             (facultatif)                              */
/*                                                                       */
/*   Pour ajouter un vin : copier le bloc d'un vin et l'adapter.         */
/*   Les alias s'ecrivent en minuscules, sans accent et sans tiret.      */
/*                                                                       */
/* --------------------------------------------------------------------- */

% ----------------------------- BOURGOGNE -----------------------------

nom(coteaux_bourguignons_2014, 'Coteaux Bourguignons 2014').
region(coteaux_bourguignons_2014, bourgogne).
appellation(coteaux_bourguignons_2014, coteaux_bourguignons).
couleur(coteaux_bourguignons_2014, rouge).
prix(coteaux_bourguignons_2014, 7.99).
resume(coteaux_bourguignons_2014, 'un vin tres plaisant').
alias(coteaux_bourguignons_2014, [coteaux, bourguignons]).
description(coteaux_bourguignons_2014,
  [ [ 'Des la mise au nez on est sous le charme, avec des aromes de' ],
    [ 'cerise associes a des nuances florales (violette) et minerales.' ],
    [ 'Cette intensite de fruit se prolonge en bouche avec des saveurs' ],
    [ 'juteuses. L\'ensemble est tres plaisant, dans un style gouleyant,' ],
    [ 'rond et leger.' ] ]).
nez(coteaux_bourguignons_2014,
  [ [ 'Des la mise au nez on est sous le charme, avec des aromes de' ],
    [ 'cerise associes a des nuances florales (violette) et minerales.' ] ]).
bouche(coteaux_bourguignons_2014,
  [ [ 'Cette intensite de fruit se prolonge en bouche avec des saveurs' ],
    [ 'juteuses.' ] ]).

nom(bourgogne_pinot_noir_2014, 'Bourgogne Pinot Noir 2014 - Cuvee les Marnes').
region(bourgogne_pinot_noir_2014, bourgogne).
appellation(bourgogne_pinot_noir_2014, bourgogne_pinot_noir).
couleur(bourgogne_pinot_noir_2014, rouge).
prix(bourgogne_pinot_noir_2014, 11.92).
resume(bourgogne_pinot_noir_2014, 'un vin tres polyvalent').
alias(bourgogne_pinot_noir_2014, [bourgogne, pinot, noir]).
alias(bourgogne_pinot_noir_2014, [pinot, noir]).
alias(bourgogne_pinot_noir_2014, [cuvee, les, marnes]).
alias(bourgogne_pinot_noir_2014, [les, marnes]).
description(bourgogne_pinot_noir_2014,
  [ [ 'Cuvee issue de vignes de la Cote de Nuits. Parfumee avec des' ],
    [ 'aromes de griottes et de fruits des bois associes a de jolies' ],
    [ 'notes epicees. Un Bourgogne a la fois fin et concentre, avec des' ],
    [ 'saveurs d\'une grande unite. L\'ensemble est genereux, frais,' ],
    [ 'tendre et gourmand. Beaucoup de plenitude ! Tres polyvalent.' ] ]).
nez(bourgogne_pinot_noir_2014,
  [ [ 'Parfumee avec des aromes de griottes et de fruits des bois' ],
    [ 'associes a de jolies notes epicees.' ] ]).
bouche(bourgogne_pinot_noir_2014,
  [ [ 'Un Bourgogne a la fois fin et concentre, avec des saveurs d\'une' ],
    [ 'grande unite.' ] ]).

nom(hautes_cotes_de_nuits_2014, 'Hautes Cotes de Nuits 2014').
region(hautes_cotes_de_nuits_2014, bourgogne).
appellation(hautes_cotes_de_nuits_2014, hautes_cotes_de_nuits).
couleur(hautes_cotes_de_nuits_2014, rouge).
prix(hautes_cotes_de_nuits_2014, 15.16).
resume(hautes_cotes_de_nuits_2014, 'un vin fin et de grande personnalite').
alias(hautes_cotes_de_nuits_2014, [hautes, cotes, de, nuits]).
alias(hautes_cotes_de_nuits_2014, [hautes, cotes]).
description(hautes_cotes_de_nuits_2014,
  [ [ 'Le vignoble des Hautes Cotes se situe sur le plateau entre 300 m' ],
    [ 'et 400 m d\'altitude sur les hauteurs de la Cote de Nuits. Belle' ],
    [ 'robe brillante. Le nez est bien expressif, type fruits rouges' ],
    [ '(groseilles, griottes) et nuances florales. La bouche devoile un' ],
    [ 'vin au joli grain, d\'une texture souple, bien enrobee. Toute' ],
    [ 'l\'harmonie, le charme du Pinot Noir sur un joli terroir qui lui' ],
    [ 'apporte finesse et personnalite.' ] ]).
nez(hautes_cotes_de_nuits_2014,
  [ [ 'Le nez est bien expressif, type fruits rouges (groseilles,' ],
    [ 'griottes) et nuances florales.' ] ]).
bouche(hautes_cotes_de_nuits_2014,
  [ [ 'La bouche devoile un vin au joli grain, d\'une texture souple,' ],
    [ 'bien enrobee.' ] ]).

nom(nuits_saint_georges_2013, 'Nuits-Saint-Georges 1er Cru 2013 - Les Chaboeufs').
region(nuits_saint_georges_2013, bourgogne).
appellation(nuits_saint_georges_2013, nuits_saint_georges).
couleur(nuits_saint_georges_2013, rouge).
prix(nuits_saint_georges_2013, 42.35).
resume(nuits_saint_georges_2013, 'un vin superbe').
alias(nuits_saint_georges_2013, [nuits, saint, georges]).
alias(nuits_saint_georges_2013, [les, chaboeufs]).
alias(nuits_saint_georges_2013, [chaboeufs]).
description(nuits_saint_georges_2013,
  [ [ 'Sur une parcelle escarpee, pierreuse. Belle intensite aromatique' ],
    [ 'ou se melent, avec elegance, les notes de griotte, de sous-bois' ],
    [ '(feuilles mortes) et de champignon. En bouche, la texture est' ],
    [ 'd\'une belle epaisseur reunissant toutes les qualites attendues :' ],
    [ 'puissance, richesse, rondeur, generosite et longueur. Superbe !' ] ]).
nez(nuits_saint_georges_2013,
  [ [ 'Belle intensite aromatique ou se melent, avec elegance, les' ],
    [ 'notes de griotte, de sous-bois (feuilles mortes) et de' ],
    [ 'champignon.' ] ]).
bouche(nuits_saint_georges_2013,
  [ [ 'En bouche, la texture est d\'une belle epaisseur reunissant' ],
    [ 'toutes les qualites attendues : puissance, richesse, rondeur,' ],
    [ 'generosite et longueur.' ] ]).

nom(chambolle_musigny_2012, 'Chambolle-Musigny 1er Cru 2012 - Les Noirots').
region(chambolle_musigny_2012, bourgogne).
appellation(chambolle_musigny_2012, chambolle_musigny).
couleur(chambolle_musigny_2012, rouge).
prix(chambolle_musigny_2012, 63.85).
resume(chambolle_musigny_2012, 'un grand vin opulent, puissant et race').
alias(chambolle_musigny_2012, [chambolle, musigny]).
alias(chambolle_musigny_2012, [les, noirots]).
alias(chambolle_musigny_2012, [chambolle]).
alias(chambolle_musigny_2012, [noirots]).
description(chambolle_musigny_2012,
  [ [ 'La parcelle "les Noirots" est une toute petite parcelle situee' ],
    [ 'au sud du celebre Grand Cru de Bonnes Mares. Nez complexe,' ],
    [ 'intense de fruits rouges, d\'epices (notes de poivre) meles a des' ],
    [ 'nuances empyreumatiques et de sous-bois. Cette complexite se' ],
    [ 'poursuit en bouche, avec des saveurs denses, concentrees et' ],
    [ 'enrobees. Grand vin opulent, puissant, race et long !' ] ]).
nez(chambolle_musigny_2012,
  [ [ 'Nez complexe, intense de fruits rouges, d\'epices (notes de' ],
    [ 'poivre) meles a des nuances empyreumatiques et de sous-bois.' ] ]).
bouche(chambolle_musigny_2012,
  [ [ 'Cette complexite se poursuit en bouche, avec des saveurs denses,' ],
    [ 'concentrees et enrobees.' ] ]).

% ----------------------------- BORDEAUX -----------------------------

nom(fleur_de_pomys_2012, 'La Fleur de Pomys 2012 - Saint-Estephe').
region(fleur_de_pomys_2012, bordeaux).
appellation(fleur_de_pomys_2012, saint_estephe).
couleur(fleur_de_pomys_2012, rouge).
prix(fleur_de_pomys_2012, 21.36).
resume(fleur_de_pomys_2012, 'un vin dense et race').
alias(fleur_de_pomys_2012, [la, fleur, de, pomys]).
alias(fleur_de_pomys_2012, [fleur, de, pomys]).
alias(fleur_de_pomys_2012, [pomys]).
description(fleur_de_pomys_2012,
  [ [ 'Propriete du Nord du Haut-Medoc reposant sur un terroir' ],
    [ 'argilo-graveleux a l\'origine de vins plus charpentes. La robe' ],
    [ 'est profonde. Le nez empyreumatique annonce un vin complexe et' ],
    [ 'concentre. Les aromes de myrtille et de cassis se melent a des' ],
    [ 'notes florales et a un boise bien integre. En bouche les saveurs' ],
    [ 'sont riches et concentrees, avec beaucoup de densite. La finale' ],
    [ 'laisse le souvenir d\'un Saint-Estephe a la fois complet, dense' ],
    [ 'et race.' ] ]).
nez(fleur_de_pomys_2012,
  [ [ 'Le nez empyreumatique annonce un vin complexe et concentre. Les' ],
    [ 'aromes de myrtille et de cassis se melent a des notes florales' ],
    [ 'et a un boise bien integre.' ] ]).
bouche(fleur_de_pomys_2012,
  [ [ 'En bouche les saveurs sont riches et concentrees, avec beaucoup' ],
    [ 'de densite.' ] ]).

nom(menota_2014, 'Ch. Menota Cuvee Montgarede 2014').
region(menota_2014, bordeaux).
appellation(menota_2014, graves).
couleur(menota_2014, rouge).
prix(menota_2014, 9.46).
resume(menota_2014, 'un delicieux Graves, plein d\'etoffe').
alias(menota_2014, [menota]).
alias(menota_2014, [cuvee, montgarede]).
alias(menota_2014, [montgarede]).
description(menota_2014,
  [ [ 'Propriete situee au sud de Pessac-Leognan en bordure de la' ],
    [ 'Garonne ayant beneficie d\'un bon amoncellement de graves' ],
    [ 'garonnaises. Tres jolie robe grenat profond. Nez de fruits noirs' ],
    [ 'et d\'epices associees a des nuances empyreumatiques. La texture' ],
    [ 'est ronde et veloutee aux tannins soyeux. L\'ensemble est dense,' ],
    [ 'd\'un remarquable equilibre. Finale cacaotee aux saveurs' ],
    [ 'genereuses. Delicieux Graves, plein d\'etoffe !' ] ]).
nez(menota_2014,
  [ [ 'Nez de fruits noirs et d\'epices associees a des nuances' ],
    [ 'empyreumatiques.' ] ]).
bouche(menota_2014,
  [ [ 'La texture est ronde et veloutee aux tannins soyeux. Finale' ],
    [ 'cacaotee aux saveurs genereuses.' ] ]).

nom(polyanthas_2010, 'Ch. Les Polyanthas 2010 - Saint-Emilion').
region(polyanthas_2010, bordeaux).
appellation(polyanthas_2010, saint_emilion).
couleur(polyanthas_2010, rouge).
prix(polyanthas_2010, 15.06).
resume(polyanthas_2010, 'un Saint-Emilion de grande classe').
alias(polyanthas_2010, [les, polyanthas]).
alias(polyanthas_2010, [polyanthas]).
description(polyanthas_2010,
  [ [ 'Le merlot affectionne tout particulierement les sols de sables' ],
    [ 'et de graves de cette petite propriete de 4 Ha ; il y exprime' ],
    [ 'toute sa rondeur, son opulence. Les saveurs truffees, fruitees' ],
    [ 'et epicees de l\'attaque font place a une note chocolatee en' ],
    [ 'finale. Le style est onctueux, rond et soyeux, avec une' ],
    [ 'remarquable profondeur. Un Saint-Emilion de grande classe, qui' ],
    [ 'ne pourra que seduire les amateurs de l\'appellation.' ] ]).
bouche(polyanthas_2010,
  [ [ 'Les saveurs truffees, fruitees et epicees de l\'attaque font' ],
    [ 'place a une note chocolatee en finale. Le style est onctueux,' ],
    [ 'rond et soyeux, avec une remarquable profondeur.' ] ]).

% ----------------------------- VALLEE DU RHONE -----------------------------

nom(hermitage_2007, 'Hermitage rouge 2007').
region(hermitage_2007, rhone).
appellation(hermitage_2007, hermitage).
couleur(hermitage_2007, rouge).
prix(hermitage_2007, 33.98).
resume(hermitage_2007, 'un grand vin').
alias(hermitage_2007, [hermitage, rouge]).
alias(hermitage_2007, [hermitage]).
description(hermitage_2007,
  [ [ 'Nez au bouquet complexe, tres profond, associant les fruits' ],
    [ 'noirs, les agrumes a des notes de vanille, de tabac et de' ],
    [ 'reglisse. Grande harmonie en bouche, tres homogene, avec une' ],
    [ 'belle profondeur. Aucune durete. C\'est un vin de grande allure,' ],
    [ 'race, qui s\'epanouit superbement. Une complexite qui temoigne' ],
    [ 'd\'un grand vin !' ] ]).
nez(hermitage_2007,
  [ [ 'Nez au bouquet complexe, tres profond, associant les fruits' ],
    [ 'noirs, les agrumes a des notes de vanille, de tabac et de' ],
    [ 'reglisse.' ] ]).
bouche(hermitage_2007,
  [ [ 'Grande harmonie en bouche, tres homogene, avec une belle' ],
    [ 'profondeur. Aucune durete.' ] ]).

nom(beaumes_de_venise_2015, 'Beaumes-de-Venise 2015').
region(beaumes_de_venise_2015, rhone).
appellation(beaumes_de_venise_2015, beaumes_de_venise).
couleur(beaumes_de_venise_2015, rouge).
prix(beaumes_de_venise_2015, 12.39).
resume(beaumes_de_venise_2015, 'un grand vin, complexe et long').
alias(beaumes_de_venise_2015, [beaumes, de, venise]).
description(beaumes_de_venise_2015,
  [ [ 'Vignoble situe au sud-est des Dentelles de Montmirail. Nez' ],
    [ 'intensement parfume. Les aromes de fraise, de violette cotoient' ],
    [ 'les nuances de baie de genevrier, de sureau et une delicate' ],
    [ 'touche de fleur d\'oranger. Cette intensite se poursuit en bouche' ],
    [ 'avec des saveurs juteuses, racees et tres elegantes. Finale' ],
    [ 'plantureuse, laissant le souvenir d\'un vin complexe et long.' ],
    [ 'Grand vin !' ] ]).
nez(beaumes_de_venise_2015,
  [ [ 'Nez intensement parfume. Les aromes de fraise, de violette' ],
    [ 'cotoient les nuances de baie de genevrier, de sureau et une' ],
    [ 'delicate touche de fleur d\'oranger.' ] ]).
bouche(beaumes_de_venise_2015,
  [ [ 'Cette intensite se poursuit en bouche avec des saveurs juteuses,' ],
    [ 'racees et tres elegantes.' ] ]).

nom(saint_joseph_2014, 'Saint-Joseph 2014').
region(saint_joseph_2014, rhone).
appellation(saint_joseph_2014, saint_joseph).
couleur(saint_joseph_2014, rouge).
prix(saint_joseph_2014, 16.34).
resume(saint_joseph_2014, 'un vin aromatique, race et genereux').
alias(saint_joseph_2014, [saint, joseph]).
description(saint_joseph_2014,
  [ [ 'Voici un vin "type" syrah du Nord, tres aromatique, avec' ],
    [ 'beaucoup de fruit (pamplemousse), des notes d\'epices (poivre),' ],
    [ 'et une nuance empyreumatique (bois brule). L\'ensemble se montre' ],
    [ 'aromatique, race, genereux, concentre, puissant et long, tout en' ],
    [ 'conservant une belle harmonie. Remarquable equilibre' ],
    [ 'gras-fraicheur-matiere.' ] ]).


/* --------------------------------------------------------------------- */
/*                                                                       */
/*                    LES PLATS ET LES ACCORDS                           */
/*                                                                       */
/*   nom_plat(Plat, Nom)      : le nom affiche                           */
/*   alias_plat(Plat, Mots)   : les mots qui designent le plat           */
/*   accord(Plat, Lignes)     : le conseil de vin pour ce plat           */
/*                                                                       */
/*   Le conseil pour le canard vient de l'enonce du projet.              */
/*                                                                       */
/* --------------------------------------------------------------------- */

nom_plat(canard, 'canard').
alias_plat(canard, [canard]).
accord(canard,
  [ [ 'Idealement, un vin rouge puissant, epice et fume, reposant sur' ],
    [ 'une fin de bouche autoritaire tannique. Par exemple,' ],
    [ '- Haut Medoc, Graves, St Emilion, Pomerol (Bordeaux)' ],
    [ '- Marsannay, Fixin, Nuits St Georges, Gevrey Chambertin (Bourgogne)' ],
    [ '- Cote Rotie, St Joseph, Hermitage (Rhone Nord)' ] ]).
