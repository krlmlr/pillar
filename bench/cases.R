# The benchmark cases, for any version of pillar that is already attached.
#
# Only exported functions and methods for base generics are used here,
# so that the cases run against any ref.
# The frames are plain data frames with the class "tbl", see README.md for the reason.

# Everything the output depends on is fixed here.
options(
  width = 80,
  digits = 7,
  OutDec = ".",
  cli.unicode = TRUE,
  cli.num_colors = 1L,
  # The default in an interactive session
  pillar.advice = TRUE
)
Sys.setenv(TZ = "UTC")

cases <- list()

# `data` is evaluated on first use, not here:
# a constructor that a ref does not have then only fails its own case.
# `run` gets the data, and either prints or returns something with a `format()` method.
case <- function(name, data, run, colors = 1L) {
  force(run)
  cases[[name]] <<- list(data = function() data, run = run, colors = colors)
}

# Sets the number of colors for a case, and returns a function without arguments that runs it.
prepare_case <- function(case) {
  options(cli.num_colors = case$colors)
  # pillar keeps the number of colors until the next tbl is formatted.
  format(tbl(x = 1))
  data <- case$data()
  run <- case$run
  function() run(data)
}

# Unlike `strsplit()` alone, this keeps empty strings and empty lines at the end.
split_lines <- function(x) {
  lines <- strsplit(paste0(x, rep("\n", length(x))), "\n", fixed = TRUE)
  as.character(unlist(lines))
}

# What a case prints or returns, and all warnings and messages on the way, as lines of text.
# Never `NULL`, also if there is nothing.
case_output <- function(case) {
  # Also show what is otherwise shown only once per session.
  old <- options(
    lifecycle_verbosity = "warning",
    rlib_warning_verbosity = "verbose",
    rlib_message_verbosity = "verbose"
  )
  on.exit(options(old))

  returned <- character()
  conditions <- character()
  record <- function(cnd, restart) {
    text <- paste0("<", class(cnd)[[1]], "> ", conditionMessage(cnd))
    conditions <<- c(conditions, sub("\n$", "", text))
    # A plain signal has no restart, and needs none.
    tryInvokeRestart(restart)
  }
  run <- function() {
    result <- withVisible(prepare_case(case)())
    if (result$visible) {
      returned <<- as.character(format(result$value))
    }
    invisible()
  }
  printed <- withCallingHandlers(
    utils::capture.output(run()),
    warning = function(cnd) record(cnd, "muffleWarning"),
    message = function(cnd) record(cnd, "muffleMessage")
  )
  split_lines(c(printed, returned, conditions))
}

# Fixtures -----------------------------------------------------------------

tbl <- function(..., .class = NULL) {
  x <- list(...)
  n <- if (length(x)) NROW(x[[1]]) else 0L
  structure(x, row.names = c(NA, -n), class = c(.class, "tbl", "data.frame"))
}

# All random numbers are drawn here and not in a case,
# so that a case has the same data whichever cases run before it.
set.seed(20260101)

with_na <- function(x, share = 0.05) {
  x[sample.int(length(x), ceiling(length(x) * share))] <- NA
  x
}

words <- function(n, min, max, from = letters) {
  size <- sample(min:max, n, replace = TRUE)
  vapply(
    size,
    function(size) paste(sample(from, size, replace = TRUE), collapse = ""),
    ""
  )
}

flights <- function(n) {
  start <- as.POSIXct("2013-01-01 05:00:00", tz = "UTC")
  carriers <- c("UA", "AA", "B6", "DL", "EV", "MQ", "US", "WN")
  tbl(
    year = rep(2013L, n),
    dep_time = with_na(sample(2359L, n, replace = TRUE)),
    dep_delay = with_na(round(rexp(n, 0.05) - 10)),
    carrier = sample(carriers, n, replace = TRUE),
    tailnum = with_na(paste0("N", sample(10000:99999, n, replace = TRUE))),
    origin = factor(sample(c("EWR", "JFK", "LGA"), n, replace = TRUE)),
    air_time = with_na(rnorm(n, 150, 90)),
    cancelled = with_na(runif(n) < 0.1),
    date = as.Date(start) + sample(0:364, n, replace = TRUE),
    time_hour = start + 3600 * sample(0:8759, n, replace = TRUE)
  )
}

flights_1k <- flights(1000)
flights_300k <- flights(300000)

wide <- rep(unclass(flights(50)), 15)
names(wide) <- paste0(names(wide), "_", rep(1:15, each = 10))
wide <- do.call(tbl, wide)

n <- 1000L
dbl <- rnorm(n, 0, 1000)
dbl_na <- with_na(dbl)
dbl_sci <- dbl * 10^sample(-20:20, n, replace = TRUE)
int <- sample.int(1e6L, n) - 500000L
lgl <- with_na(int > 0)
chr_short <- with_na(words(n, 1, 8))
chr_long <- with_na(words(n, 30, 120, c(letters, " ")))
chr_wide <- words(n, 2, 12, c("é", "ß", "日", "本", "語", "한", "國", "a", "b"))
date <- with_na(as.Date("2020-02-29") + sample.int(5000, n))
datetime <- with_na(as.POSIXct("2020-02-29", tz = "UTC") + runif(n, 0, 1e8))
lst <- rep(
  list(1:3, "a", NULL, list(1, "b"), mean, data.frame(a = 1:2), NA),
  length.out = n
)

long_names <- unclass(flights(20))
names(long_names) <- paste(
  "A long column name that has to be shortened,",
  names(long_names)
)
long_names <- do.call(tbl, long_names)

