# Jenner compatibility bundles

This directory was added by a pull request from the
[Jenner](https://jenneranalytics.com) project. Each `tNNN_*` subdirectory
is a small, self-contained SAS bundle adapted from code in this
repository. Each one runs on the Jenner API — a SAS-compatible engine —
and produces the result captured under its `expected/` folder.

## What's in here

```
jenner-check/
├── README.md                 # this file
├── run_jenner.sh             # API runner (bash/macOS/Linux)
├── run_jenner.bat            # API runner (Windows)
├── run_jenner.sas            # SAS-side runner (run under your own SAS)
├── t001_vehicle_count_logic/
│   ├── autoexec.sas          # sets options obs=100;
│   ├── script.sas            # the SAS under test
│   ├── expected.json         # stable fields pinned from a passing run
│   ├── expected/             # human-readable snapshot of that run
│   │   ├── log.txt
│   │   ├── output.txt
│   │   └── files.md          # links to images / datasets the run produced
│   └── meta.json             # which file in your repo this came from
└── t002_… … t005_…/          # same layout
```

## How to run it

From inside `jenner-check/`, run every bundle against the hosted API:

```bash
./run_jenner.sh --all
```

or one at a time:

```bash
./run_jenner.sh t003_sgplot_series_by_day
```

Each bundle posts to `https://api.jenneranalytics.com/v1/run` and prints
the status, exit code, and log. You can also paste any `script.sas` into
the hosted workspace at [jenneranalytics.com](https://jenneranalytics.com)
and run it there. Windows users run `run_jenner.bat`; if you have your own
SAS, `run_jenner.sas` runs the same bundles locally.

## The bundles

| Bundle | What it exercises |
|--------|-------------------|
| `t001_vehicle_count_logic` | The presence-flag → sum → `max()` vehicle-count preprocessing |
| `t002_multi_vehicle_sql_join` | The PROC SQL inner join + `count(*)` group-by |
| `t003_sgplot_series_by_day` | The daily-timeline PROC SGPLOT series plot |
| `t004_sgplot_vbar_by_year` | The clustered vehicles-per-crash bar chart |
| `t005_date_time_parsing` | The `substr` + `cats` + `input(…, mmddyy10.)` + `hour()` date/time parsing |

The data in each bundle is small mock input shaped to match the columns
your pipeline reads, so the bundles run without the external collisions
feed.

## Don't want future PRs from us?

Reply to this PR with `no-more-prs` (case-insensitive) anywhere in a
comment, or open an issue titled `jenner-check: opt out`, and we'll stop.

## About Jenner

Jenner is a SAS-compatible engine. Full context is at
[jenneranalytics.com](https://jenneranalytics.com).
