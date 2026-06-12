/* Mock multi-vehicle collision records (the 2019 subset YueAlexFu derives
   for crashes with more than two vehicles) and a mock per-vehicle feed. */
data multi_collision2019;
   length collision_ID 8 BOROUGH $ 12;
   input collision_ID vehicle_num time BOROUGH $ ppl_injured ppl_killed;
   format time time.;
   datalines;
501 3 32400 BROOKLYN 2 0
502 4 61200 QUEENS 1 0
503 3 45000 MANHATTAN 0 0
504 5 75600 BRONX 3 1
;
run;

data vehicle_2019;
   length COLLISION_ID 8 DRIVER_SEX $ 1 TRAVEL_DIRECTION $ 4 VEHICLE_OCCUPANTS 8;
   input COLLISION_ID VEHICLE_YEAR DRIVER_SEX $ TRAVEL_DIRECTION $ VEHICLE_OCCUPANTS;
   datalines;
501 2015 M N 1
501 2018 F S 2
502 2012 M E 1
503 2019 F W 1
504 2010 M N 4
504 2016 F S 1
;
run;

/* Inner join keeping the analysis columns, as authored. */
proc sql;
   create table multi_vehicle_collision_2019 as
   select c.collision_ID, c.vehicle_num, c.time, c.BOROUGH,
          v.VEHICLE_YEAR, v.TRAVEL_DIRECTION, v.VEHICLE_OCCUPANTS,
          v.DRIVER_SEX, c.ppl_injured, c.ppl_killed
   from vehicle_2019 v
   inner join multi_collision2019 c
   on v.COLLISION_ID = c.collision_ID;
quit;

proc sort data=multi_vehicle_collision_2019; by collision_ID; run;

/* Drop records with no occupant data, as authored. */
data multi_vehicle_collision_2019; set multi_vehicle_collision_2019;
   if VEHICLE_OCCUPANTS = . then delete;
run;

proc print data=multi_vehicle_collision_2019; run;

/* Crashes per distinct collision id. */
proc sql;
   create table collisions_by_id as
   select collision_ID, count(*) as vehicle_rows
   from multi_vehicle_collision_2019
   group by collision_ID;
quit;

proc print data=collisions_by_id; run;
