# split_decimal -----------------------------------------------------------------------

test_that("`split_decimal()` snapshot test", {
  expect_snapshot({
    split_decimal(c(1.5, -10, NA), sigfig = 3)[c("neg", "lhs", "rhs", "rhs_digits", "dec", "exp", "unit")]
    split_decimal(c(1.5, 12345), sigfig = 3, sci_mod = 1)[c("neg", "lhs", "rhs", "rhs_digits", "dec", "exp", "unit")]
    split_decimal(c(1.5, 12345), sigfig = 3, sci_mod = 3, si = TRUE)[c("neg", "lhs", "rhs", "rhs_digits", "dec", "exp", "unit")]
    split_decimal(c(1.5, 12345), sigfig = 3, sci_mod = 1, fixed_exponent = 3)[c("neg", "lhs", "rhs", "rhs_digits", "dec", "exp", "unit")]
    split_decimal(c(1.2345, 10), sigfig = 3, digits = 2)[c("neg", "lhs", "rhs", "rhs_digits", "dec", "exp", "unit")]
    split_decimal(c(1.2345, 10), sigfig = 3, digits = -2)[c("neg", "lhs", "rhs", "rhs_digits", "dec", "exp", "unit")]
    split_decimal(c(0, 1e-10, Inf), sigfig = 3)[c("neg", "lhs", "rhs", "rhs_digits", "dec", "exp", "unit")]
    get_width(split_decimal(c(1.5, -10, NA), sigfig = 3))
  })
  expect_snapshot(error = TRUE, {
    split_decimal(1, sigfig = 0)
  })
})


# fix_exp -----------------------------------------------------------------------------

test_that("`fix_exp()` snapshot test", {
  expect_snapshot({
    fix_exp(c(TRUE, TRUE), c(0L, 4L), NULL, 1, FALSE)
    fix_exp(c(TRUE, TRUE), c(0L, 4L), NULL, 3, FALSE)
    fix_exp(c(TRUE, TRUE), c(-30L, 30L), NULL, 3, TRUE)
    fix_exp(c(TRUE, TRUE, FALSE), c(0L, 4L, NA), 3, 1, FALSE)
    fix_exp(c(TRUE, TRUE), c(0L, 4L), Inf, 1, FALSE)
    fix_exp(c(TRUE, TRUE), c(0L, 4L), -Inf, 1, FALSE)
    fix_exp(FALSE, NA_integer_, Inf, 1, FALSE)
  })
})


# get_decimal_width -------------------------------------------------------------------

test_that("`get_decimal_width()` snapshot test", {
  expect_snapshot({
    get_decimal_width(split_decimal(c(1.5, -10), sigfig = 3))
    get_decimal_width(split_decimal(123456, sigfig = 3))
    get_decimal_width(split_decimal(c(1.5, 12345), sigfig = 3, sci_mod = 1))
    get_decimal_width(split_decimal(c(1.5e-10, 12345), sigfig = 3, sci_mod = 1))
    get_decimal_width(split_decimal(c(1.5, 12345), sigfig = 3, sci_mod = 3, si = TRUE))
  })
})


# safe_signif -------------------------------------------------------------------------

test_that("`safe_signif()` snapshot test", {
  expect_snapshot({
    safe_signif(c(123.456, 0.0123456), 3)
    safe_signif(123.456, 1:5)
    safe_signif(numeric(), 3)
  })
})


# safe_divide_10_to -------------------------------------------------------------------

test_that("`safe_divide_10_to()` snapshot test", {
  expect_snapshot({
    safe_divide_10_to(c(1234, 0.5), c(3, -1))
    safe_divide_10_to(1e300, 300)
  })
})


# within_tolerance --------------------------------------------------------------------

test_that("`within_tolerance()` snapshot test", {
  expect_snapshot({
    within_tolerance(c(1, 1, 1, 0.3), c(1, 1 + 1e-15, 1 + 1e-10, 0.1 + 0.2))
    within_tolerance(c(1, NA), c(2, 1))
  })
})


# compute_rhs_digits ------------------------------------------------------------------

test_that("`compute_rhs_digits()` snapshot test", {
  expect_snapshot({
    compute_rhs_digits(c(1.5, 10.25, 123.456, 0.001234), 3)
    compute_rhs_digits(c(1, 10, 100), 3)
    compute_rhs_digits(1:3, 3)
    compute_rhs_digits(c(0.5, 0.25), 2, offset = c(1, 10))
    compute_rhs_digits(c(1.5, NA, Inf), 3)
  })
})


# compute_min_sigfig ------------------------------------------------------------------

test_that("`compute_min_sigfig()` snapshot test", {
  expect_snapshot({
    compute_min_sigfig(c(0.012, 1, 12, 123.4, 0, NA, Inf))
  })
})


# compute_extra_sigfig ----------------------------------------------------------------

