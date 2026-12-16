test_that("app_server dev output renders while data is still NULL", {
  local_mocked_bindings(load_tt_data = function(title) list(a.csv = data.frame(x = 1)))
  testServer(app_server, {
    expect_no_error(output$dev)
  })
})

test_that("app_server dev output shows the loaded data and title", {
  local_mocked_bindings(load_tt_data = function(title) list(a.csv = data.frame(x = 1)))
  testServer(app_server, {
    session$setInputs(`input-ds_title` = "Space Launches")
    session$flushReact()
    html <- output$dev$html
    expect_match(html, "a.csv", fixed = TRUE)
    expect_match(html, "Space Launches", fixed = TRUE)
  })
})

test_that("app_server logs a failed module setup and skips the dev output", {
  levels <- character(0)
  local_mocked_bindings(
    mod_summary_server = function(...) stop("summary broke"),
    logr_msg = function(message, level = "INFO", ...) levels <<- c(levels, level)
  )
  expect_no_error(testServer(app_server, {
    # dev output uses the module returns, so it is not defined (not broken)
    expect_error(output$dev, "hasn't been defined")
  }))
  expect_true("FATAL" %in% levels)
})
