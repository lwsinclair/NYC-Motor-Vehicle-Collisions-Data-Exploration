/* Mock daily collision counts for 2019, the VehicleTimeLineByDay series
   YueAlexFu charts with PROC SGPLOT. */
data VehicleTimeLineByDay;
   length crash_date 8 COLLISION_NUM 8;
   format crash_date mmddyy10.;
   input crash_date :mmddyy10. COLLISION_NUM;
   datalines;
01/01/2019 18
01/02/2019 24
01/03/2019 31
01/04/2019 27
01/05/2019 22
01/06/2019 15
01/07/2019 29
01/08/2019 34
01/09/2019 30
01/10/2019 26
01/11/2019 33
01/12/2019 28
01/13/2019 19
01/14/2019 25
;
run;

proc sort data=VehicleTimeLineByDay out=_SeriesPlotTaskData;
   by crash_date;
run;

ods graphics / reset width=6.4in height=4.8in imagemap;

proc sgplot data=_SeriesPlotTaskData;
   title height=14pt "Vehicles involved in crashes in 2019 by day";
   series x=crash_date y=COLLISION_NUM /;
   xaxis grid;
   yaxis grid;
run;

ods graphics / reset;
title;
