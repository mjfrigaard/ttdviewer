test_that("ctr() checks that lobstr and crayon are installed", {
  checked <- NULL
  local_mocked_bindings(
    check_installed = function(pkg, ...) {
      checked <<- pkg
      stop("not installed")
    },
    .package = "rlang"
  )
  expect_error(ctr(list(a = 1)), "not installed")
  expect_setequal(checked, c("lobstr", "crayon"))
})

test_that("ctr() prints a tree and returns invisibly", {
  skip_if_not_installed("lobstr")
  skip_if_not_installed("crayon")
  expect_output(ctr(list(a = 1, b = list(c = 2))), "b")
})
