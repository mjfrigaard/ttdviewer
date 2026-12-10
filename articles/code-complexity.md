# Code complexity

Test coverage shows which lines run during the tests. It doesn’t show
where the code is hardest to read and change.
[`glockr::glockr_report()`](https://mjfrigaard.github.io/glockr/) fills
that gap: it counts the lines, comments, and cyclomatic complexity of
each source file with [`scc`](https://github.com/boyter/scc), then
checks which functions are named in `tests/`.

``` r

report <- glockr::glockr_report("..")
report
#> <glockr_report> ttdviewer (R app-pkg)
#> Source:     32 files, 1138 SLOC, 59% comments
#> Tests:      test:code 0.7, 10/45 functions never named in tests
#> Complexity: 12.8 per 100 SLOC; top 20% of files hold 55%
#> Hotspot:    load_tt_data.R (22)
#> DRYness:    0.78
#> Untested:   check_ttd_log_cols, check_ttd_cat_cols, check_ttd_list_cols, check_ttd_date_cols, .guess_encoding, check_ttd_num_cols, ctr, mod_list_ui, test_logger, test_title_cleaning
#> Flags:      none
```

## Metrics and thresholds

The table below compares each metric to the threshold that raises a
flag.

| Metric                   | Value                 | Flag when        |
|:-------------------------|:----------------------|:-----------------|
| Source files             | 32                    |                  |
| Source lines of code     | 1138                  |                  |
| Comment %                | 59                    | \< 15            |
| Test:Code                | 0.7                   | \< 0.5           |
| Untested functions       | 10/45                 | \> 30%           |
| Complexity per 100 SLOC  | 12.8                  |                  |
| Top 20% complexity share | 55%                   |                  |
| Most complex file        | `load_tt_data.R` (22) | complexity \> 60 |
| Files over 300 SLOC      | 0                     | \> 0             |
| DRYness                  | 0.78                  | \< 0.6           |

Flags: none.

## Most complex files

The table below lists the source files from the highest cyclomatic
complexity (the number of independent paths through the code) to the
lowest. `load_tt_data.R` sits near the top because it holds
[`load_tt_data()`](https://mjfrigaard.github.io/ttdviewer/reference/load_tt_data.md),
which picks a loader for each file type and handles a failed or
unsupported file, and the zip and encoding helpers.

| File | Code | Comments | Complexity | Complexity per 100 lines | DRYness |
|:---|---:|---:|---:|---:|---:|
| load_tt_data.R | 133 | 40 | 22 | 16.5 | 0.78 |
| inspect_plot.R | 77 | 27 | 13 | 16.9 | 0.82 |
| mod_summary.R | 97 | 19 | 12 | 12.4 | 0.80 |
| extract_dataset_title.R | 46 | 39 | 11 | 23.9 | 0.79 |
| mod_plot.R | 138 | 31 | 9 | 6.5 | 0.78 |
| get_tt_title_meta.R | 56 | 21 | 7 | 12.5 | 0.72 |
| display_type.R | 44 | 14 | 7 | 15.9 | 0.82 |
| test_logger.R | 17 | 13 | 6 | 35.3 | 0.67 |
| check_ttd_num_cols.R | 10 | 11 | 6 | 60.0 | 0.81 |
| mod_input.R | 92 | 20 | 5 | 5.4 | 0.81 |
| clean_title_string.R | 22 | 28 | 5 | 22.7 | 0.74 |
| check_col_types.R | 19 | 31 | 5 | 26.3 | 0.83 |
| check_ttd_date_cols.R | 15 | 11 | 5 | 33.3 | 0.85 |
| check_ttd_log_cols.R | 10 | 11 | 5 | 50.0 | 0.81 |
| check_ttd_cat_cols.R | 10 | 11 | 5 | 50.0 | 0.81 |
| check_ttd_list_cols.R | 10 | 11 | 5 | 50.0 | 0.81 |
| download_tt_data.R | 32 | 34 | 4 | 12.5 | 0.66 |
| logr_msg.R | 23 | 56 | 3 | 13.0 | 0.80 |
| launch.R | 12 | 39 | 3 | 25.0 | 0.85 |
| app_server.R | 62 | 24 | 2 | 3.2 | 0.70 |
| mod_download.R | 46 | 20 | 2 | 4.3 | 0.80 |
| extract_file_names.R | 10 | 12 | 2 | 20.0 | 0.72 |
| get_intersecting_cols.R | 6 | 16 | 2 | 33.3 | 0.82 |
| mod_list.R | 38 | 15 | 0 | 0.0 | 0.72 |
| app_ui.R | 34 | 10 | 0 | 0.0 | 0.84 |
| test_title_cleaning.R | 29 | 16 | 0 | 0.0 | 0.85 |
| summarise_tt_data.R | 23 | 18 | 0 | 0.0 | 0.71 |
| ctr.R | 12 | 30 | 0 | 0.0 | 0.83 |
| globals.R | 5 | 1 | 0 | 0.0 | 1.00 |
| has_min_cols.R | 4 | 17 | 0 | 0.0 | 0.81 |
| ttd_length.R | 3 | 12 | 0 | 0.0 | 0.73 |
| tstmp.R | 3 | 12 | 0 | 0.0 | 0.73 |

## Untested functions

Any function whose name never appears in a file under `tests/` is listed
below.

- `check_ttd_log_cols`
- `check_ttd_cat_cols`
- `check_ttd_list_cols`
- `check_ttd_date_cols`
- `.guess_encoding`
- `check_ttd_num_cols`
- `ctr`
- `mod_list_ui`
- `test_logger`
- `test_title_cleaning`

This list comes from a name match, not line coverage. See
[`vignette("code-health")`](https://mjfrigaard.github.io/ttdviewer/articles/code-health.md)
for line coverage with `covr`.

## Reproducing the report

To run the report yourself, install `glockr` from GitHub and point it at
the package root:

``` r

# install.packages("pak")
pak::pak("mjfrigaard/glockr")
glockr::glockr_report(".")
```

`glockr` needs `scc` on the `PATH`. If `scc` lives somewhere else, set
`options(glockr.scc_path = "/path/to/scc")`.
