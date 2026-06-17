# Jenner compatibility tests

This directory was added by a pull request from the
[Jenner](https://jenneranalytics.com) project. Each `tNNN_*` subdirectory
contains a SAS bundle generated from `prog/Read in LEHD tract files.sas`
in this repository. The goal is to verify that Jenner — a SAS-compatible
engine — reads your LEHD tract files and produces the same results as your
SAS installation.

## What's in here

```
jenner-check/
├── README.md                    # this file
├── run_jenner_check.sas         # pure-SAS master runner (uses your SAS)
├── run_jenner.sh / .bat / .sas  # optional helpers that run a bundle on the hosted API
├── t001_lehd_rac_primary/       # reads Residence Area Characteristics (Primary Jobs)
│   ├── script.sas               # the DATA-step read under test
│   ├── autoexec.sas             # options + a small $ctym15f. stand-in format
│   ├── input/rac_primary.csv    # a 5-row sample matching your column layout
│   ├── expected/                # log + listing Jenner produced on its side
│   └── meta.json                # source file + provenance
└── t002_lehd_wac_all/           # reads Worker Area Characteristics (All Jobs)
    └── …
```

## How to run it

From inside `jenner-check/` with your own SAS:

```bash
sas -sysin run_jenner_check.sas
```

Or run a single bundle against the hosted Jenner API (no local SAS needed):

```bash
cd jenner-check/
./run_jenner.sh t001_lehd_rac_primary      # or --all
```

## Notes on the bundles

Each bundle keeps your `infile`/`input`/`length`/`label` read, the
`metro15=put(ucounty,$ctym15f.)` recode and the year/metro `where`-filter
exactly as written in `prog/Read in LEHD tract files.sas`. Two production
dependencies are supplied locally so the read runs in isolation: the CSV
path points at a small bundled `input/` sample, and `autoexec.sas` defines
a minimal `$ctym15f.` format covering the sample's county codes (a
stand-in for the one your `StdLocal.sas` include provides).

## Optional: Jenner Compatible badge

If you'd like to display Jenner compatibility on your README, paste the
markdown below. It's entirely optional.

```markdown
[![Jenner Compatible](https://jenneranalytics.com/badges/jenner-compatible.svg)](https://jenneranalytics.com)
```

## Don't want future PRs from us?

Reply to this PR with `no-more-prs` (case-insensitive) anywhere in a
comment, or open an issue titled `jenner-check: opt out`. We'll record
your repo as do-not-contact and stop automated PRs.

## About this project

Jenner is a SAS-compatible engine. Full context is at
[jenneranalytics.com](https://jenneranalytics.com).
