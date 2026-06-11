/* Adapted from: Social Capital MS.sas
   Original analysis: Social Capital BWHN Phase II by Pam Phojanakong
   Substitution: bwhnp2.* external libname replaced with inline mock data
   Preserves: variable names, cohort logic, survey format, PROC FREQ structure */

/* Mock baseline survey data (timepoint 1) */
data baseline (drop=socsup);
    input subject cohort survey secu_1 secu_2a secu_3 secu_8 secl_20 secl_21 secl_22 secl_23
          secj_2 secj_4 secu_6 phealth chealth fdsecure;
    survey = 1;
    datalines;
1001 1 1 1 0 1 2 0 500 1 300 25 30 40000 1 1 1
1002 2 1 2 1 2 5 0 200 0 0 25 . 35000 2 1 2
1003 3 1 1 1 1 2 1 1500 1 800 40 20 55000 1 2 1
1004 4 1 2 . 2 5 0 0 0 0 . . 20000 2 2 2
1005 5 1 1 0 1 2 1 3000 1 2000 35 45 70000 1 1 1
1006 6 1 3 . 2 2 0 100 0 50 22 . 30000 2 1 1
1007 7 1 1 1 1 2 1 800 1 400 30 28 45000 1 2 2
1008 8 1 2 . 2 5 0 0 0 0 . . 18000 3 2 2
1009 9 1 1 0 1 2 0 200 0 100 15 . 25000 2 1 1
1010 10 1 1 1 1 2 1 1200 1 600 38 42 60000 1 1 1
1011 11 1 2 . 2 2 0 150 0 80 20 . 28000 2 2 2
1012 1 1 1 0 1 2 1 700 1 350 27 . 42000 1 1 1
;
run;

/* Mock 3-month data */
data M3 (drop=socsup);
    input subject cohort survey secu_1 secu_2a secu_3 secu_8 secl_20 secl_21 secl_22 secl_23
          secj_2 secj_4 secu_6 phealth chealth fdsecure;
    survey = 2;
    datalines;
1001 1 2 1 0 1 2 0 550 1 320 28 32 40000 1 1 1
1002 2 2 2 1 1 5 0 250 0 0 26 . 36000 2 1 1
1003 3 2 1 1 1 2 1 1600 1 850 42 22 56000 1 2 1
1005 5 2 1 0 1 2 1 3100 1 2100 37 46 71000 1 1 1
1007 7 2 1 1 1 2 1 900 1 500 32 29 46000 1 2 1
1009 9 2 1 0 1 2 0 250 0 120 18 . 26000 2 1 1
1010 10 2 1 1 1 2 1 1300 1 700 40 43 61000 1 1 1
;
run;

/* Mock 12-month data */
data M12 (drop=socsup);
    input subject cohort survey secu_1 secu_2a secu_3 secu_8 secl_20 secl_21 secl_22 secl_23
          secj_2 secj_4 secu_6 phealth chealth fdsecure;
    survey = 5;
    datalines;
1001 1 5 1 0 1 2 0 600 1 350 30 33 41000 1 1 1
1003 3 5 1 1 1 2 1 1700 1 900 43 23 57000 1 2 1
1005 5 5 1 0 1 2 1 3200 1 2200 38 47 72000 1 1 1
1007 7 5 1 1 1 2 1 950 1 520 33 30 47000 1 1 1
1010 10 5 1 1 1 2 1 1400 1 750 41 44 62000 1 1 1
;
run;

/* Combine all timepoints - matching original prepost data step */
data prepost ;
    set baseline M3 M12 ;
    by subject ;
    if cohort=9 then TANF=0 ;
    if secu_1 ge 7 then WIC=. ;
    else if secu_1=1 then WIC=1 ;
    else if secu_1=2 then WIC=0 ;
    else if secu_1=3 then WIC=0 ;
    label WIC="Receive WIC" ;
    if secu_2a=1 then WIC_cut=0 ;
    else if secu_2a=0 then WIC_cut=1 ;
    else WIC_cut=. ;
    if secu_3 ge 7 then SNAP=. ;
    else if secu_3=2 then SNAP=0 ;
    else if secu_3=1 then SNAP=1 ;
    else SNAP=1 ;
    if secu_8 ge 7 then cash_cat=. ;
    else if secu_8=2 then cash_cat=1 ;
    else if secu_8=5 then cash_cat=1 ;
    else cash_cat=0 ;
    label cash_cat="Receive TANF" ;
run ;

/* Subset cohorts <= 11 as in original */
data prepost_c11 ;
    set prepost ;
    if cohort gt 11 then delete ;
run ;

/* Proc freq on survey timepoints - from original Social Capital MS.sas */
proc freq data=prepost_c11 ;
    table survey/chisq ;
    title 'headers' ;
run ;
