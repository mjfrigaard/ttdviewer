# Extract File Names from TidyTuesday Data Object

Extract File Names from TidyTuesday Data Object

## Usage

``` r
extract_file_names(tt_data)
```

## Arguments

- tt_data:

  A named list of TidyTuesday data from
  [`load_tt_data()`](https://mjfrigaard.github.io/ttdviewer/reference/load_tt_data.md)

## Value

Character vector of file names with extensions included

## Examples

``` r
if (FALSE) { # interactive()
ttd <- load_tt_data("posit::conf talks")
extract_file_names(ttd)
}
```
