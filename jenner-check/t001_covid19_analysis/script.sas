/*************************************************************************
*** Program Name : COVID19_DATA.sas
*** Author       : Fatima Rawoof
*** Date         : 26-Apr-2021
*** Purpose      : Analyze real COVID19 data extract from CDC website
***                Usage of Bar Chart, Pie Chart and Donut Chart to represent the data.
*** Adapted      : libname replaced with inline DATALINES sample
****************************************************************************/

/* Sample CDC COVID-19 data (columns: cdc_report_dt, sex, age_group,
   race_ethnicity_combined, death_yn) */
data covid19;
    infile datalines dsd;
    input cdc_report_dt :mmddyy10.
          sex :$10.
          age_group :$20.
          race_ethnicity_combined :$50.
          death_yn :$3.;
    format cdc_report_dt date9.;
datalines;
01/15/2021,Female,0 - 9 Years,"Hispanic/Latino",No
01/16/2021,Male,20 - 29 Years,"Black, Non-Hispanic",No
01/17/2021,Female,50 - 59 Years,"White, Non-Hispanic",No
01/18/2021,Male,70 - 79 Years,"White, Non-Hispanic",Yes
01/19/2021,Female,40 - 49 Years,"Asian, Non-Hispanic",No
01/20/2021,Male,60 - 69 Years,"Hispanic/Latino",No
01/21/2021,Female,80+ Years,"White, Non-Hispanic",Yes
01/22/2021,Male,10 - 19 Years,"Black, Non-Hispanic",No
01/23/2021,Female,30 - 39 Years,"Multiple/Other, Non-Hispanic",No
01/24/2021,Male,50 - 59 Years,"American Indian/Alaska Native, Non-Hispanic",No
01/25/2021,Female,60 - 69 Years,"White, Non-Hispanic",Yes
01/26/2021,Male,20 - 29 Years,"Hispanic/Latino",No
01/27/2021,Female,70 - 79 Years,"Asian, Non-Hispanic",Yes
01/28/2021,Male,0 - 9 Years,"White, Non-Hispanic",No
01/29/2021,Female,40 - 49 Years,"Black, Non-Hispanic",No
01/30/2021,Male,80+ Years,"White, Non-Hispanic",Yes
02/01/2021,Female,50 - 59 Years,"Hispanic/Latino",No
02/02/2021,Male,30 - 39 Years,"White, Non-Hispanic",No
02/03/2021,Female,20 - 29 Years,"Native Hawaiian/Other Pacific Islander, Non-Hispanic",No
02/04/2021,Male,60 - 69 Years,"Black, Non-Hispanic",No
;
run;

data aa (drop= eth race1);
    set covid19 (rename=(cdc_report_dt=date race_ethnicity_combined=race1 death_yn=deathcases));
    length race $40;
    Ethnicity=scan(race1,-1,',');
    eth=find(race1,',',1);
    length ethnicity $40;
    if eth>0 then race=scan(race1,-2,',');
    else race='Unknown';
    format date date9.;
run;

proc print data=aa;
run;

proc format;
value $ fmt
'American Indian/Alaska Native'='American Indian'
'Multiple/Other'='Other'
'Native Hawaiian/Other Pacific Islander'='Hawaiian'
;
run;

Title 'DeathCases Vs. Race';
proc freq data=aa;
    tables race*deathcases / norow nocol nopercent;
    format race $fmt.;
run;

Title 'Age Distribution Summary';
proc freq data=aa;
    tables age_group / nocum;
run;

Title 'Sex Distribution';
proc freq data=aa;
    tables sex / nocum;
run;
