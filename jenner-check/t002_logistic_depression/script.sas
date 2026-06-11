/* Adapted from: Social Capital MS.sas
   Original analysis: Social Capital BWHN Phase II by Pam Phojanakong
   Section: Exploratory crude logistic regressions (lines 396-421)
   Substitution: external bwhnp2 libname replaced with inline mock path dataset
   Note: oddsratio /at() statements require numeric parser support (planned);
         this bundle exercises the model specification and interaction term */

/* Mock path dataset for logistic regression
   Variables from original study:
     eff_dose = effective attendance dose (1=4+ classes attended)
     aces = adverse childhood experiences (1=none, 2=1-3, 3=4+)
     dps0 = baseline depression indicator
     dps12 = 12-month depression outcome (binary)
     employ0 = baseline employment status
     employ12 = 12-month employment status
     cash_cat0 = baseline TANF receipt
     cash_cat12 = 12-month TANF receipt */
data path;
    input subject eff_dose aces dps0 dps12 employ0 employ12 cash_cat0 cash_cat12;
    datalines;
1001 1 1 1 0 0 1 1 0
1002 1 2 1 1 1 1 0 0
1003 0 3 0 1 0 0 1 1
1004 1 1 0 0 1 1 0 0
1005 1 2 1 0 0 1 1 0
1006 0 1 1 1 1 0 0 1
1007 1 3 0 0 0 1 1 0
1008 0 2 1 1 0 0 0 1
1009 1 1 1 0 1 1 1 0
1010 1 2 0 0 0 1 0 0
1011 0 3 1 1 0 0 1 1
1012 1 1 0 0 1 1 0 0
1013 1 2 1 1 0 1 1 0
1014 0 1 0 1 1 0 0 1
1015 1 3 1 0 0 1 1 0
1016 0 2 0 1 1 0 0 0
1017 1 1 1 0 1 1 1 0
1018 1 3 0 0 0 0 0 1
1019 0 2 1 1 0 1 1 1
1020 1 1 0 0 1 1 0 0
;
run;

/* Depression logistic regression with interaction - from Social Capital MS.sas */
proc logistic data=path descending ;
    model dps12=eff_dose aces eff_dose|aces dps0 ;
    oddsratio 'effect of attendance' eff_dose ;
    title 'depression crude analysis' ;
run ;

/* Employment logistic regression - from Social Capital MS.sas */
proc logistic data=path (where=(employ12 ne 8)) descending ;
    model employ12=eff_dose aces eff_dose|aces employ0 ;
    oddsratio 'effect of attendance' eff_dose ;
    title 'employment crude analysis' ;
run ;

/* TANF logistic regression - from Social Capital MS.sas */
proc logistic data=path descending ;
    model cash_cat12=eff_dose aces eff_dose|aces cash_cat0 ;
    oddsratio 'effect of attendance' eff_dose ;
    title 'TANF crude analysis' ;
run ;
