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
#> Source:     32 files, 1096 SLOC, 62% comments
#> Tests:      test:code 0.8, 9/46 functions never named in tests
#> Complexity: 12.7 per 100 SLOC; top 20% of files hold 54%
#> Hotspot:    load_tt_data.R (21)
#> DRYness:    0.78
#> Untested:   check_ttd_date_cols, check_ttd_num_cols, .guess_encoding, test_title_cleaning, check_ttd_log_cols, test_logger, mod_list_ui, check_ttd_cat_cols, check_ttd_list_cols
#> Flags:      none
```

## Metrics and thresholds

The table below compares each metric to the threshold that raises a
flag.

| Metric                   | Value                 | Flag when        |
|:-------------------------|:----------------------|:-----------------|
| Source files             | 32                    |                  |
| Source lines of code     | 1096                  |                  |
| Comment %                | 62                    | \< 15            |
| Test:Code                | 0.8                   | \< 0.5           |
| Untested functions       | 9/46                  | \> 30%           |
| Complexity per 100 SLOC  | 12.7                  |                  |
| Top 20% complexity share | 54%                   |                  |
| Most complex file        | `load_tt_data.R` (21) | complexity \> 60 |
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
| load_tt_data.R | 133 | 49 | 21 | 15.8 | 0.77 |
| inspect_plot.R | 77 | 27 | 13 | 16.9 | 0.82 |
| mod_summary.R | 97 | 19 | 12 | 12.4 | 0.80 |
| mod_plot.R | 130 | 31 | 9 | 6.9 | 0.78 |
| get_tt_title_meta.R | 56 | 21 | 7 | 12.5 | 0.72 |
| display_type.R | 44 | 14 | 7 | 15.9 | 0.82 |
| test_logger.R | 17 | 13 | 6 | 35.3 | 0.67 |
| extract_dataset_title.R | 12 | 39 | 6 | 50.0 | 0.75 |
| check_ttd_num_cols.R | 10 | 11 | 6 | 60.0 | 0.81 |
| mod_input.R | 93 | 20 | 5 | 5.4 | 0.81 |
| clean_title_string.R | 22 | 28 | 5 | 22.7 | 0.74 |
| check_col_types.R | 19 | 31 | 5 | 26.3 | 0.83 |
| check_ttd_date_cols.R | 15 | 11 | 5 | 33.3 | 0.85 |
| check_ttd_log_cols.R | 10 | 11 | 5 | 50.0 | 0.81 |
| check_ttd_cat_cols.R | 10 | 11 | 5 | 50.0 | 0.81 |
| check_ttd_list_cols.R | 10 | 11 | 5 | 50.0 | 0.81 |
| download_tt_data.R | 32 | 34 | 4 | 12.5 | 0.66 |
| logr_msg.R | 23 | 56 | 3 | 13.0 | 0.80 |
| app_server.R | 62 | 22 | 2 | 3.2 | 0.67 |
| mod_download.R | 46 | 20 | 2 | 4.3 | 0.80 |
| extract_file_names.R | 10 | 12 | 2 | 20.0 | 0.72 |
| launch.R | 9 | 38 | 2 | 22.2 | 0.85 |
| get_intersecting_cols.R | 6 | 16 | 2 | 33.3 | 0.82 |
| mod_list.R | 38 | 15 | 0 | 0.0 | 0.72 |
| app_ui.R | 34 | 10 | 0 | 0.0 | 0.84 |
| test_title_cleaning.R | 29 | 16 | 0 | 0.0 | 0.85 |
| summarise_tt_data.R | 23 | 18 | 0 | 0.0 | 0.71 |
| ctr.R | 13 | 30 | 0 | 0.0 | 0.84 |
| globals.R | 6 | 2 | 0 | 0.0 | 1.00 |
| has_min_cols.R | 4 | 17 | 0 | 0.0 | 0.81 |
| tstmp.R | 3 | 12 | 0 | 0.0 | 0.73 |
| ttd_length.R | 3 | 12 | 0 | 0.0 | 0.73 |

## Untested functions

Any function whose name never appears in a file under `tests/` is listed
below.

- `check_ttd_date_cols`
- `check_ttd_num_cols`
- `.guess_encoding`
- `test_title_cleaning`
- `check_ttd_log_cols`
- `test_logger`
- `mod_list_ui`
- `check_ttd_cat_cols`
- `check_ttd_list_cols`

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
