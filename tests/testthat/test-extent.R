test_that("get_extent() counts columns of plain and colored ASCII", {
  expect_identical(get_extent(c("", "a", "a b~")), c(0L, 1L, 4L))
  expect_identical(
    get_extent(c(
      "\033[31mabc\033[39m",
      "\033[1m\033[38;5;246mde\033[39m\033[22m",
      "\033[mf"
    )),
    c(3L, 2L, 1L)
  )
})

test_that("get_extent() handles special strings next to plain ones", {
  x <- c(
    "abc",
    "\u904b\u6c23",
    NA,
    "\u001b[31m\u904b\u001b[39m",
    "\033[31mde\033[39m",
    "e\u0301",
    "\033]8;;https://example.com\033\\link\033]8;;\033\\",
    "a\033[2Kb",
    "a\tb"
  )
  expect_identical(get_extent(x), c(3L, 4L, 2L, 2L, 2L, 1L, 4L, 2L, 2L))
  expect_identical(
    get_extent(x),
    vapply(x, get_extent, integer(1), USE.NAMES = FALSE)
  )
})

test_that("get_extent() does not see sequences that appear when colors are removed", {
  x <- "\033[\033[31m31mab"
  expect_identical(get_extent(x), cli::utf8_nchar(cli::ansi_strip(x), "width"))
})

test_that("get_extent() gives the same result for long vectors", {
  x <- c("abc", "\u001b[31mde\u001b[39m", "\u001b[31m\u904b\u001b[39m", NA)
  expect_identical(get_extent(rep(x, 50)), rep(get_extent(x), 50))
})

test_that("get_extent() handles other encodings", {
  # Literal, because paste0() translates to the native encoding
  x <- c("abc", "\xe9t\xe9", "\033[31m\xe9t\xe9\033[39m")
  Encoding(x) <- "latin1"
  expect_identical(get_extent(x), c(3L, 3L, 3L))
})

test_that("get_extent() keeps the encoding of colored strings in a C locale", {
  latin1 <- "\033[31m\xe9t\xe9\033[39m"
  Encoding(latin1) <- "latin1"
  x <- c(latin1, "\u001b[31m\u904b\u001b[39m")

  withr::local_locale(LC_CTYPE = "C")
  expect_identical(get_extent(x), c(3L, 2L))
})

test_that("get_extent() does not count control characters as plain", {
  expect_identical(get_extent(c("a\x7fb", "a\x01b", "a\nb")), c(2L, 2L, 2L))
  # Each alone, one is enough to look closer at the entire vector
  expect_identical(get_extent("a\x7fb"), 2L)
  expect_identical(get_extent("a\x01b"), 2L)
  expect_identical(get_extent("a\nb"), 2L)
  expect_identical(get_extent("\033[31ma\x7fb\033[39m"), 2L)
})

test_that("get_extent() fails for invalid strings without a warning", {
  x <- "a\xffb"
  Encoding(x) <- "UTF-8"
  expect_warning(expect_error(get_extent(x), "UTF-8"), NA)
})

test_that("get_extent() counts two columns for NA", {
  expect_identical(get_extent(NA), 2L)
  expect_identical(get_extent(c("a", NA)), c(1L, 2L))
  expect_identical(get_extent(c("\u904b", NA)), c(2L, 2L))
})

test_that("get_extent() returns a bare integer vector", {
  expect_identical(get_extent(c(a = "x", b = "\u904b")), c(1L, 2L))
  expect_identical(get_extent(matrix(c("a", "bc"), nrow = 1)), 1:2)
  expect_identical(get_extent(structure(c("a", "\u904b"), class = "foo")), 1:2)
})

test_that("get_extent() accepts input that is not character", {
  expect_identical(get_extent(NULL), integer())
  expect_identical(get_extent(character()), integer())
  expect_identical(get_extent(factor(c("bbb", "a"))), c(3L, 1L))
  expect_identical(get_extent(c(a = 1.5, b = 10)), c(3L, 2L))
})

test_that("get_max_extent() works", {
  expect_identical(get_max_extent(c("abc", "\u904b\u6c23")), 4L)
  expect_identical(get_max_extent(character()), 0L)
})

test_that("format_title() pads titles that are shortened together", {
  expect_identical(
    format_title(c("a", "abcdefghij"), 5, footnote = FALSE),
    c("a    ", paste0("abcd", get_ellipsis()))
  )
})

test_that("align() pads to the display width", {
  x <- c("abc", "\u904b", "\033[31ma\033[39m", NA)
  expect_identical(align(x), c("abc", "\u904b ", "\033[31ma\033[39m  ", "NA "))
  expect_identical(
    align(x, align = "right"),
    c("abc", " \u904b", "  \033[31ma\033[39m", " NA")
  )
})

test_that("align() leaves strings that are too wide alone", {
  expect_identical(align(c("abc", "d"), width = 2), c("abc", "d "))
})

test_that("align() matches its `align` argument", {
  expect_identical(align("a", width = 2, align = "r"), " a")
  expect_identical(align("a", width = 2, align = NULL), "a ")
  expect_error(align("a", align = "center"), "should be one of")
})
