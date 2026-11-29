data ap;
infile datalines delimiter=',';
input city$ so2 temp man pop wind rain raindays;
datalines;
city1,65,56,64,78,10.7,35,113
city2,45,67,654,402,8.7,49,124
city3,55,47,260,154,7.4,26,123
city4,45,60,674,674,11.0,35,124
city5,90,47,157,447,10.7,44,105
city6,65,73,217,494,10.7,30,91
city7,110,57,509,461,10.5,22,100
city8,30,49,63,204,9.5,34,98
city9,75,71,645,535,9.9,31,99
city10,70,62,169,71,6.1,43,93
city11,70,68,177,494,11.9,26,107
city12,10,53,252,349,9.0,44,155
city13,55,53,592,479,11.0,21,125
city14,65,66,632,884,11.4,33,144
city15,30,62,190,586,9.1,47,136
city16,30,64,39,844,10.8,25,98
city17,65,64,158,619,6.4,41,146
city18,70,62,529,853,10.7,48,151
city19,10,52,230,333,6.3,23,144
city20,65,62,63,828,11.4,22,136
city21,55,64,552,670,9.1,42,115
city22,65,61,581,876,8.9,50,111
city23,110,61,300,622,11.4,26,137
city24,30,58,159,451,8.7,22,110
city25,60,47,252,735,7.8,23,99
city26,110,65,409,196,7.5,24,139
city27,45,68,131,457,11.3,25,108
city28,30,67,476,577,8.4,33,105
city29,55,55,129,789,8.2,30,150
city30,65,59,53,443,8.0,39,117
;
run;

/* Rajout de variable catégorique */
data ap;
set ap;
if so2<50 then pol=0;
if 50<so2<70 then pol=1;
if so2>70 then pol=2;
run;
proc print data=ap;
run;

/* AFD */
proc discrim data=ap anova list crosslist crossvalidate;
	class pol;
	var temp man pop wind rain raindays;
	run;

/* On ne garde que man et pop qui sont les deux seules variables explicatives significatives */


proc discrim data=ap crossvalidate;
	class pol;
	var man pop;
	priors equal; /* pk=1/nbclasses */
	run;

proc discrim data=ap crossvalidate;
	class pol;
	var man pop;
	priors prop; /* pk=nk/n */
	run;
