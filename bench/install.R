# Usage: Rscript install.R <libs dir> <label=commit>...
#
# Installs pillar at every commit into a library of its own, <libs dir>/<label>.
# Dependencies come from the default library and are the same for all.
# Those that are missing there are installed.
# Fails if one of the commits does not install, because there is nothing to compare then.
# Replaces the libraries of an earlier run, so pass all commits at once.
args <- commandArgs(TRUE)
dir.create(args[[1]], recursive = TRUE, showWarnings = FALSE)
libs <- normalizePath(args[[1]])

run <- function(command, ...) {
  if (system2(command, shQuote(c(...))) != 0) {
    stop(paste(c(command, ...), collapse = " "), " failed", call. = FALSE)
  }
}

# run.R compares with main if its library exists, so none may be left over.
unlink(file.path(libs, c("base", "head", "main")), recursive = TRUE)

for (ref in args[-1]) {
  label <- sub("=.*$", "", ref)
  commit <- sub("^[^=]*=", "", ref)
  lib <- file.path(libs, label)
  source <- tempfile("source")
  tar <- tempfile(fileext = ".tar")
  dir.create(lib, showWarnings = FALSE)
  run("git", "archive", "--output", tar, commit)
  utils::untar(tar, exdir = source)
  imports <- read.dcf(file.path(source, "DESCRIPTION"), "Imports")
  imports <- trimws(sub("[(].*", "", strsplit(imports, ",")[[1]]))
  # The cases use bit64.
  needed <- setdiff(c(imports, "bit64"), rownames(installed.packages()))
  if (length(needed)) {
    install.packages(needed)
  }
  run(
    file.path(R.home("bin"), "R"),
    "CMD",
    "INSTALL",
    "--no-docs",
    "--no-test-load",
    paste0("--library=", lib),
    source
  )
}
