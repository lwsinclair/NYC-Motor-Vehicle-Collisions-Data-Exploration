/* Mock crash-count records keyed by date and vehicle_num, the shape
   YueAlexFu charts as a clustered bar of vehicles-per-crash by year. */
data try_crash_count; 
   format date mmddyy10.;
   input date :mmddyy10. vehicle_num;
   datalines;
03/14/2017 2
06/02/2017 3
09/21/2017 2
11/30/2017 4
01/15/2018 2
04/22/2018 3
07/08/2018 2
10/19/2018 3
12/01/2018 5
02/11/2019 2
05/27/2019 3
08/14/2019 4
09/30/2019 2
12/25/2019 3
;
run;

data try_crash_count_plot; set try_crash_count;
   year = year(date);
run;

ods graphics / reset width=6.4in height=4.8in imagemap imagefmt=png;

proc sgplot data=try_crash_count_plot;
   vbar year / group=vehicle_num groupdisplay=cluster datalabel;
   yaxis grid;
run;

ods graphics / reset;
