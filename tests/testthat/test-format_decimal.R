split_decimal_3 <- function(x, sigfig = 3, ...) {
  split_decimal(x, sigfig = sigfig, ...)
}

test_that("compute_rhs_digits() works", {
  x <- c(NA, NaN, Inf, 0, 1, 100, 1e10, 0.001, 1e-14)
  expect_equal(
    compute_rhs_digits(x, 3),
    c(0, 0, 0, 0, 0, 0, 0, 3, 14)
  )
  expect_equal(
    compute_rhs_digits(x + 1e-8, 3),
    c(0, 0, 0, 8, 2, 0, 0, 5, 10)
  )
  expect_equal(
    compute_rhs_digits(x, 7),
    c(0, 0, 0, 0, 0, 0, 0, 3, 14)
  )
  expect_equal(
    compute_rhs_digits(x, 7 + 1e-8),
    c(0, 0, 0, 0, 6, 4, 0, 9, 20)
  )
})

test_that("compute_exp_display() returns NA if not relevant", {
  x <- c(NA, NaN, Inf, 0, 1, 100, 0.001)
  expect_equal(compute_exp_display(x, 6), c(NA, NA, NA, NA, 0, 2, -3))
})

test_that("compute_exp() returns NA if not relevant", {
  x <- c(NA, NaN, Inf, 0, 1, 100, 0.001)
  expect_equal(compute_exp(x, 6), c(NA, NA, NA, NA, 0, 2, -3))
})

test_that("compute_exp_display() respects significant digits (#174)", {
  x <- c(0.9, 0.99, 0.999, 0.99949, 0.9995, 0.99951, 0.9999, 0.99999, 0.999999)
  expect_equal(compute_exp_display(x, 3), c(-1, -1, -1, -1, 0, 0, 0, 0, 0))
})

test_that("compute_exp() respects significant digits for rhs computation (#1648)", {
  x <- c(0.9, 0.99, 0.999, 0.99949, 0.9995, 0.99951, 0.9999, 0.99999, 0.999999)
  expect_equal(compute_exp(x, 3), c(-1, -1, -1, -1, -1, -1, -1, -1, -1))
})

test_that("scientific notation handles rounding edge cases correctly", {
  # 9.995 with 4 sigfig -> 9.99, should be displayed as 9.999e0, not 10.0e0
  f <- split_decimal(9.995, sigfig = 4, sci_mod = 1)
  expect_equal(f$exp, 0) # Should be 0 for 9.99e0 display

  # 9.9995 with 4 sigfig -> 10.0, should be displayed as 1.00e1
  f2 <- split_decimal(9.9995, sigfig = 4, sci_mod = 1)
  expect_equal(f2$exp, 1) # Should be 1 for 1.00e1 display
})

test_that("special values appear in LHS", {
  x <- c(NA, NaN, Inf)
  f <- split_decimal_3(x)

  expect_equal(format_lhs(f), format(x, trim = TRUE))
})

test_that("all-positive values get nothing in neg", {
  f <- split_decimal_3(c(0, Inf))
  expect_equal(format_neg(f), c("", ""))
})

test_that("negative values get - in neg", {
  f <- split_decimal_3(c(-Inf, Inf))
  expect_equal(format_neg(f), c("-", ""))
})

test_that("trailing zeros removed if whole decimal fraction", {
  f <- split_decimal_3(c(1.5, 0.5))
  expect_equal(format_lhs(f), c("1", "0"))
  expect_equal(format_rhs(f), c("5", "5"))
})

test_that("trailing zeros pad to sigfigs if data not shown", {
  f <- split_decimal_3(c(1.5, 0.5) + 1e-6)
  expect_equal(format_lhs(f), c("1", "0"))
  expect_equal(format_rhs(f), c("50 ", "500"))
})

test_that("sigfigs split between lhs and rhs", {
  x <- c(1.43, 10.43, 100.43)
  f <- split_decimal_3(x)

  expect_equal(format_lhs(f), as.character(trunc(x)))
  expect_equal(format_rhs(f), c("43", "4 ", "  "))
})

test_that("leading 0 added to rhs", {
  f <- split_decimal_3(1.01)

  expect_equal(format_lhs(f), "1")
  expect_equal(format_rhs(f), "01")
})

test_that("values rounded up as expect", {
  f <- split_decimal_3(c(18.9, 18.99))

  expect_equal(format_lhs(f), c("18", "19"))
  expect_equal(format_rhs(f), c("9", "0"))
})

test_that("values on LHS not rounded", {
  f <- format_lhs(split_decimal(123456, 3))
  expect_equal(f, "123456")
})

test_that("corner cases", {
  expect_equal(format_lhs(split_decimal_3(numeric())), character())
})

test_that("within_tolerance() handles equal, close, distant and missing values", {
  x <- c(0, 1, Inf, 1, 1, 1, NA)
  y <- c(0, 1, Inf, 1 + .Machine$double.eps, 1 + 1e-10, 100, 1)
  expect_equal(
    within_tolerance(x, y),
    c(TRUE, TRUE, TRUE, TRUE, FALSE, FALSE, FALSE)
  )
  expect_equal(within_tolerance(numeric(), numeric()), logical())
})

