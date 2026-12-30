# Usage: Rscript whole.R <lib>
#
# Compares the digits of whole numbers from the pillar in <lib> with the expression used before,
# and fails if they differ. Also says from where on sprintf() differs, which is not a failure.
a <- commandArgs(TRUE)
library(pillar, lib.loc = a[1])
stopifnot(normalizePath(dirname(getNamespaceInfo("pillar", "path"))) == normalizePath(a[1]))
old <- function(x) sub("^ +", "", format(x, scientific = FALSE))
new <- pillar:::format_whole
cat(R.version.string, R.version$platform, Sys.getlocale("LC_CTYPE"), "\n")

set.seed(1)
near <- outer(c(-1000:1000, -(2^(10:40)), 2^(10:40)), 2^c(50, 52, 53, 54, 60, 63, 64), "+")
x <- c(
  0:1000, 10^(0:308), 10^(1:15) - 1, 2^(0:1023), 2^(1:53) - 1, near[near >= 0],
  trunc(10^runif(200000, 0, log10(.Machine$double.xmax))),
  trunc(10^runif(200000, 0, 25)),
  trunc(signif(10^runif(50000, 0, 300), sample(1:15, 50000, TRUE))),
  .Machine$double.xmax, NA, NaN, Inf
)
x <- sort(unique(x), na.last = TRUE)

show <- function(label, expected, actual) {
  bad <- which(expected != actual)
  cat(sprintf("%s: %d of %d differ\n", label, length(bad), length(x)))
  if (length(bad)) {
    cat("  below 2^53:", sum(x[bad] < 2^53, na.rm = TRUE), " below 1e15:", sum(x[bad] < 1e15, na.rm = TRUE), "\n")
    for (i in unique(c(head(bad, 5), tail(bad, 2)))) {
      cat(sprintf("  %.17g\n    old %s\n    new %s\n", x[i], expected[i], actual[i]))
    }
  }
  length(bad)
}

fail <- 0
for (digits in c(1, 7, 15, 22)) {
  options(digits = digits)
  # In groups of similar size, and also one by one, because format() treats the vector as a whole
  expected <- unlist(lapply(split(x, seq_along(x) %/% 500), old), use.names = FALSE)
  show(paste("sprintf(), digits =", digits), expected, sprintf("%.0f", x))
  fail <- fail + show(paste("format_whole(), digits =", digits), expected, new(x))
}
some <- sample(length(x), 5000)
fail <- fail + sum(vapply(x[some], old, "") != new(x)[some])
i <- c(NA, 0L, 1L, .Machine$integer.max, sample.int(.Machine$integer.max, 1000))
fail <- fail + sum(old(i) != new(i))
cat("format_whole() differs in", fail, "\n")
cat("2^70:", old(2^70), sprintf("%.0f", 2^70), new(2^70), "\n")
if (fail) quit(status = 1)
