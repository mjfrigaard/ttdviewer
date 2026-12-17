# Check if Dataset Has Minimum Required Columns

Helper function to determine if a specific dataset has sufficient
columns of a given type for analysis.

## Usage

``` r
has_min_cols(col_list, dataset_idx, min_count = 1)
```

## Arguments

- col_list:

  A named list of column vectors (output from
  [`check_col_types()`](https://mjfrigaard.github.io/ttdviewer/reference/check_col_types.md))

- dataset_idx:

  Integer index of the dataset to check

- min_count:

  Minimum number of columns required (default: 1)

## Value

Logical indicating whether the dataset has sufficient columns

## Examples

``` r
if (FALSE) { # interactive()
ttd <- load_tt_data("posit::conf talks")
num_cols <- check_col_types(ttd, "num")
has_min_cols(num_cols, 1, min_count = 2)
}
```
