# Code health

## Tests

The tests are in two layers:

- Unit tests (`testthat`): the Shiny free functions, with the network
  loaders (`vroom()`, `.load_xlsx()`, `.load_rds()`, `.load_zip()`) and
  [`logr_msg()`](https://mjfrigaard.github.io/ttdviewer/reference/logr_msg.md)
  mocked so no test downloads a TidyTuesday file
- Module tests
  ([`shiny::testServer()`](https://rdrr.io/pkg/shiny/man/testServer.html)):
  the Shiny modules and
  [`app_server()`](https://mjfrigaard.github.io/ttdviewer/reference/app_server.md),
  with
  [`load_tt_data()`](https://mjfrigaard.github.io/ttdviewer/reference/load_tt_data.md)
  mocked

Run the tests, then measure line coverage with `covr`:

``` r

testthat::test_local("..", reporter = "summary", stop_on_failure = FALSE)
#> app_server:
#> Loading required package: shiny
#> INFO [2026-12-10 08:33:15] Initializing app server
#> INFO [2026-12-10 08:33:15] mod_single_plot_server[viz]: initializing
#> SUCCESS [2026-12-10 08:33:15] mod_plot_server[viz]: setup complete
#> SUCCESS [2026-12-10 08:33:15] All modules successfully initialized
#> .INFO [2026-12-10 08:33:16] Session ended for user: 
#> 
#> app_ui: INFO [2026-12-10 08:33:16] Available dataset choices: 432
#> ........INFO [2026-12-10 08:33:16] Available dataset choices: 432
#> .INFO [2026-12-10 08:33:16] Available dataset choices: 432
#> ...INFO [2026-12-10 08:33:16] Available dataset choices: 432
#> ..
#> clean_title_string: ........ERROR [2026-12-10 08:33:16] Invalid dataset_title provided
#> .WARN [2026-12-10 08:33:17] Empty dataset_title provided
#> .SUCCESS [2026-12-10 08:33:17] Dataset title found in metadata! U.S. Wind Turbines (2018-2022)
#> .
#> col_helpers: ..............INFO [2026-12-10 08:33:17] Datasets in list: a.csv, b.csv
#> INFO [2026-12-10 08:33:17] Created metadata tibble with 9 rows covering 2 datasets
#> ....ERROR [2026-12-10 08:33:17] Error: Input is not a list: character
#> .ERROR [2026-12-10 08:33:17] Error: No data frames found in list
#> .
#> data: ...
#> download_tt_data: .....INFO [2026-12-10 08:33:17] Wrote csv download: data.csv
#> ..INFO [2026-12-10 08:33:17] Wrote parquet download: data.parquet
#> .INFO [2026-12-10 08:33:17] Wrote csv download: a.csv, b.csv
#> ....INFO [2026-12-10 08:33:17] Wrote parquet download: a.parquet, b.parquet
#> .
#> inspect_plot: INFO [2026-12-10 08:33:17] inspect_plot(): starting analysis
#> ERROR [2026-12-10 08:33:17] Invalid plot type(s): bogus - valid are: types, mem, na, cor, imb, num, cat
#> FATAL [2026-12-10 08:33:17] inspect_plot(): FATAL error - Invalid plot type(s): bogus - valid are: types, mem, na, cor, imb, num, cat
#> .INFO [2026-12-10 08:33:17] inspect_plot(): starting analysis
#> INFO [2026-12-10 08:33:17] Beginning plot type 'types'
#> SUCCESS [2026-12-10 08:33:17] Completed plot type 'types'
#> SUCCESS [2026-12-10 08:33:17] inspect_plot(): all requested plots finished
#> ..INFO [2026-12-10 08:33:17] inspect_plot(): starting analysis
#> INFO [2026-12-10 08:33:17] Beginning plot type 'imb'
#> INFO [2026-12-10 08:33:17] Skipping 'nums.csv' for plot 'imb' (no categorical columns)
#> SUCCESS [2026-12-10 08:33:17] Completed plot type 'imb'
#> SUCCESS [2026-12-10 08:33:17] inspect_plot(): all requested plots finished
#> .INFO [2026-12-10 08:33:17] inspect_plot(): starting analysis
#> INFO [2026-12-10 08:33:17] Beginning plot type 'cat'
#> INFO [2026-12-10 08:33:17] Skipping 'nums.csv' for plot 'cat' (no categorical columns)
#> SUCCESS [2026-12-10 08:33:17] Completed plot type 'cat'
#> SUCCESS [2026-12-10 08:33:17] inspect_plot(): all requested plots finished
#> .
#> launch_app: INFO [2026-12-10 08:33:17] App not running in interactive session
#> INFO [2026-12-10 08:33:17] Available dataset choices: 432
#> ..INFO [2026-12-10 08:33:17] App not running in interactive session
#> ..
#> load_tt_data: .INFO [2026-12-10 08:33:17] Starting import for data.csv from https://example.com/data.csv
#> .SUCCESS [2026-12-10 08:33:17] Successfully loaded data.csv
#> ....INFO [2026-12-10 08:33:17] Starting import for data.csv.gz from https://example.com/data.csv.gz
#> .SUCCESS [2026-12-10 08:33:17] Successfully loaded data.csv.gz
#> ..INFO [2026-12-10 08:33:18] Starting import for data.tsv from https://example.com/data.tsv
#> .SUCCESS [2026-12-10 08:33:18] Successfully loaded data.tsv
#> ..INFO [2026-12-10 08:33:18] Starting import for data.xlsx from https://example.com/data.xlsx
#> SUCCESS [2026-12-10 08:33:18] Successfully loaded data.xlsx
#> .....INFO [2026-12-10 08:33:18] Starting import for data.rds from https://example.com/data.rds
#> SUCCESS [2026-12-10 08:33:18] Successfully loaded data.rds
#> ....ERROR [2026-12-10 08:33:18] Skipping unsupported file type 'vgz' for data.vgz
#> .INFO [2026-12-10 08:33:18] Starting import for data.zip from https://example.com/data.zip
#> SUCCESS [2026-12-10 08:33:18] Successfully loaded data.zip
#> .......INFO [2026-12-10 08:33:18] Starting import for report.csv from https://example.com/report.csv
#> SUCCESS [2026-12-10 08:33:18] Successfully loaded report.csv
#> .INFO [2026-12-10 08:33:18] Starting import for data.csv from https://example.com/data.csv
#> SUCCESS [2026-12-10 08:33:18] Successfully loaded data.csv
#> .INFO [2026-12-10 08:33:18] Starting import for a.csv from https://example.com/a.csv
#> SUCCESS [2026-12-10 08:33:18] Successfully loaded a.csv
#> INFO [2026-12-10 08:33:18] Starting import for b.csv from https://example.com/b.csv
#> SUCCESS [2026-12-10 08:33:18] Successfully loaded b.csv
#> ..INFO [2026-12-10 08:33:18] Starting import for ok.csv from https://example.com/ok.csv
#> SUCCESS [2026-12-10 08:33:18] Successfully loaded ok.csv
#> INFO [2026-12-10 08:33:18] Starting import for bad.csv from https://example.com/bad.csv
#> ERROR [2026-12-10 08:33:18] Failed to load bad.csv: simulated network error
#> ..INFO [2026-12-10 08:33:18] Starting import for bad.csv from https://example.com/bad.csv
#> ERROR [2026-12-10 08:33:18] Failed to load bad.csv: connection refused
#> ......INFO [2026-12-10 08:33:18] Starting import for data.csv from https://example.com/data.csv
#> SUCCESS [2026-12-10 08:33:18] Successfully loaded data.csv
#> ..INFO [2026-12-10 08:33:18] Starting import for data.csv from https://example.com/data.csv
#> SUCCESS [2026-12-10 08:33:18] Successfully loaded data.csv
#> .INFO [2026-12-10 08:33:18] Starting import for data.csv from https://example.com/data.csv
#> SUCCESS [2026-12-10 08:33:18] Successfully loaded data.csv
#> ....
#> logr_msg: FATAL [2026-12-10 08:33:18] test message
#> .ERROR [2026-12-10 08:33:18] test message
#> .WARN [2026-12-10 08:33:18] test message
#> .SUCCESS [2026-12-10 08:33:18] test message
#> .INFO [2026-12-10 08:33:18] test message
#> ...INFO [2026-12-10 08:33:18] test message
#> .INFO [2026-12-10 08:33:18] first
#> .WARN [2026-12-10 08:33:18] plain message
#> ...
#> mod_download: .................
#> mod_list: .
#> mod_summary: .................
#> mod_var_input: ...........
#> mod_viz:
#> .
#> ..
#> .......
#> ....
#> .
#> summarise_tt_data: ..........
#> testthat: .
#> tstmp: ...
#> 
#> ══ DONE ════════════════════════════════════════════════════════════════════════
```

``` r

cov <- covr::package_coverage("..")
cov
#> ttdviewer Coverage: 77.71%
#> R/check_ttd_cat_cols.R: 0.00%
#> R/check_ttd_date_cols.R: 0.00%
#> R/check_ttd_list_cols.R: 0.00%
#> R/check_ttd_log_cols.R: 0.00%
#> R/check_ttd_num_cols.R: 0.00%
#> R/ctr.R: 0.00%
#> R/test_logger.R: 0.00%
#> R/test_title_cleaning.R: 0.00%
#> R/display_type.R: 9.09%
#> R/extract_dataset_title.R: 50.00%
#> R/mod_list.R: 69.57%
#> R/launch.R: 75.00%
#> R/mod_plot.R: 83.18%
#> R/inspect_plot.R: 83.61%
#> R/app_server.R: 83.67%
#> R/mod_input.R: 86.36%
#> R/check_col_types.R: 92.31%
#> R/load_tt_data.R: 96.08%
#> R/mod_summary.R: 98.68%
#> R/app_ui.R: 100.00%
#> R/clean_title_string.R: 100.00%
#> R/download_tt_data.R: 100.00%
#> R/extract_file_names.R: 100.00%
#> R/get_intersecting_cols.R: 100.00%
#> R/get_tt_title_meta.R: 100.00%
#> R/has_min_cols.R: 100.00%
#> R/logr_msg.R: 100.00%
#> R/mod_download.R: 100.00%
#> R/summarise_tt_data.R: 100.00%
#> R/tstmp.R: 100.00%
#> R/ttd_length.R: 100.00%
```

``` r

covr::zero_coverage(cov)
#>                      filename             functions line value
#> 35             R/app_server.R            app_server   73     0
#> 36             R/app_server.R            app_server   74     0
#> 37             R/app_server.R            app_server   75     0
#> 38             R/app_server.R            app_server   76     0
#> 39             R/app_server.R            app_server   80     0
#> 40             R/app_server.R            app_server   81     0
#> 41             R/app_server.R            app_server   82     0
#> 42             R/app_server.R            app_server   83     0
#> 84        R/check_col_types.R       check_col_types   47     0
#> 87     R/check_ttd_cat_cols.R    check_ttd_cat_cols   13     0
#> 88     R/check_ttd_cat_cols.R    check_ttd_cat_cols   14     0
#> 89     R/check_ttd_cat_cols.R    check_ttd_cat_cols   15     0
#> 90     R/check_ttd_cat_cols.R    check_ttd_cat_cols   17     0
#> 91     R/check_ttd_cat_cols.R    check_ttd_cat_cols   18     0
#> 92     R/check_ttd_cat_cols.R    check_ttd_cat_cols   19     0
#> 93    R/check_ttd_date_cols.R   check_ttd_date_cols   13     0
#> 94    R/check_ttd_date_cols.R   check_ttd_date_cols   14     0
#> 95    R/check_ttd_date_cols.R   check_ttd_date_cols   15     0
#> 96    R/check_ttd_date_cols.R   check_ttd_date_cols   17     0
#> 97    R/check_ttd_date_cols.R   check_ttd_date_cols   18     0
#> 98    R/check_ttd_date_cols.R   check_ttd_date_cols   19     0
#> 99    R/check_ttd_date_cols.R   check_ttd_date_cols   20     0
#> 100   R/check_ttd_date_cols.R   check_ttd_date_cols   21     0
#> 101   R/check_ttd_date_cols.R   check_ttd_date_cols   22     0
#> 102   R/check_ttd_date_cols.R   check_ttd_date_cols   24     0
#> 103   R/check_ttd_list_cols.R   check_ttd_list_cols   13     0
#> 104   R/check_ttd_list_cols.R   check_ttd_list_cols   14     0
#> 105   R/check_ttd_list_cols.R   check_ttd_list_cols   15     0
#> 106   R/check_ttd_list_cols.R   check_ttd_list_cols   17     0
#> 107   R/check_ttd_list_cols.R   check_ttd_list_cols   18     0
#> 108   R/check_ttd_list_cols.R   check_ttd_list_cols   19     0
#> 109    R/check_ttd_log_cols.R    check_ttd_log_cols   13     0
#> 110    R/check_ttd_log_cols.R    check_ttd_log_cols   14     0
#> 111    R/check_ttd_log_cols.R    check_ttd_log_cols   15     0
#> 112    R/check_ttd_log_cols.R    check_ttd_log_cols   17     0
#> 113    R/check_ttd_log_cols.R    check_ttd_log_cols   18     0
#> 114    R/check_ttd_log_cols.R    check_ttd_log_cols   19     0
#> 115    R/check_ttd_num_cols.R    check_ttd_num_cols   13     0
#> 116    R/check_ttd_num_cols.R    check_ttd_num_cols   14     0
#> 117    R/check_ttd_num_cols.R    check_ttd_num_cols   15     0
#> 118    R/check_ttd_num_cols.R    check_ttd_num_cols   17     0
#> 119    R/check_ttd_num_cols.R    check_ttd_num_cols   18     0
#> 120    R/check_ttd_num_cols.R    check_ttd_num_cols   19     0
#> 139                   R/ctr.R                   ctr   32     0
#> 140                   R/ctr.R                   ctr   33     0
#> 141                   R/ctr.R                   ctr   34     0
#> 142                   R/ctr.R                   ctr   35     0
#> 143                   R/ctr.R                   ctr   36     0
#> 144                   R/ctr.R                   ctr   37     0
#> 145                   R/ctr.R                   ctr   38     0
#> 146                   R/ctr.R                   ctr   39     0
#> 147                   R/ctr.R                   ctr   40     0
#> 151          R/display_type.R          display_type   19     0
#> 152          R/display_type.R          display_type   21     0
#> 153          R/display_type.R          display_type   22     0
#> 154          R/display_type.R          display_type   23     0
#> 155          R/display_type.R          display_type   24     0
#> 156          R/display_type.R          display_type   25     0
#> 157          R/display_type.R          display_type   27     0
#> 158          R/display_type.R          display_type   28     0
#> 159          R/display_type.R          display_type   29     0
#> 160          R/display_type.R          display_type   30     0
#> 161          R/display_type.R          display_type   31     0
#> 162          R/display_type.R          display_type   32     0
#> 163          R/display_type.R          display_type   35     0
#> 164          R/display_type.R          display_type   36     0
#> 165          R/display_type.R          display_type   37     0
#> 166          R/display_type.R          display_type   38     0
#> 167          R/display_type.R          display_type   39     0
#> 168          R/display_type.R          display_type   40     0
#> 169          R/display_type.R          display_type   44     0
#> 170          R/display_type.R          display_type   45     0
#> 171          R/display_type.R          display_type   46     0
#> 172          R/display_type.R          display_type   47     0
#> 173          R/display_type.R          display_type   48     0
#> 174          R/display_type.R          display_type   50     0
#> 175          R/display_type.R          display_type   51     0
#> 176          R/display_type.R          display_type   53     0
#> 177          R/display_type.R          display_type   54     0
#> 178          R/display_type.R          display_type   57     0
#> 179          R/display_type.R          display_type   58     0
#> 180          R/display_type.R          display_type   59     0
#> 217 R/extract_dataset_title.R extract_dataset_title   66     0
#> 218 R/extract_dataset_title.R extract_dataset_title   67     0
#> 219 R/extract_dataset_title.R extract_dataset_title   69     0
#> 220 R/extract_dataset_title.R extract_dataset_title   70     0
#> 221 R/extract_dataset_title.R extract_dataset_title   71     0
#> 222 R/extract_dataset_title.R extract_dataset_title   73     0
#> 223 R/extract_dataset_title.R extract_dataset_title   75     0
#> 224 R/extract_dataset_title.R extract_dataset_title   77     0
#> 225 R/extract_dataset_title.R extract_dataset_title   78     0
#> 226 R/extract_dataset_title.R extract_dataset_title   79     0
#> 227 R/extract_dataset_title.R extract_dataset_title   82     0
#> 228 R/extract_dataset_title.R extract_dataset_title   83     0
#> 229 R/extract_dataset_title.R extract_dataset_title   84     0
#> 230 R/extract_dataset_title.R extract_dataset_title   87     0
#> 232 R/extract_dataset_title.R extract_dataset_title   90     0
#> 233 R/extract_dataset_title.R extract_dataset_title   91     0
#> 294          R/inspect_plot.R          inspect_plot   34     0
#> 320          R/inspect_plot.R          inspect_plot   67     0
#> 321          R/inspect_plot.R          inspect_plot   68     0
#> 324          R/inspect_plot.R          inspect_plot   72     0
#> 325          R/inspect_plot.R          inspect_plot   73     0
#> 328          R/inspect_plot.R          inspect_plot   77     0
#> 329          R/inspect_plot.R          inspect_plot   78     0
#> 330          R/inspect_plot.R          inspect_plot   79     0
#> 331          R/inspect_plot.R          inspect_plot   81     0
#> 345          R/inspect_plot.R          inspect_plot  100     0
#> 355                R/launch.R                launch   44     0
#> 358                R/launch.R                launch   49     0
#> 375          R/load_tt_data.R             .load_zip   28     0
#> 391          R/load_tt_data.R             .fix_utf8   61     0
#> 406          R/load_tt_data.R          load_tt_data  116     0
#> 446          R/load_tt_data.R          load_tt_data  168     0
#> 532             R/mod_input.R          mod_input_ui   36     0
#> 533             R/mod_input.R          mod_input_ui   37     0
#> 534             R/mod_input.R          mod_input_ui   38     0
#> 535             R/mod_input.R          mod_input_ui   39     0
#> 552             R/mod_input.R      mod_input_server   77     0
#> 553             R/mod_input.R      mod_input_server   78     0
#> 554             R/mod_input.R      mod_input_server   79     0
#> 555             R/mod_input.R      mod_input_server   80     0
#> 556             R/mod_input.R      mod_input_server   81     0
#> 587              R/mod_list.R           mod_list_ui   23     0
#> 588              R/mod_list.R           mod_list_ui   24     0
#> 589              R/mod_list.R           mod_list_ui   25     0
#> 590              R/mod_list.R           mod_list_ui   27     0
#> 591              R/mod_list.R           mod_list_ui   28     0
#> 592              R/mod_list.R           mod_list_ui   29     0
#> 593              R/mod_list.R           mod_list_ui   30     0
#> 639              R/mod_plot.R       mod_plot_server   83     0
#> 640              R/mod_plot.R       mod_plot_server   84     0
#> 650              R/mod_plot.R       mod_plot_server   96     0
#> 651              R/mod_plot.R       mod_plot_server   97     0
#> 652              R/mod_plot.R       mod_plot_server   98     0
#> 671              R/mod_plot.R       mod_plot_server  124     0
#> 672              R/mod_plot.R       mod_plot_server  125     0
#> 673              R/mod_plot.R       mod_plot_server  126     0
#> 674              R/mod_plot.R       mod_plot_server  127     0
#> 675              R/mod_plot.R       mod_plot_server  128     0
#> 676              R/mod_plot.R       mod_plot_server  129     0
#> 678              R/mod_plot.R       mod_plot_server  134     0
#> 679              R/mod_plot.R       mod_plot_server  135     0
#> 680              R/mod_plot.R       mod_plot_server  136     0
#> 695              R/mod_plot.R       mod_plot_server  158     0
#> 696              R/mod_plot.R       mod_plot_server  159     0
#> 697              R/mod_plot.R       mod_plot_server  160     0
#> 698              R/mod_plot.R       mod_plot_server  161     0
#> 761           R/mod_summary.R    mod_summary_server   92     0
#> 800           R/test_logger.R           test_logger   15     0
#> 801           R/test_logger.R           test_logger   16     0
#> 802           R/test_logger.R           test_logger   17     0
#> 803           R/test_logger.R           test_logger   18     0
#> 804           R/test_logger.R           test_logger   19     0
#> 805           R/test_logger.R           test_logger   20     0
#> 806           R/test_logger.R           test_logger   21     0
#> 807           R/test_logger.R           test_logger   22     0
#> 808           R/test_logger.R           test_logger   23     0
#> 809           R/test_logger.R           test_logger   25     0
#> 810           R/test_logger.R           test_logger   26     0
#> 811           R/test_logger.R           test_logger   27     0
#> 812           R/test_logger.R           test_logger   28     0
#> 813   R/test_title_cleaning.R   test_title_cleaning   18     0
#> 814   R/test_title_cleaning.R   test_title_cleaning   19     0
#> 815   R/test_title_cleaning.R   test_title_cleaning   20     0
#> 816   R/test_title_cleaning.R   test_title_cleaning   21     0
#> 817   R/test_title_cleaning.R   test_title_cleaning   22     0
#> 818   R/test_title_cleaning.R   test_title_cleaning   23     0
#> 819   R/test_title_cleaning.R   test_title_cleaning   24     0
#> 820   R/test_title_cleaning.R   test_title_cleaning   25     0
#> 821   R/test_title_cleaning.R   test_title_cleaning   26     0
#> 822   R/test_title_cleaning.R   test_title_cleaning   27     0
#> 823   R/test_title_cleaning.R   test_title_cleaning   28     0
#> 824   R/test_title_cleaning.R   test_title_cleaning   29     0
#> 825   R/test_title_cleaning.R   test_title_cleaning   30     0
#> 826   R/test_title_cleaning.R   test_title_cleaning   31     0
#> 827   R/test_title_cleaning.R   test_title_cleaning   32     0
#> 828   R/test_title_cleaning.R   test_title_cleaning   33     0
#> 829   R/test_title_cleaning.R   test_title_cleaning   34     0
#> 830   R/test_title_cleaning.R   test_title_cleaning   35     0
#> 831   R/test_title_cleaning.R   test_title_cleaning   36     0
#> 832   R/test_title_cleaning.R   test_title_cleaning   37     0
#> 833   R/test_title_cleaning.R   test_title_cleaning   38     0
#> 834   R/test_title_cleaning.R   test_title_cleaning   41     0
#> 835   R/test_title_cleaning.R   test_title_cleaning   43     0
#> 836   R/test_title_cleaning.R   test_title_cleaning   44     0
#> 837   R/test_title_cleaning.R   test_title_cleaning   45     0
```

Write the coverage as a markdown table:

``` r

cat(covr::coverage_to_markdown(cov), sep = "\n")
```

| File                      | Coverage |
|:--------------------------|---------:|
| Total                     |   77.71% |
| R/app_server.R            |   83.67% |
| R/app_ui.R                |  100.00% |
| R/check_col_types.R       |   92.31% |
| R/check_ttd_cat_cols.R    |    0.00% |
| R/check_ttd_date_cols.R   |    0.00% |
| R/check_ttd_list_cols.R   |    0.00% |
| R/check_ttd_log_cols.R    |    0.00% |
| R/check_ttd_num_cols.R    |    0.00% |
| R/clean_title_string.R    |  100.00% |
| R/ctr.R                   |    0.00% |
| R/display_type.R          |    9.09% |
| R/download_tt_data.R      |  100.00% |
| R/extract_dataset_title.R |   50.00% |
| R/extract_file_names.R    |  100.00% |
| R/get_intersecting_cols.R |  100.00% |
| R/get_tt_title_meta.R     |  100.00% |
| R/has_min_cols.R          |  100.00% |
| R/inspect_plot.R          |   83.61% |
| R/launch.R                |   75.00% |
| R/load_tt_data.R          |   96.08% |
| R/logr_msg.R              |  100.00% |
| R/mod_download.R          |  100.00% |
| R/mod_input.R             |   86.36% |
| R/mod_list.R              |   69.57% |
| R/mod_plot.R              |   83.18% |
| R/mod_summary.R           |   98.68% |
| R/summarise_tt_data.R     |  100.00% |
| R/test_logger.R           |    0.00% |
| R/test_title_cleaning.R   |    0.00% |
| R/tstmp.R                 |  100.00% |
| R/ttd_length.R            |  100.00% |

Add branch coverage to see which branches of each `if` and
[`switch()`](https://rdrr.io/r/base/switch.html) the tests take:

``` r

options(covr.branch_coverage = TRUE)
cov <- covr::package_coverage("..")
```

``` r

knitr::kable(covr::tally_coverage(cov, by = "branch"), row.names = FALSE)
```

| filename | functions | line | column | branch | label | value |
|:---|:---|---:|---:|---:|:---|---:|
| R/check_col_types.R | check_col_types | 40 | 14 | 1 | num | 14 |
| R/check_col_types.R | check_col_types | 40 | 14 | 2 | cat | 13 |
| R/check_col_types.R | check_col_types | 40 | 14 | 3 | log | 13 |
| R/check_col_types.R | check_col_types | 40 | 14 | 4 | date | 1 |
| R/check_col_types.R | check_col_types | 40 | 14 | 5 | list | 0 |
| R/check_col_types.R | check_col_types | 40 | 14 | 6 |  | 0 |
| R/check_col_types.R | check_col_types | 51 | 18 | 1 | TRUE | 26 |
| R/check_col_types.R | check_col_types | 51 | 18 | 2 | FALSE | 20 |
| R/check_ttd_cat_cols.R | check_ttd_cat_cols | 14 | 3 | 1 | TRUE | 0 |
| R/check_ttd_cat_cols.R | check_ttd_cat_cols | 14 | 3 | 2 | FALSE | 0 |
| R/check_ttd_cat_cols.R | check_ttd_cat_cols | 19 | 5 | 1 | TRUE | 0 |
| R/check_ttd_cat_cols.R | check_ttd_cat_cols | 19 | 5 | 2 | FALSE | 0 |
| R/check_ttd_date_cols.R | check_ttd_date_cols | 14 | 3 | 1 | TRUE | 0 |
| R/check_ttd_date_cols.R | check_ttd_date_cols | 14 | 3 | 2 | FALSE | 0 |
| R/check_ttd_date_cols.R | check_ttd_date_cols | 24 | 5 | 1 | TRUE | 0 |
| R/check_ttd_date_cols.R | check_ttd_date_cols | 24 | 5 | 2 | FALSE | 0 |
| R/check_ttd_list_cols.R | check_ttd_list_cols | 14 | 3 | 1 | TRUE | 0 |
| R/check_ttd_list_cols.R | check_ttd_list_cols | 14 | 3 | 2 | FALSE | 0 |
| R/check_ttd_list_cols.R | check_ttd_list_cols | 19 | 5 | 1 | TRUE | 0 |
| R/check_ttd_list_cols.R | check_ttd_list_cols | 19 | 5 | 2 | FALSE | 0 |
| R/check_ttd_log_cols.R | check_ttd_log_cols | 14 | 3 | 1 | TRUE | 0 |
| R/check_ttd_log_cols.R | check_ttd_log_cols | 14 | 3 | 2 | FALSE | 0 |
| R/check_ttd_log_cols.R | check_ttd_log_cols | 19 | 5 | 1 | TRUE | 0 |
| R/check_ttd_log_cols.R | check_ttd_log_cols | 19 | 5 | 2 | FALSE | 0 |
| R/check_ttd_num_cols.R | check_ttd_num_cols | 14 | 3 | 1 | TRUE | 0 |
| R/check_ttd_num_cols.R | check_ttd_num_cols | 14 | 3 | 2 | FALSE | 0 |
| R/check_ttd_num_cols.R | check_ttd_num_cols | 19 | 5 | 1 | TRUE | 0 |
| R/check_ttd_num_cols.R | check_ttd_num_cols | 19 | 5 | 2 | FALSE | 0 |
| R/clean_title_string.R | clean_title_string | 21 | 3 | 1 | TRUE | 3 |
| R/clean_title_string.R | clean_title_string | 21 | 3 | 2 | FALSE | 13 |
| R/clean_title_string.R | clean_title_string | 56 | 3 | 1 | TRUE | 2 |
| R/clean_title_string.R | clean_title_string | 56 | 3 | 2 | FALSE | 11 |
| R/display_type.R | display_type | 14 | 3 | 1 | TRUE | 2 |
| R/display_type.R | display_type | 14 | 3 | 2 | FALSE | 0 |
| R/display_type.R | display_type | 19 | 3 | 1 | TRUE | 0 |
| R/display_type.R | display_type | 19 | 3 | 2 | FALSE | 0 |
| R/display_type.R | display_type | 20 | 5 | 1 | p | 0 |
| R/display_type.R | display_type | 20 | 5 | 2 | b | 0 |
| R/display_type.R | display_type | 20 | 5 | 3 | w | 0 |
| R/display_type.R | display_type | 20 | 5 | 4 | NULL | 0 |
| R/display_type.R | display_type | 20 | 5 | 5 |  | 0 |
| R/display_type.R | display_type | 32 | 10 | 1 | TRUE | 0 |
| R/display_type.R | display_type | 32 | 10 | 2 | FALSE | 0 |
| R/display_type.R | display_type | 36 | 7 | 1 | Darwin | 0 |
| R/display_type.R | display_type | 36 | 7 | 2 | Windows | 0 |
| R/display_type.R | display_type | 36 | 7 | 3 |  | 0 |
| R/display_type.R | display_type | 43 | 5 | 1 | p | 0 |
| R/display_type.R | display_type | 43 | 5 | 2 | b | 0 |
| R/display_type.R | display_type | 43 | 5 | 3 | w | 0 |
| R/display_type.R | display_type | 43 | 5 | 4 | NULL | 0 |
| R/display_type.R | display_type | 43 | 5 | 5 |  | 0 |
| R/download_tt_data.R | tt_download_filename | 28 | 3 | 1 | TRUE | 5 |
| R/download_tt_data.R | tt_download_filename | 28 | 3 | 2 | FALSE | 5 |
| R/download_tt_data.R | write_tt_download | 55 | 5 | 1 | csv | 9 |
| R/download_tt_data.R | write_tt_download | 55 | 5 | 2 | parquet | 6 |
| R/download_tt_data.R | write_tt_download | 55 | 5 | 3 |  | 0 |
| R/download_tt_data.R | write_tt_download | 62 | 3 | 1 | TRUE | 5 |
| R/download_tt_data.R | write_tt_download | 62 | 3 | 2 | FALSE | 5 |
| R/extract_dataset_title.R | extract_dataset_title | 42 | 3 | 1 | TRUE | 1 |
| R/extract_dataset_title.R | extract_dataset_title | 42 | 3 | 2 | FALSE | 2 |
| R/extract_dataset_title.R | extract_dataset_title | 50 | 7 | 1 | TRUE | 1 |
| R/extract_dataset_title.R | extract_dataset_title | 50 | 7 | 2 | FALSE | 1 |
| R/extract_dataset_title.R | extract_dataset_title | 57 | 7 | 1 | TRUE | 1 |
| R/extract_dataset_title.R | extract_dataset_title | 57 | 7 | 2 | FALSE | 0 |
| R/extract_dataset_title.R | extract_dataset_title | 77 | 7 | 1 | TRUE | 0 |
| R/extract_dataset_title.R | extract_dataset_title | 77 | 7 | 2 | FALSE | 0 |
| R/extract_file_names.R | extract_file_names | 14 | 3 | 1 | TRUE | 1 |
| R/extract_file_names.R | extract_file_names | 14 | 3 | 2 | FALSE | 2 |
| R/extract_file_names.R | extract_file_names | 20 | 3 | 1 | TRUE | 1 |
| R/extract_file_names.R | extract_file_names | 20 | 3 | 2 | FALSE | 1 |
| R/get_intersecting_cols.R | get_intersecting_cols | 18 | 3 | 1 | TRUE | 1 |
| R/get_intersecting_cols.R | get_intersecting_cols | 18 | 3 | 2 | FALSE | 1 |
| R/get_tt_title_meta.R | get_tt_title_meta | 24 | 3 | 1 | TRUE | 1 |
| R/get_tt_title_meta.R | get_tt_title_meta | 24 | 3 | 2 | FALSE | 2 |
| R/get_tt_title_meta.R | get_tt_title_meta | 31 | 3 | 1 | TRUE | 1 |
| R/get_tt_title_meta.R | get_tt_title_meta | 31 | 3 | 2 | FALSE | 1 |
| R/get_tt_title_meta.R | get_tt_title_meta | 49 | 5 | 1 | TRUE | 3 |
| R/get_tt_title_meta.R | get_tt_title_meta | 49 | 5 | 2 | FALSE | 5 |
| R/inspect_plot.R | inspect_plot | 34 | 5 | 1 | TRUE | 0 |
| R/inspect_plot.R | inspect_plot | 34 | 5 | 2 | FALSE | 13 |
| R/inspect_plot.R | inspect_plot | 36 | 5 | 1 | TRUE | 1 |
| R/inspect_plot.R | inspect_plot | 36 | 5 | 2 | FALSE | 12 |
| R/inspect_plot.R | inspect_plot | 66 | 9 | 1 | TRUE | 0 |
| R/inspect_plot.R | inspect_plot | 66 | 9 | 2 | FALSE | 12 |
| R/inspect_plot.R | inspect_plot | 71 | 13 | 1 | TRUE | 0 |
| R/inspect_plot.R | inspect_plot | 71 | 13 | 2 | FALSE | 12 |
| R/inspect_plot.R | inspect_plot | 75 | 13 | 1 | TRUE | 0 |
| R/inspect_plot.R | inspect_plot | 75 | 13 | 2 | FALSE | 12 |
| R/inspect_plot.R | inspect_plot | 83 | 13 | 1 | TRUE | 2 |
| R/inspect_plot.R | inspect_plot | 83 | 13 | 2 | FALSE | 10 |
| R/launch.R | launch | 43 | 3 | 1 | TRUE | 0 |
| R/launch.R | launch | 43 | 3 | 2 | FALSE | 1 |
| R/launch.R | launch | 48 | 3 | 1 | TRUE | 0 |
| R/launch.R | launch | 48 | 3 | 2 | FALSE | 1 |
| R/load_tt_data.R | .load_zip | 27 | 3 | 1 | TRUE | 1 |
| R/load_tt_data.R | .load_zip | 27 | 3 | 2 | FALSE | 2 |
| R/load_tt_data.R | .load_zip | 28 | 12 | 1 | TRUE | 0 |
| R/load_tt_data.R | .load_zip | 28 | 12 | 2 | FALSE | 2 |
| R/load_tt_data.R | .guess_encoding | 53 | 3 | 1 | TRUE | 1 |
| R/load_tt_data.R | .guess_encoding | 53 | 3 | 2 | FALSE | 2 |
| R/load_tt_data.R | .fix_utf8 | 61 | 3 | 1 | TRUE | 0 |
| R/load_tt_data.R | .fix_utf8 | 61 | 3 | 2 | FALSE | 16 |
| R/load_tt_data.R | .fix_utf8 | 64 | 5 | 1 | TRUE | 16 |
| R/load_tt_data.R | .fix_utf8 | 64 | 5 | 2 | FALSE | 14 |
| R/load_tt_data.R | .fix_utf8 | 66 | 7 | 1 | TRUE | 3 |
| R/load_tt_data.R | .fix_utf8 | 66 | 7 | 2 | FALSE | 13 |
| R/load_tt_data.R | load_tt_data | 115 | 3 | 1 | TRUE | 0 |
| R/load_tt_data.R | load_tt_data | 115 | 3 | 2 | FALSE | 17 |
| R/load_tt_data.R | load_tt_data | 121 | 3 | 1 | TRUE | 1 |
| R/load_tt_data.R | load_tt_data | 121 | 3 | 2 | FALSE | 16 |
| R/load_tt_data.R | load_tt_data | 149 | 7 | 1 | TRUE | 1 |
| R/load_tt_data.R | load_tt_data | 149 | 7 | 2 | FALSE | 16 |
| R/load_tt_data.R | load_tt_data | 161 | 9 | 1 | csv | 11 |
| R/load_tt_data.R | load_tt_data | 161 | 9 | 2 | csv.gz | 1 |
| R/load_tt_data.R | load_tt_data | 161 | 9 | 3 | tsv | 1 |
| R/load_tt_data.R | load_tt_data | 161 | 9 | 4 | xlsx | 1 |
| R/load_tt_data.R | load_tt_data | 161 | 9 | 5 | rds | 1 |
| R/load_tt_data.R | load_tt_data | 161 | 9 | 6 | zip | 1 |
| R/load_tt_data.R | load_tt_data | 161 | 9 | 7 |  | 0 |
| R/load_tt_data.R | load_tt_data | 172 | 7 | 1 | TRUE | 14 |
| R/load_tt_data.R | load_tt_data | 172 | 7 | 2 | FALSE | 2 |
| R/logr_msg.R | logr_msg | 59 | 3 | 1 | TRUE | 2 |
| R/logr_msg.R | logr_msg | 59 | 3 | 2 | FALSE | 195 |
| R/logr_msg.R | logr_msg | 62 | 5 | 1 | TRUE | 2 |
| R/logr_msg.R | logr_msg | 62 | 5 | 2 | FALSE | 0 |
| R/logr_msg.R | logr_msg | 66 | 5 | 1 | TRUE | 2 |
| R/logr_msg.R | logr_msg | 66 | 5 | 2 | FALSE | 0 |
| R/logr_msg.R | logr_msg | 75 | 3 | 1 | FATAL | 2 |
| R/logr_msg.R | logr_msg | 75 | 3 | 2 | ERROR | 9 |
| R/logr_msg.R | logr_msg | 75 | 3 | 3 | WARN | 3 |
| R/logr_msg.R | logr_msg | 75 | 3 | 4 | SUCCESS | 51 |
| R/logr_msg.R | logr_msg | 75 | 3 | 5 | DEBUG | 51 |
| R/logr_msg.R | logr_msg | 75 | 3 | 6 | TRACE | 1 |
| R/logr_msg.R | logr_msg | 75 | 3 | 7 |  | 80 |
| R/mod_download.R | mod_download_server | 57 | 7 | 1 | TRUE | 2 |
| R/mod_download.R | mod_download_server | 57 | 7 | 2 | FALSE | 4 |
| R/mod_input.R | mod_input_server | 70 | 7 | 1 | TRUE | 5 |
| R/mod_input.R | mod_input_server | 70 | 7 | 2 | FALSE | 4 |
| R/mod_input.R | mod_input_server | 76 | 11 | 1 | TRUE | 0 |
| R/mod_input.R | mod_input_server | 76 | 11 | 2 | FALSE | 3 |
| R/mod_plot.R | mod_plot_server | 66 | 14 | 1 | TRUE | 5 |
| R/mod_plot.R | mod_plot_server | 66 | 14 | 2 | FALSE | 1 |
| R/mod_plot.R | mod_plot_server | 76 | 7 | 1 | TRUE | 3 |
| R/mod_plot.R | mod_plot_server | 76 | 7 | 2 | FALSE | 5 |
| R/mod_plot.R | mod_plot_server | 82 | 9 | 1 | TRUE | 0 |
| R/mod_plot.R | mod_plot_server | 82 | 9 | 2 | FALSE | 5 |
| R/mod_summary.R | mod_summary_server | 64 | 9 | 1 | TRUE | 1 |
| R/mod_summary.R | mod_summary_server | 64 | 9 | 2 | FALSE | 5 |
| R/mod_summary.R | mod_summary_server | 65 | 40 | 1 | TRUE | 4 |
| R/mod_summary.R | mod_summary_server | 65 | 40 | 2 | FALSE | 2 |
| R/mod_summary.R | mod_summary_server | 74 | 7 | 1 | TRUE | 3 |
| R/mod_summary.R | mod_summary_server | 74 | 7 | 2 | FALSE | 7 |
| R/mod_summary.R | mod_summary_server | 84 | 7 | 1 | TRUE | 3 |
| R/mod_summary.R | mod_summary_server | 84 | 7 | 2 | FALSE | 7 |
| R/mod_summary.R | mod_summary_server | 92 | 15 | 1 | TRUE | 0 |
| R/mod_summary.R | mod_summary_server | 92 | 15 | 2 | FALSE | 9 |
| R/mod_summary.R | mod_summary_server | 93 | 20 | 1 | TRUE | 1 |
| R/mod_summary.R | mod_summary_server | 93 | 20 | 2 | FALSE | 8 |
| R/mod_summary.R | mod_summary_server | 102 | 7 | 1 | TRUE | 3 |
| R/mod_summary.R | mod_summary_server | 102 | 7 | 2 | FALSE | 7 |
| R/test_logger.R | test_logger | 15 | 3 | 1 | TRUE | 0 |
| R/test_logger.R | test_logger | 15 | 3 | 2 | FALSE | 0 |
| R/test_logger.R | test_logger | 18 | 10 | 1 | TRUE | 0 |
| R/test_logger.R | test_logger | 18 | 10 | 2 | FALSE | 0 |
| R/test_logger.R | test_logger | 21 | 10 | 1 | TRUE | 0 |
| R/test_logger.R | test_logger | 21 | 10 | 2 | FALSE | 0 |

[`vignette("code-complexity")`](https://mjfrigaard.github.io/ttdviewer/articles/code-complexity.md)
covers the size and complexity of the code.