test_that("large whole numbers have all digits and no padding", {
  expect_equal(format_whole(c(1, NA, 2^53)), c("1", "NA", "9007199254740992"))
  # The digits beyond the precision depend on the platform
  expect_equal(format_whole(2^70), format(2^70, scientific = FALSE))
  expect_equal(format_whole(numeric()), character())

  skip_if_not_installed("bit64")
  expect_equal(
    format_whole(bit64::as.integer64(c("1", NA, "9007199254740993"))),
    c("1", "NA", "9007199254740993")
  )
})

test_that("every other group of three digits is underlined, digit by digit", {
  withr::defer(num_colors(forget = TRUE))
  withr::local_options(cli.num_colors = 16L)
  num_colors(forget = TRUE)

  u <- function(x) {
    gsub("<(.)>", "\033[4m\\1\033[24m", x)
  }
  expect_equal(
    underline_3(c("", "123", "1234", "12345678"), 0),
    u(c("", "123", "123<4>", "123<4><5><6>78"))
  )
  # After leading zeros
  expect_equal(
    underline_3(rep("12345", 6), 1:6),
    u(c("12<3><4><5>", "1<2><3><4>5", "<1><2><3>45", "<1><2>345", "<1>234<5>", "123<4><5>"))
  )
  # Before the decimal point
  expect_equal(
    underline_3(c("1", "1234", "12345678", "12"), c(0, -3, -7, -4)),
    u(c("1", "<1>234", "12<3><4><5>678", "<1><2>"))
  )
  expect_equal(underline_3(character(), numeric()), character())

  # Groups before the decimal point count from there, across the significant digits
  x <- split_decimal(c(12, 123456, 1234567), sigfig = 2)
  expect_equal(format_lhs(x), u(c("12", "<1><2><3>456", "1<2><3><4>567")))
})

test_that("digits after leading zeros are underlined by their position", {
  withr::defer(num_colors(forget = TRUE))
  withr::local_options(cli.num_colors = 16L)
  num_colors(forget = TRUE)

  u <- function(x) {
    gsub("<(.)>", "\033[4m\\1\033[24m", x)
  }
  x <- split_decimal(0.00123456, sigfig = 6)
  expect_equal(format_rhs(x), u("001<2><3><4>56"))
})

test_that("style_num() agrees with ifelse()", {
  withr::defer(num_colors(forget = TRUE))

  cases <- expand.grid(
    x = c("123", "", NA),
    negative = c(TRUE, FALSE, NA),
    significant = c(TRUE, FALSE, NA),
    stringsAsFactors = FALSE
  )
  options <- expand.grid(
    cli.num_colors = c(1L, 16L, 256L),
    pillar.neg = c(TRUE, FALSE),
    pillar.subtle = c(TRUE, FALSE),
    pillar.subtle_num = c(TRUE, FALSE)
  )

  for (i in seq_len(nrow(options))) {
    withr::local_options(as.list(options[i, ]))
    num_colors(forget = TRUE)

    x <- cases$x
    neg <- ifelse(cases$negative, style_neg(x), x)
    info <- paste(names(options), options[i, ], collapse = ", ")

    expect_identical(
      style_num(x, cases$negative, cases$significant),
      ifelse(cases$significant, neg, style_subtle_num(x, cases$negative)),
      info = info
    )
    expect_identical(style_num(x, cases$negative), neg, info = info)
  }
})

test_that("style_num() agrees with ifelse() for unusual input", {
  withr::defer(num_colors(forget = TRUE))
  withr::local_options(cli.num_colors = 16L)
  num_colors(forget = TRUE)

  expect_agrees <- function(x, negative, significant) {
    expect_identical(
      style_num(x, negative, significant),
      ifelse(significant, ifelse(negative, style_neg(x), x), style_subtle_num(x, negative))
    )
  }

  for (subtle_num in c(TRUE, FALSE)) {
    withr::local_options(pillar.subtle_num = subtle_num)

    # Different lengths
    expect_agrees("7", c(TRUE, FALSE), TRUE)
    expect_agrees(c("1", "2"), TRUE, c(TRUE, TRUE))
    expect_agrees(c("1", "2", "3"), c(TRUE, FALSE, TRUE), TRUE)
    # Not text
    expect_agrees(c(-1.5, 2), c(TRUE, FALSE), c(TRUE, FALSE))
    expect_agrees(factor(c("a", "b")), c(TRUE, FALSE), c(TRUE, TRUE))
    # Nothing to style
    expect_agrees(character(), logical(), logical())
    expect_agrees(c("1", "2"), c(NA, NA), c(TRUE, TRUE))
    expect_agrees(c("1", "2"), c(TRUE, FALSE), c(NA, NA))
    expect_agrees(c("1", "2"), c(NA, FALSE), c(TRUE, NA))
    # Names come from the last argument
    expect_agrees(c(a = "1", b = "2"), c(TRUE, FALSE), c(c = TRUE, d = FALSE))
  }

  # Empty columns may have a value that warns
  expect_identical(style_num(stop("Not evaluated"), logical(), logical()), logical())
})

