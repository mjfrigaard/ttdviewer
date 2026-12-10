# Code complexity

Test coverage shows which lines run during the tests. It doesn’t show
where the code is hardest to read and change.
[`glockr::glockr_report()`](https://mjfrigaard.github.io/glockr/) fills
that gap: it counts the lines, comments, and cyclomatic complexity of
each source file with [scc](https://github.com/boyter/scc), then checks
which functions are named in `tests/`.

``` r

report <- glockr::glockr_report(rprojroot::find_package_root_file())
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

The table below lists the ten source files with the highest cyclomatic
complexity (the number of independent paths through the code). A short
file near the top is dense; a long one is a candidate to split.

| File                    | Code | Comments | Complexity | DRYness |
|:------------------------|-----:|---------:|-----------:|--------:|
| load_tt_data.R          |  133 |       40 |         22 |    0.78 |
| inspect_plot.R          |   77 |       27 |         13 |    0.82 |
| mod_summary.R           |   97 |       19 |         12 |    0.80 |
| extract_dataset_title.R |   46 |       39 |         11 |    0.79 |
| mod_plot.R              |  138 |       31 |          9 |    0.78 |
| get_tt_title_meta.R     |   56 |       21 |          7 |    0.72 |
| display_type.R          |   44 |       14 |          7 |    0.82 |
| test_logger.R           |   17 |       13 |          6 |    0.67 |
| check_ttd_num_cols.R    |   10 |       11 |          6 |    0.81 |
| mod_input.R             |   92 |       20 |          5 |    0.81 |

## Untested functions

Any function or R6 class whose name never appears in a file under
`tests/` is listed below.

- `check_ttd_log_cols`
- `check_ttd_date_cols`
- `check_ttd_list_cols`
- `check_ttd_cat_cols`
- `.guess_encoding`
- `check_ttd_num_cols`
- `ctr`
- `mod_list_ui`
- `test_title_cleaning`
- `test_logger`

This list comes from a name match, not line coverage. A function called
only through another function is listed, and so is a Shiny module tested
with `testServer()` under a different name. Use
`covr::package_coverage()` to measure line coverage.

## Reproducing the report

To run the report yourself, install glockr from GitHub and point it at
the package root:

``` r

# install.packages("pak")
pak::pak("mjfrigaard/glockr")
glockr::glockr_report(".")
```

glockr needs `scc` on the `PATH`. If `scc` lives somewhere else, set
`options(glockr.scc_path = "/path/to/scc")`.
