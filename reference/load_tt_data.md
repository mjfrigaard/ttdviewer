# Load TidyTuesday Datasets from GitHub by Title

Filters the internal dataset `all_tt_combined` by `title` and loads the
associated data files using a method appropriate for each `data_type`.

## Usage

``` r
load_tt_data(title)
```

## Arguments

- title:

  A character string matching the `title` field in `all_tt_combined`.

## Value

A named list of tibbles or data frames (one per file), each with
`clean_title`, `github_url`, and `date` (TidyTuesday release date)
attributes. Failed or skipped datasets are excluded.

## Supported file types

- `"csv"` / `"csv.gz"` -
  [`vroom::vroom()`](https://vroom.tidyverse.org/reference/vroom.html)

- `"tsv"` -
  [`vroom::vroom()`](https://vroom.tidyverse.org/reference/vroom.html)

- `"xlsx"` -
  [`readxl::read_excel()`](https://readxl.tidyverse.org/reference/read_excel.html)

- `"rds"` - [`readRDS()`](https://rdrr.io/r/base/readRDS.html) via a URL
  connection

- `"zip"` - downloaded and unzipped; every CSV (or TSV) inside is read
  with
  [`vroom::vroom()`](https://vroom.tidyverse.org/reference/vroom.html)
  and stacked into one data frame. If the files have different columns,
  only the widest file is kept (with a warning in the log)

## Unsupported

- Any other `data_type`, or `NA`: skipped with error logging

## Examples

``` r
if (FALSE) { # interactive()
load_tt_data("posit::conf talks")
}
```