test_that("digits are styled by sign, significance and position", {
  withr::defer(num_colors(forget = TRUE))
  withr::local_options(cli.num_colors = 16L, pillar.subtle_num = TRUE)
  num_colors(forget = TRUE)

  x <- split_decimal(c(-0.012, 0.5, 1234, -56, NA), sigfig = 2)
  expect_equal(
    format_lhs(x),
    c(
      paste0("-", style_subtle_num("0", TRUE)),
      style_subtle_num("0", FALSE),
      paste0(crayon_underline("1"), "2", style_subtle_num("34", FALSE)),
      paste0("-", style_neg("56")),
      style_na("NA")
    )
  )
  expect_equal(
    format_rhs(x),
    c(paste0(style_subtle_num("0", TRUE), style_neg("12")), "5  ", "   ", "   ", "   ")
  )
})

test_that("digits are not styled without colors", {
  withr::defer(num_colors(forget = TRUE))
  withr::local_options(cli.num_colors = 1L)
  num_colors(forget = TRUE)

  x <- split_decimal(c(-1234567, 0.00123), sigfig = 3)
  expect_equal(format_lhs(x), c("-1234567", "0"))
  expect_equal(format_rhs(x), c("     ", "00123"))
})

test_that("the computed width of a formatted number is the width of its text", {
  withr::defer(num_colors(forget = TRUE))

  x <- c(NA, -Inf, 0, -123456.789, 1e-5)
  xs <- list(x, abs(x), x[1:3], NA_real_, c(1e-300, 1e300), c(9.9995, 99999))
  args <- list(
    list(sigfig = 3),
    list(sigfig = 3, sci_mod = 1),
    list(sigfig = 3, sci_mod = 3),
    list(sigfig = 3, sci_mod = 1, fixed_exponent = -Inf),
    list(sigfig = 3, digits = 2),
    list(sigfig = 3, digits = -2)
  )

  for (colors in c(1L, 256L)) {
    withr::local_options(cli.num_colors = colors)
    num_colors(forget = TRUE)

    for (x in xs) {
      for (arg in args) {
        fmt <- do.call(split_decimal, c(list(x), arg))
        expect_equal(get_width(fmt), get_max_extent(assemble_decimal(fmt)))
      }
    }
  }
})

test_that("output test", {
  expect_snapshot({
    pillar(add_special((10^(-3:4)) * c(-1, 1)))
    pillar(add_special(1.23456 * 10^(-3:3)))
  })
  withr::with_options(
    list(pillar.sigfig = 5),
    expect_snapshot({
      pillar(add_special((10^(c(-2:4, 0L))) * c(-1, 1)))
    })
  )
  withr::with_options(
    list(pillar.sigfig = 7),
    expect_snapshot({
      pillar(add_special((10^(0:-5)) * c(-1, 1)), width = 20)
    })
  )
  expect_snapshot({
    pillar(add_special((10^(4:-4)) + 1e-6), width = 20)
  })
})

expect_decimal_width <- function(x) {
  get_formatted_width <- function(x) {
    get_max_extent(assemble_decimal(x))
  }

  expect_equal(
    get_formatted_width(split_decimal(!!x, 3)),
    !!get_width(split_decimal(x, 3))
  )
}

test_that("width computation", {
  expect_decimal_width(c(1, 10, 100))
  expect_decimal_width(c(0, NA))
  expect_decimal_width(c(1, NaN))
  expect_decimal_width(c(-12, 3))
  expect_decimal_width(c(-1, 23))
  expect_decimal_width(c(1.01, 10.1))
  expect_decimal_width(c(1.01, -10.1))
  expect_decimal_width(c(NA_integer_, NA_integer_))
  expect_decimal_width(c(1.234, 1.2345))
  expect_decimal_width(c(1.2, -Inf))
  expect_decimal_width(c(1, Inf))
})

test_that("9.99...95 (tidyverse/tibble#1648)", {
  # Declaring the constants inside expect_snapshot() perturbs the input
  x <- c(
    0x1.3fd70a3d70a3dp+3,
    0x1.3ffff583a53b8p+3,
    0x1.3ffffef39085ep+3,
    0x1.3ffffffff920cp+3,
    0x1.3ffffffffffe3p+3
  )

  expect_snapshot({
    format(num(x[1], sigfig = 3))
    format(num(x[2], sigfig = 6))
    format(num(x[3], sigfig = 7))
    format(num(x[4], sigfig = 11))
    format(num(x[5], sigfig = 14, notation = "dec"))
  })
})

test_that("sigfig > 15 fails", {
  expect_snapshot(error = TRUE, {
    format(num(0, sigfig = 16))
  })
})
