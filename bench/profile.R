# Usage: Rscript profile.R <out dir> [regular expression for the cases] [lib]
#
# Profiles the cases with the installed pillar, from [lib] if given,
# and writes one text file per case to <out dir>.
args <- commandArgs(TRUE)
out <- args[[1]]
only <- if (length(args) > 1) args[[2]] else ""
lib <- if (length(args) > 2) normalizePath(args[[3]])
library(pillar, lib.loc = lib)
stopifnot(is.null(lib) || dirname(getNamespaceInfo("pillar", "path")) == lib)
dir.create(out, recursive = TRUE, showWarnings = FALSE)

self <- sub("^--file=", "", grep("^--file=", commandArgs(), value = TRUE))
bench <- new.env()
source(file.path(dirname(self), "cases.R"), local = bench)

seconds <- 6 # per case
interval <- 0.01 # the shortest that Linux allows

# A profile has function names only, so a name counts for the first package that defines it:
# pillar, then the packages that come with R, then the dependencies.
packages <- c("pillar", "cli", "vctrs", "rlang", "utf8", "glue", "bit64")
with_r <- unlist(lapply(c("base", "methods", "stats", "utils"), function(p) {
  ls(asNamespace(p), all.names = TRUE)
}))
owned <- lapply(packages, function(p) ls(asNamespace(p), all.names = TRUE))
owner <- function(f) {
  plain <- sub("^.*::", "", f)
  found <- rep("base", length(f))
  for (i in rev(seq_along(packages))) {
    mine <- plain %in% owned[[i]] & (i == 1 | !plain %in% with_r)
    found[mine] <- packages[[i]]
  }
  prefixed <- grepl("::", f, fixed = TRUE)
  found[prefixed] <- sub(":::?.*$", "", f[prefixed])
  found
}

# The calls on the stack in each sample, innermost first
read_stacks <- function(file) {
  lines <- readLines(file, warn = FALSE)[-1]
  stacks <- strsplit(sub('^"', "", sub('" *$', "", lines)), '" "', fixed = TRUE)
  # What encloses the case itself is of no interest.
  lapply(stacks, function(x) {
    x[seq_len(max(0, match("bench_run", x, length(x) + 1L) - 1L))]
  })
}

top <- function(title, x, total, n = 25) {
  x <- sort(x, decreasing = TRUE)
  x <- x[seq_len(min(n, length(x)))]
  c(title, sprintf("%6.1f %%  %s", 100 * x / total, names(x)), "")
}
count <- function(x) {
  x <- table(unlist(x))
  setNames(as.numeric(x), names(x))
}

for (name in grep(only, names(bench$cases), value = TRUE)) {
  bench_run <- bench$prepare_case(bench$cases[[name]])
  file <- tempfile()
  sink(nullfile())
  times <- 0
  start <- proc.time()[["elapsed"]]
  Rprof(file, interval = interval)
  while ((spent <- proc.time()[["elapsed"]] - start) < seconds) {
    bench_run()
    times <- times + 1
  }
  Rprof(NULL)
  sink()

  stacks <- read_stacks(file)
  stacks <- stacks[lengths(stacks) > 0]
  total <- length(stacks)
  by <- lapply(stacks, owner)

  # Base functions count for the function of a package that calls them.
  first <- function(x, own, which) x[which(own %in% which)[1]]
  package <- mapply(first, by, by, list(packages))
  package[is.na(package)] <- "base"
  innermost <- mapply(first, stacks, by, "pillar")
  # The function of a dependency that pillar calls
  entry <- mapply(
    function(x, own) {
      last <- which(own == "pillar")[1] - 1
      i <- which(own[seq_len(max(0, last, na.rm = TRUE))] %in% packages)
      if (length(i)) paste0(own[max(i)], "::", sub("^.*::", "", x[max(i)]))
    },
    stacks,
    by
  )
  functions <- mapply(function(x, own) unique(x[own == "pillar"]), stacks, by)

  text <- c(
    name,
    sprintf("%.2f ms per run, %d samples", 1000 * spent / times, total),
    "",
    top("Package, with the base functions it calls", count(package), total),
    top("Total time, functions of pillar", count(functions), total),
    top(
      "Own time, functions of pillar, with what they call outside of pillar",
      count(innermost),
      total
    ),
    top(
      "Total time, functions of dependencies called by pillar",
      count(entry),
      total
    ),
    top("Total time, all functions", count(lapply(stacks, unique)), total, 40),
    top("Self time, all functions", count(lapply(stacks, `[`, 1)), total)
  )
  file <- paste0(gsub("[^A-Za-z0-9]+", "-", name), ".txt")
  writeLines(text, file.path(out, file))
  message(name)
}
