# Captured run artifacts

These URLs point to a specific Jenner run and expire when that run is reaped. Re-running the bundle (`./run_jenner.sh t002_multi_vehicle_sql_join`) regenerates them with a fresh run id.


## Files

| name | type | size (bytes) | url |
|------|------|--------------|-----|
| listing.txt | text/plain | 1343 | https://api.jenneranalytics.com/v1/run/r_019ebd6a00f375219653ba58b036cf3a/files/listing.txt?token=c508f902dcaf4534a5058c8b81c165a6 |

## Datasets

| name | rows | columns | preview |
|------|------|---------|---------|
| collisions_by_id | 4 | ['collision_id', 'vehicle_rows'] | https://api.jenneranalytics.com/v1/run/r_019ebd6a00f375219653ba58b036cf3a/datasets/collisions_by_id?token=c508f902dcaf4534a5058c8b81c165a6 |
| multi_collision2019 | 4 | ['collision_ID', 'BOROUGH', 'vehicle_num', 'time', 'ppl_injured', 'ppl_killed'] | https://api.jenneranalytics.com/v1/run/r_019ebd6a00f375219653ba58b036cf3a/datasets/multi_collision2019?token=c508f902dcaf4534a5058c8b81c165a6 |
| multi_vehicle_collision_2019 | 6 | ['collision_id', 'vehicle_num', 'time', 'borough', 'vehicle_year', 'travel_direction', 'vehicle_occupants', 'driver_sex', 'ppl_injured', 'ppl_killed'] | https://api.jenneranalytics.com/v1/run/r_019ebd6a00f375219653ba58b036cf3a/datasets/multi_vehicle_collision_2019?token=c508f902dcaf4534a5058c8b81c165a6 |
| vehicle_2019 | 6 | ['COLLISION_ID', 'DRIVER_SEX', 'TRAVEL_DIRECTION', 'VEHICLE_OCCUPANTS', 'VEHICLE_YEAR'] | https://api.jenneranalytics.com/v1/run/r_019ebd6a00f375219653ba58b036cf3a/datasets/vehicle_2019?token=c508f902dcaf4534a5058c8b81c165a6 |
