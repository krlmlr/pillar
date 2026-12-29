# Usage: Rscript run.R <libs dir> <out dir> [rounds = 8] [regular expression for the cases]
#
# Compares pillar in <libs dir>/head with <libs dir>/base,
# and with <libs dir>/main if that exists, see install.R.
# Writes summary.md, raw.csv, and the output of the cases to <out dir>.
# Fails if a case or a process fails with head. Failures of the other refs are only reported.
args <- commandArgs(TRUE)
libs <- normalizePath(args[[1]])
dir.create(args[[2]], recursive = TRUE, showWarnings = FALSE)
out <- normalizePath(args[[2]])
rounds <- if (length(args) > 2) as.integer(args[[3]]) else 8L
only <- if (length(args) > 3) args[[4]] else ""
if (is.na(rounds) || rounds < 2) {
  stop("At least two rounds are needed")
}

self <- sub("^--file=", "", grep("^--file=", commandArgs(), value = TRUE))
measure <- file.path(dirname(normalizePath(self)), "measure.R")
refs <- c("base", "head", if (dir.exists(file.path(libs, "main"))) "main")

# A change is reported from this ratio on, if the interval excludes 1.
threshold <- 1.05

# Measure ------------------------------------------------------------------

write_outputs <- function(ref) {
  dir.create(file.path(out, ref))
  for (case in names(outputs[[ref]])) {
    file <- paste0(gsub("[^A-Za-z0-9]+", "-", case), ".txt")
    writeLines(outputs[[ref]][[case]], file.path(out, ref, file))
  }
}

raw <- NULL
outputs <- list()
crashed <- data.frame(ref = character(), text = character())
unlink(file.path(out, c("base", "head", "main")), recursive = TRUE)
unlink(file.path(out, c("raw.csv", "summary.md")))
for (round in seq_len(rounds)) {
  # The order alternates, so that no ref always runs first.
  for (ref in if (round %% 2) refs else rev(refs)) {
    message("Round ", round, ": ", ref)
    csv <- tempfile(fileext = ".csv")
    rds <- tempfile(fileext = ".rds")
    status <- system2(
      file.path(R.home("bin"), "Rscript"),
      shQuote(c(measure, file.path(libs, ref), csv, rds, only)),
      timeout = 300
    )
    if (status != 0 || !file.exists(rds)) {
      text <- sprintf("%s, round %d: %s", ref, round, status)
      crashed <- rbind(crashed, data.frame(ref = ref, text = text))
      next
    }
    part <- read.csv(csv, colClasses = c(error = "character"))
    raw <- rbind(raw, cbind(ref = ref, round = round, part))
    if (is.null(outputs[[ref]])) {
      outputs[[ref]] <- readRDS(rds)
      write_outputs(ref)
    }
  }
  # After each round, so that a run that is stopped leaves its data
  if (!is.null(raw)) {
    write.csv(raw, file.path(out, "raw.csv"), row.names = FALSE)
  }
}
if (is.null(raw)) {
  stop("No process finished")
}

# Compare ------------------------------------------------------------------

cases <- unique(raw$case)

# Time of a case in each round, NA where it was not measured.
# Disturbances only ever add time, so the lower quartile is steadier than the median.
by_round <- function(ref) {
  d <- raw[raw$ref == ref, ]
  index <- list(factor(d$case, cases), factor(d$round, seq_len(rounds)))
  matrix(
    tapply(d$ms, index, quantile, 0.25, names = FALSE, na.rm = TRUE),
    length(cases),
    dimnames = list(cases, NULL)
  )
}
ms <- sapply(refs, by_round, simplify = FALSE)

summarize <- function(log_ratio) {
  x <- log_ratio[!is.na(log_ratio)]
  k <- length(x)
  if (k < 2) {
    return(c(ratio = NA, low = NA, high = NA, min = NA, max = NA))
  }
  half <- qt(0.975, k - 1) * sd(x) / sqrt(k)
  exp(c(
    ratio = mean(x),
    low = mean(x) - half,
    high = mean(x) + half,
    min = min(x),
    max = max(x)
  ))
}

# The refs are paired by round, where the state of the machine is most alike.
# One row per case, and the geometric mean over the cases as an attribute.
compare_with <- function(ref) {
  log_ratio <- log(ms$head / ms[[ref]])
  result <- as.data.frame(t(apply(log_ratio, 1, summarize)))
  measured <- log_ratio[!is.na(result$ratio), , drop = FALSE]
  structure(result, total = summarize(colMeans(measured)))
}
result <- compare_with("base")
result_main <- if ("main" %in% refs) compare_with("main")

slower <- which(result$ratio > threshold & result$low > 1)
faster <- which(result$ratio < 1 / threshold & result$high < 1)

