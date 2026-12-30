# Runs the unit tests for number formatting
install.packages(c("testthat", "pkgload", "withr", "tibble"), repos = "https://cloud.r-project.org")
testthat::test_local(".", filter = "decimal|scientific|numeric|integer|num", reporter = "summary")