test_that("`compute_extra_sigfig()` snapshot test", {
  expect_snapshot({
    compute_extra_sigfig(c(123.456, 123.457))
    compute_extra_sigfig(c(1, 2, 3))
    compute_extra_sigfig(c(1, 1))
    compute_extra_sigfig(1)
    compute_extra_sigfig(c(-100, 100.5, NA))
  })
})


# compute_exp_display -----------------------------------------------------------------

test_that("`compute_exp_display()` snapshot test", {
  expect_snapshot({
    compute_exp_display(c(0.012, 1, 12, 999.4, 999.6, 0, NA, Inf), 3)
    compute_exp_display(c(0.012, 1, 12, 999.4, 999.6), 6)
    compute_exp_display(c(0.012, 99.4, 99.6), NULL, digits = -2)
  })
})


# compute_exp -------------------------------------------------------------------------

test_that("`compute_exp()` snapshot test", {
  expect_snapshot({
    compute_exp(c(0.012, 1, 12, 999.9, 1000, 0, NA, Inf), 3)
  })
})


# format_mantissa ---------------------------------------------------------------------

test_that("`format_mantissa()` snapshot test", {
  expect_snapshot({
    format_mantissa(split_decimal(c(1.5, -10, 0.012, NA), sigfig = 3))
    format_mantissa(split_decimal(c(1.5, 12345), sigfig = 3, sci_mod = 1))
  })
})


# format_neg --------------------------------------------------------------------------

test_that("`format_neg()` snapshot test", {
  expect_snapshot({
    format_neg(split_decimal(c(1.5, -10, NA, -Inf), sigfig = 3))
  })
})


# format_lhs --------------------------------------------------------------------------

test_that("`format_lhs()` snapshot test", {
  expect_snapshot({
    format_lhs(split_decimal(c(1.5, -10, 0.012, 123456, NA, Inf), sigfig = 3))
    local({
      local_colors()
      format_lhs(split_decimal(c(-1.5, 0.012, 1234567, NA), sigfig = 3))
    })
  })
})


# underline_3_back --------------------------------------------------------------------

test_that("`underline_3_back()` snapshot test", {
  local_colors()

  expect_snapshot({
    underline_3_back(c("1", "2", "3"))
    underline_3_back(strsplit("1234567", "")[[1]])
    underline_3_back(character())
  })
})


# format_dec --------------------------------------------------------------------------

test_that("`format_dec()` snapshot test", {
  expect_snapshot({
    format_dec(split_decimal(c(1.5, -10, 0.012, NA), sigfig = 3))
    format_dec(split_decimal(c(1, 10), sigfig = 3))
  })
})


# format_rhs --------------------------------------------------------------------------

test_that("`format_rhs()` snapshot test", {
  expect_snapshot({
    format_rhs(split_decimal(c(1.5, -10, 0.012, NA), sigfig = 3))
    format_rhs(split_decimal(c(1, 10), sigfig = 3))
    local({
      local_colors()
      format_rhs(split_decimal(c(0.00012345, -1.5), sigfig = 5))
    })
  })
})


# underline_3 -------------------------------------------------------------------------

test_that("`underline_3()` snapshot test", {
  local_colors()

  expect_snapshot({
    underline_3(c("1", "2", "3"))
    underline_3(strsplit("1234567", "")[[1]])
    underline_3(character())
  })
})


# style_num ---------------------------------------------------------------------------

test_that("`style_num()` snapshot test", {
  local_colors()

  expect_snapshot({
    style_num(c("1", "2", "3", "4"), c(FALSE, TRUE, FALSE, TRUE), c(TRUE, TRUE, FALSE, FALSE))
    style_num(c("1", "2"), c(FALSE, TRUE))
  })
})


# assemble_decimal --------------------------------------------------------------------

test_that("`assemble_decimal()` snapshot test", {
  expect_snapshot({
    assemble_decimal(split_decimal(c(1.5, -10, 0.012, NA), sigfig = 3))
    assemble_decimal(split_decimal(c(1.5, 12345, NA), sigfig = 3, sci_mod = 1))
    assemble_decimal(split_decimal(c(1.5, 12345, NA), sigfig = 3, sci_mod = 3, si = TRUE))
  })
})


# format.pillar_shaft_decimal ---------------------------------------------------------

test_that("`format.pillar_shaft_decimal()` snapshot test", {
  expect_snapshot({
    format(pillar_shaft(c(1.5, -10, 12345.678)), width = 10)
    format(pillar_shaft(c(1.5, -10, 12345.678)), width = 8)
    format(pillar_shaft(c(1.5, -10, 12345.678)), width = 7)
    format(pillar_shaft(numeric()), width = 5)
  })
  expect_snapshot(error = TRUE, {
    format(pillar_shaft(c(1.5, -10, 12345.678)), width = 6)
  })
})
