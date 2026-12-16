# RStudio internals used by display_type()
utils::globalVariables(c(
  ".rs.invokeShinyPaneViewer",
  ".rs.invokeShinyWindowExternal",
  ".rs.invokeShinyWindowViewer"
))

# all_tt_combined columns used with dplyr in load_tt_data()
utils::globalVariables(c("clean_title", "data_files", "data_type", "github_url"))
