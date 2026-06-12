/* Mock crash records modeled on the JSON columns YueAlexFu's pipeline reads.
   Comma-delimited with DSD so empty contributing_vehicle_* / vehicle_type_*
   fields are genuinely blank (as they are in the source collisions feed). */
data gp_try_crash;
   length collision_ID 8
          contributing_vehicle_1-contributing_vehicle_5 $ 24
          vehicle_type_1-vehicle_type_5 $ 24;
   infile datalines dsd missover;
   input collision_ID
         contributing_vehicle_1 contributing_vehicle_2 contributing_vehicle_3
         contributing_vehicle_4 contributing_vehicle_5
         vehicle_type_1 vehicle_type_2 vehicle_type_3
         vehicle_type_4 vehicle_type_5;
   datalines;
4001,Driver_Inattention,Following_Too_Closely,,,,Sedan,SUV,,,
4002,Unsafe_Speed,,,,,Taxi,,,,
4003,Backing_Unsafely,Turning_Improperly,Other,Failure,,Sedan,SUV,Truck,Van,
4004,,,,,,,,,,
4005,Fatigued,Alcohol,Passing,,,Sedan,SUV,Bike,,
;
run;

/* Vehicle-count logic, exactly as authored: presence -> 0/1 per slot. */
data gp_try_crash_count; set gp_try_crash;
   do; if contributing_vehicle_1='' then contributing_vehicle_1_2=0; else contributing_vehicle_1_2=1; end;
   drop contributing_vehicle_1; rename contributing_vehicle_1_2 = contributing_vehicle_1;
run;
data gp_try_crash_count; set gp_try_crash_count;
   do; if contributing_vehicle_2='' then contributing_vehicle_2_2=0; else contributing_vehicle_2_2=1; end;
   drop contributing_vehicle_2; rename contributing_vehicle_2_2 = contributing_vehicle_2;
run;
data gp_try_crash_count; set gp_try_crash_count;
   do; if contributing_vehicle_3='' then contributing_vehicle_3_2=0; else contributing_vehicle_3_2=1; end;
   drop contributing_vehicle_3; rename contributing_vehicle_3_2 = contributing_vehicle_3;
run;
data gp_try_crash_count; set gp_try_crash_count;
   do; if contributing_vehicle_4='' then contributing_vehicle_4_2=0; else contributing_vehicle_4_2=1; end;
   drop contributing_vehicle_4; rename contributing_vehicle_4_2 = contributing_vehicle_4;
run;
data gp_try_crash_count; set gp_try_crash_count;
   do; if contributing_vehicle_5='' then contributing_vehicle_5_2=0; else contributing_vehicle_5_2=1; end;
   drop contributing_vehicle_5; rename contributing_vehicle_5_2 = contributing_vehicle_5;
run;

data gp_try_crash_count; set gp_try_crash_count;
   vehicle_num_1 = contributing_vehicle_1 + contributing_vehicle_2 + contributing_vehicle_3
                 + contributing_vehicle_4 + contributing_vehicle_5;
   drop contributing_vehicle_1 contributing_vehicle_2 contributing_vehicle_3
        contributing_vehicle_4 contributing_vehicle_5;
run;

data gp_try_crash_count; set gp_try_crash_count;
   do; if vehicle_type_1='' then vehicle_type_1_2=0; else vehicle_type_1_2=1; end;
   drop vehicle_type_1; rename vehicle_type_1_2 = vehicle_type_1;
run;
data gp_try_crash_count; set gp_try_crash_count;
   do; if vehicle_type_2='' then vehicle_type_2_2=0; else vehicle_type_2_2=1; end;
   drop vehicle_type_2; rename vehicle_type_2_2 = vehicle_type_2;
run;
data gp_try_crash_count; set gp_try_crash_count;
   do; if vehicle_type_3='' then vehicle_type_3_2=0; else vehicle_type_3_2=1; end;
   drop vehicle_type_3; rename vehicle_type_3_2 = vehicle_type_3;
run;
data gp_try_crash_count; set gp_try_crash_count;
   do; if vehicle_type_4='' then vehicle_type_4_2=0; else vehicle_type_4_2=1; end;
   drop vehicle_type_4; rename vehicle_type_4_2 = vehicle_type_4;
run;
data gp_try_crash_count; set gp_try_crash_count;
   do; if vehicle_type_5='' then vehicle_type_5_2=0; else vehicle_type_5_2=1; end;
   drop vehicle_type_5; rename vehicle_type_5_2 = vehicle_type_5;
run;

data gp_try_crash_count; set gp_try_crash_count;
   vehicle_num_2 = vehicle_type_1 + vehicle_type_2 + vehicle_type_3
                 + vehicle_type_4 + vehicle_type_5;
   drop vehicle_type_1 vehicle_type_2 vehicle_type_3 vehicle_type_4 vehicle_type_5;
run;

/* maximum number of vehicles involved per crash */
data gp_try_crash_count; set gp_try_crash_count;
   vehicle_num = max(vehicle_num_1, vehicle_num_2);
   drop vehicle_num_1 vehicle_num_2;
run;

proc print data=gp_try_crash_count; run;
