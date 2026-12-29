# Usage: Rscript measure.R <lib> <out.rds> [regular expression for the cases]
#
# Times the cases in this process, with the version of pillar installed in <lib>.
# run.R starts it once per ref and round.
args <- commandArgs(TRUE)
lib <- normalizePath(args[[1]])
only <- if (length(args) > 2) args[[3]] else ""
library(pillar, lib.loc = lib)
stopifnot(dirname(getNamespaceInfo("pillar", "path")) == lib)

self <- sub("^--file=", "", grep("^--file=", commandArgs(), value = TRUE))
bench <- new.env()
source(file.path(dirname(self), "cases.R"), local = bench)

# Each case runs in two passes over all cases, some ten seconds apart,
# so that a short disturbance of the machine cannot hit all measurements of a case.
passes <- 2

# Seconds per case and pass, and seconds per batch.
# One batch is one measurement, and is long against the resolution of the timer.
budget <- 0.2
batch <- 0.05

elapsed <- function(run, times) {
  start <- Sys.time()
  for (i in seq_len(times)) {
    run()
  }
  as.numeric(Sys.time() - start, units = "secs")
}

measure <- function(run) {
  sink(nullfile())
  on.exit(sink())
  gc()
  # Warm up, and find the size of a batch
  times <- 1
  while ((spent <- elapsed(run, times)) < batch / 4) {
    times <- times * 2
  }
  times <- max(1, ceiling(times * batch / spent))
  vapply(
    seq_len(max(3, round(budget / max(batch, spent)))),
    function(i) elapsed(run, times) / times * 1000,
    0
  )
}

rows <- list()
outputs <- list()
run_case <- function(name, pass) {
  case <- bench$cases[[name]]
  tryCatch(
    {
      if (pass == 1) {
        outputs[[name]] <<- bench$case_output(case)
      }
      ms <- measure(bench$prepare_case(case))
      data.frame(case = name, pass = pass, ms = ms, error = "")
    },
    # `ms` tells that the case failed, because the message can be empty.
    error = function(e) {
      message <- conditionMessage(e)
      data.frame(case = name, pass = pass, ms = NA_real_, error = message)
    }
  )
}
for (pass in seq_len(passes)) {
  for (name in grep(only, names(bench$cases), value = TRUE)) {
    # case_output() records the warnings and messages.
    row <- suppressWarnings(suppressMessages(run_case(name, pass)))
    rows[[length(rows) + 1L]] <- row
  }
}
if (!length(rows)) {
  stop("No case matches ", only)
}
saveRDS(list(raw = do.call(rbind, rows), outputs = outputs), args[[2]])