errors <- unique(raw[raw$error != "", c("ref", "case", "error")])
failed <- errors[errors$ref == "head", ]
new <- errors[errors$ref == "base" & !errors$case %in% failed$case, ]

# All cases that did not fail, if both refs finished at least once
comparable <- if (all(c("base", "head") %in% names(outputs))) {
  setdiff(cases, errors$case[errors$ref != "main"])
}
same <- vapply(
  comparable,
  function(case) identical(outputs$base[[case]], outputs$head[[case]]),
  NA
)
differs <- comparable[!same]

# Report -------------------------------------------------------------------

row_md <- function(...) paste0("| ", paste(..., sep = " | "), " |")

table_md <- function(i) {
  if (!length(i)) {
    return(NULL)
  }
  middle <- function(ref) {
    sprintf(
      "%.2f",
      apply(ms[[ref]][i, , drop = FALSE], 1, median, na.rm = TRUE)
    )
  }
  r <- result[i, ]
  columns <- list(
    "Case" = cases[i],
    "base ms" = middle("base"),
    "head ms" = middle("head"),
    "head / base" = sprintf("%.3f", r$ratio),
    "95% interval" = sprintf("%.3f to %.3f", r$low, r$high),
    "Range over rounds" = sprintf("%.3f to %.3f", r$min, r$max)
  )
  if (!is.null(result_main)) {
    m <- result_main[i, ]
    columns[["head / main"]] <- sprintf(
      "%.3f (%.3f to %.3f)",
      m$ratio,
      m$low,
      m$high
    )
  }
  c(
    do.call(row_md, as.list(names(columns))),
    do.call(row_md, as.list(c("---", rep("---:", length(columns) - 1)))),
    do.call(row_md, unname(columns)),
    ""
  )
}

section <- function(title, body) {
  if (length(body)) c(paste("###", title), "", body, "")
}

# Text from a case goes into a code block, with escape sequences made visible.
code_block <- function(x) {
  c("~~~~~~", gsub("\033", "\\e", x, fixed = TRUE), "~~~~~~", "")
}
error_md <- function(d) {
  if (nrow(d)) code_block(paste0(d$case, ": ", gsub("\n", " ", d$error)))
}

diff_md <- function(case, lines = 5L) {
  old <- as.character(outputs$base[[case]])
  new <- as.character(outputs$head[[case]])
  length(old) <- length(new) <- max(length(old), length(new))
  at <- which(is.na(old) | is.na(new) | old != new)
  shown <- at[seq_len(min(lines, length(at)))]
  c(
    sprintf("%s: %d of %d lines differ", case, length(at), length(old)),
    "",
    code_block(c(
      paste("-", old[shown])[!is.na(old[shown])],
      paste("+", new[shown])[!is.na(new[shown])]
    ))
  )
}

total_md <- function(ref, total) {
  sprintf(
    "- Geometric mean of head / %s: **%.3f** (%.3f to %.3f)",
    ref,
    total[["ratio"]],
    total[["low"]],
    total[["high"]]
  )
}

# With cases that were not measured with base, which have no ratio
rest <- setdiff(which(rowSums(!is.na(ms$head)) > 0), c(slower, faster))
versions <- vapply(
  c("cli", "rlang", "utf8", "vctrs"),
  function(package) paste(package, packageVersion(package)),
  ""
)
md <- c(
  total_md("base", attr(result, "total")),
  if (!is.null(result_main)) total_md("main", attr(result_main, "total")),
  sprintf(
    "- %d cases: %d slower, %d faster, %d with different output, %d failed, %d new",
    length(cases),
    length(slower),
    length(faster),
    length(differs),
    length(unique(failed$case)),
    length(unique(new$case))
  ),
  "",
  section(
    "Process did not finish (ref, round: status)",
    if (nrow(crashed)) paste("-", crashed$text)
  ),
  section("Failed", error_md(failed)),
  section("Slower", table_md(slower)),
  section("Faster", table_md(faster)),
  section("Different output", unlist(lapply(differs, diff_md))),
  section("New, does not run with base", error_md(new)),
  "<details><summary>Other cases, without a credible change or without a ratio</summary>",
  "",
  table_md(rest),
  "</details>",
  "",
  sprintf(
    "%d rounds with a fresh process per ref, ratios paired by round, 95%% t interval of the mean log ratio. A case counts as slower or faster if the interval of head / base excludes 1 and the ratio is beyond %.2f in either direction.",
    rounds,
    threshold
  ),
  "",
  paste(c(R.version.string, versions), collapse = ", ")
)
writeLines(md, file.path(out, "summary.md"))
writeLines(md)

if ("head" %in% crashed$ref || nrow(failed)) {
  stop("A case or a process failed with head", call. = FALSE)
}
