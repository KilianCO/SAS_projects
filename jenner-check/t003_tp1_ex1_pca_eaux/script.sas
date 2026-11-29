data d;
input hco so4 cl ca mg na s$ p;
datalines;
232 9 15 71 6 5 ond 5
174 16 21 33 21 9 vit 1
172 18 16 34 12 5 evi 5
258 6 21 37 12 4 per 5
1499 817 17 263 20 39 cas 3
1158 300 143 210 54 51 con 1
1491 389 100 199 23 20 fon 5
721 1021 141 368 55 124 vol 5
1228 745 81 277 38 67 bad 1
1476 619 139 403 58 119 ros 3
449 246 136 364 36 92 sai 2
1301 868 15 492 24 85 arv 3
1017 1022 121 185 26 74 hep 4
433 129 84 481 72 77 jur 4
1010 51 123 331 36 34 con 4
420 451 78 216 46 106 lui 4
384 20 5 40 19 15 ond 5
221 9 16 85 22 11 vit 4
241 26 15 44 9 5 evi 2
188 12 24 44 5 18 per 5
673 543 77 152 33 112 cas 5
1056 657 37 413 21 121 con 5
1103 820 107 351 28 128 fon 4
427 395 22 256 71 46 vol 1
996 112 31 150 34 30 bad 3
352 149 58 464 63 43 ros 3
1011 750 126 212 29 129 sai 4
1283 995 84 193 33 31 arv 3
842 985 46 414 17 57 hep 5
1040 305 144 163 53 28 jur 3
1361 756 47 332 43 133 con 3
756 404 66 355 44 56 lui 5
;
run;
/* Means */
proc means data = d;
	var hco so4 cl ca mg na p;
	title "Premières analyses";
run;

/* Test de normalité */
proc univariate data=d normal; 
histogram /normal;
   var hco so4 cl ca mg na;
   title "Statistique descriptive";
run;
/* Si la p-vlue est inférieure à 5% on rejette HO l'hypothèse de normalité */


/* Matrice corrélation */
PROC CORR data= d ;
VAR hco so4 cl ca mg na p;
run;


/* ACP */
proc princomp data=d out=sortie outstat=st plots(ncomp=2 flip)=(pattern(circles=1.0) score);
title "ACP pour les eaux";
var hco so4 cl ca mg na;
run;

/* Remarques */
/* L'ACP se fait seulement sur des variables numériques
1 - Statistique descriptive : moyenne, écart-type, corrélations, hist, test de Normalité. Interprétation
2 - Sélectionner le nb de composantes principales q telles que : variance expliquée >75% et Var(z_q+1)<1
3 - Interpréter le lien entre z_j et X_k en regardant le cercle de corrélation 
	Z_j et X_k sont corrélées si abs(Corr(Zj,Xk))~=1 
4 - Expliquer les observations de z_1...z_q en tenant compte de l'étape 3
5 - Représenter un graphique des composantes principales (càd les Z) fonction de variables qualitatives
	Interprétation des observations extrêmes
	Faire des clusters et les interpréter
*/

/* Analyse des résultats */
proc plot data=sortie;
title "Les eaux minérales en fonctions des deux axes";
plot prin2*prin1 = "*" $s;
run;

proc print data=st;
title "Statistique sur les axes principaux";
run;