packed <- tbl(
  id = 1:20,
  no_matrix = matrix(integer(), 20, 0),
  no_df = data.frame(row.names = 1:20),
  array = array(int[1:80], c(20, 2, 2)),
  df = data.frame(a = dbl[1:20], b = chr_short[1:20]),
  matrix = matrix(dbl[1:60], 20, dimnames = list(NULL, c("x", "y", "z"))),
  nested = local({
    x <- data.frame(p = int[1:20])
    x$q <- data.frame(r = date[1:20], s = datetime[1:20])
    x
  })
)

# A frame that does not know its number of rows, as from a database
tbl_nrow.bench_lazy <- function(x, ...) NA_integer_
tbl_sum.bench_lazy <- function(x, ...) {
  c("Source" = "table<flights> [?? x 10]", "Groups" = "origin")
}
registerS3method("tbl_nrow", "bench_lazy", tbl_nrow.bench_lazy)
registerS3method("tbl_sum", "bench_lazy", tbl_sum.bench_lazy)
lazy <- structure(flights_1k, class = c("bench_lazy", class(flights_1k)))

lazy_list <- tbl(
  list = lst,
  as_is = I(rep(list(1:3, "a"), n / 2)),
  factor = factor(rep(c("one, two", "three"), n / 2)),
  matrix = matrix(dbl, n, 2),
  .class = "bench_lazy"
)

# The types that have code of their own and no case below, and row names
other_types <- tbl(
  ordered = factor(chr_short[1:20], ordered = TRUE),
  as_is = I(lst[1:20]),
  vctr = vctrs::new_vctr(dbl[1:20], class = "bench_vctr"),
  empty = vctrs::unspecified(20),
  class = structure(dbl[1:20], class = "bench_class"),
  quoted = c(" a", "", chr_short[1:18]),
  escaped = paste0(chr_short[1:20], "\n"),
  small = dbl[1:20] / 1e8,
  round = round(dbl[1:20]) * 1000,
  infinite = c(Inf, -Inf, NaN, dbl[1:17])
)
attr(other_types, "row.names") <- paste("row", 1:20)

focused <- structure(flights_1k, pillar_focus = "time_hour")

# Whole frames -------------------------------------------------------------

case("print: small", tbl(x = 1:3, y = letters[1:3]), print)
case("print: mixed", flights_1k, print)
case("print: mixed, colors", flights_1k, print, colors = 256L)
case("print: mixed, narrow", flights_1k, function(x) print(x, width = 40))
case("print: mixed, 100 rows", flights_1k, function(x) print(x, n = 100))
case("print: 300000 rows", flights_300k, print)
case("print: 150 columns", wide, print)
case("print: 150 columns, all columns", wide, function(x) print(x, width = Inf))
case("print: long names", long_names, print)
case("print: packed", packed, print)
case("print: unknown rows", lazy, print)
case("print: focus", focused, print)
case("format: other types", other_types, function(x) format(x, width = 160))
case("tbl_format_setup: mixed", flights_1k, tbl_format_setup)

case("glimpse: mixed", flights_1k, glimpse)
case("glimpse: 150 columns", wide, glimpse)
case("glimpse: list, colors", lazy_list, glimpse, colors = 256L)

# Single columns -----------------------------------------------------------

# As many values as a frame shows, to see what a column costs besides its values
case("pillar: dbl", dbl[1:20], function(x) format(pillar(x, title = "dbl")))
case("pillar: chr, narrow", chr_long[1:20], function(x) {
  format(pillar(x, title = "a long title", width = 15))
})

shaft <- function(x) {
  out <- pillar_shaft(x)
  format(out, width = attr(out, "width"))
}

case("shaft: dbl", dbl, shaft)
case("shaft: dbl, NA, colors", dbl_na, shaft, colors = 256L)
case("shaft: dbl, scientific", dbl_sci, shaft)
case("shaft: int", int, shaft)
case("shaft: lgl", lgl, shaft)
case("shaft: chr", chr_short, shaft)
case("shaft: chr, long, colors", chr_long, shaft, colors = 256L)
case("shaft: chr, not ASCII", chr_wide, shaft)
case("shaft: factor", factor(chr_short), shaft)
case("shaft: Date", date, shaft)
case("shaft: POSIXct", datetime, shaft)
case("shaft: difftime", as.difftime(dbl, units = "mins"), shaft)
case("shaft: list", lst, shaft)
case("shaft: list_of", vctrs::as_list_of(rep(list(1:3, 4L), n / 2)), shaft)
case("shaft: integer64", bit64::as.integer64(int) * 1e6, shaft)

case(
  "print: num() and char()",
  tbl(
    sigfig = num(dbl[1:20], sigfig = 5),
    digits = num(dbl[1:20], digits = 2, label = "CHF"),
    at_most = num(dbl[1:20], digits = -2),
    extra = num(1000 + dbl[1:20] / 1e4, extra_sigfig = TRUE),
    sci = num(dbl[1:20], notation = "sci"),
    eng = num(dbl[1:20], notation = "eng", fixed_exponent = -Inf),
    si = num(dbl[1:20] * 1e4, notation = "si"),
    percent = num(dbl[1:20] / 1e4, scale = 100, label = "%"),
    kilo = num(dbl[1:20], notation = "sci", fixed_exponent = 3),
    front = char(chr_long[1:20], shorten = "front"),
    mid = char(chr_long[1:20], shorten = "mid"),
    abbreviated = char(chr_long[1:20], shorten = "abbreviate")
  ),
  function(x) print(x, width = 200)
)
case(
  "num() and char(): vectors",
  list(num = num(dbl[1:20], digits = 2), char = char(chr_long[1:20])),
  function(x) {
    num <- c(-x$num, x$num * 1000, sum(x$num), 1, 2L)
    print(num[order(num)])
    print(set_num_opts(num, sigfig = 4))
    char <- c(x$char, "a")
    print(set_char_opts(char, shorten = "mid"))
  }
)
