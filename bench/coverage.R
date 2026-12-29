# Usage: Rscript coverage.R [out file]
#
# Measures with covr how much of R/ the benchmark cases run, in the checkout that holds this file.
# With an argument, also writes the result and the lines that are not covered to that file.
args <- commandArgs(TRUE)
self <- sub("^--file=", "", grep("^--file=", commandArgs(), value = TRUE))
dir <- dirname(normalizePath(self))

code <- sprintf(
  '
  library(pillar)
  bench <- new.env()
  source("%s", local = bench)
  for (case in bench$cases) bench$case_output(bench$prepare_case(case))
  ',
  file.path(dir, "cases.R")
)
coverage <- covr::package_coverage(dirname(dir), type = "none", code = code)

files <- covr::coverage_to_list(coverage)
report <- c(
  sprintf("%6.1f %%  overall", files$totalcoverage),
  sprintf("%6.1f %%  %s", files$filecoverage, names(files$filecoverage))
)
writeLines(report)

if (length(args)) {
  zero <- covr::zero_coverage(coverage)
  lines <- unique(zero[c("filename", "functions", "line")])
  lines <- aggregate(line ~ filename + functions, lines, paste, collapse = " ")
  missed <- sprintf("%s %s(): %s", lines$filename, lines$functions, lines$line)
  writeLines(c(report, "", "Lines not covered", "", sort(missed)), args[[1]])
}
