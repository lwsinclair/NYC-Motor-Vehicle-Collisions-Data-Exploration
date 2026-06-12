/* Mock raw crash rows shaped like the JSON feed YueAlexFu imports:
   an ISO-style date string and a HH:MM time string, plus injury counts
   delivered as character fields that the pipeline parses with INPUT. */
data raw_crash;
   length date $ 10 element10 $ 8 element19 $ 4 element20 $ 4;
   infile datalines dsd;
   input date element10 element19 element20;
   datalines;
2019-03-14,08:45,2,0
2019-06-02,17:20,1,0
2019-09-21,23:05,0,0
2019-11-30,12:00,3,1
;
run;

/* Parse the HH:MM time and the injury/fatality counts, exactly as authored. */
data crash_typed; set raw_crash;
   format time time.;
   time = input(element10, time.);

   format ppl_injured ppl_killed 4.;
   ppl_injured = input(element19, 4.);
   ppl_killed  = input(element20, 4.);
   drop element10 element19 element20;
run;

/* Build a numeric SAS date from the YYYY-MM-DD string via substr + cats,
   exactly as authored in the pipeline. */
data crash_dated; set crash_typed;
   date_year  = substr(date,1,4);
   date_month = substr(date,6,2);
   date_day   = substr(date,9,2);
   format date2 mmddyy10.;
   date2 = input(cats(date_month,date_day,date_year), mmddyy10.);
   drop date date_year date_month date_day;
   rename date2 = crash_date;
run;

/* Derive the crash hour from the parsed time, as the hourly plots do. */
data crash_hour; set crash_dated;
   hour = hour(time);
run;

proc print data=crash_hour; run;
