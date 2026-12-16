test_that("every listed TidyTuesday file is in all_tt_combined", {
  urls <- tt_github_urls[!is.na(tt_github_urls$data_files), ]
  listed <- unique(paste(urls$year, urls$week, urls$data_files))
  have <- unique(paste(all_tt_combined$year, all_tt_combined$week, all_tt_combined$data_files))
  expect_equal(setdiff(listed, have), character(0))
})

test_that("every file in all_tt_combined has a title and a GitHub URL", {
  files <- all_tt_combined[!is.na(all_tt_combined$data_files), ]
  expect_false(anyNA(files$title))
  expect_false(anyNA(files$github_url))
})

test_that("all_tt_combined includes the 2026-12-15 release (week 50)", {
  expect_true(any(all_tt_combined$date == as.Date("2026-12-15"), na.rm = TRUE))
  expect_true("productions.csv" %in% all_tt_combined$data_files)
})

test_that("each title maps to one TidyTuesday week", {
  files <- unique(all_tt_combined[!is.na(all_tt_combined$data_files), c("title", "year", "week")])
  expect_false(any(duplicated(files$title)))
})

test_that("titles that ran in several weeks are split by year", {
  expect_true(all(c("Olympic Medals (2021)", "Olympic Medals (2024)") %in% all_tt_combined$title))
  expect_false("Olympic Medals" %in% all_tt_combined$title)
})
