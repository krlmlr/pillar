# new_pillar_shaft --------------------------------------------------------------------

test_that("`new_pillar_shaft()` snapshot test", {
  expect_snapshot({
    shaft <- new_pillar_shaft(list(1:3), width = 5, class = "my_shaft")
    class(shaft)
    get_width(shaft)
    get_min_width(shaft)
    attributes(new_pillar_shaft(list(), width = 5, min_width = 3, type_sum = "lbl", extra = "attr", class = "my_shaft"))
  })
  expect_error(new_pillar_shaft(list(), width = 5))
  expect_error(new_pillar_shaft(list(), width = "a", class = "my_shaft"))
  expect_snapshot(error = TRUE, {
    new_pillar_shaft(list(), width = 5, subclass = "my_shaft")
  })
})


# pillar_shaft ------------------------------------------------------------------------

test_that("`pillar_shaft()` snapshot test", {
  expect_snapshot({
    pillar_shaft(1:3)
    pillar_shaft(c("a", "bcd"))
  })
  expect_warning(pillar_shaft(1:3, unused = 1), class = "rlib_error_dots_unused")
})


# pillar_shaft.pillar_empty_col -------------------------------------------------------

test_that("`pillar_shaft.pillar_empty_col()` snapshot test", {
  expect_snapshot({
    pillar_shaft(new_empty_col_sentinel(1:3))
  })
})


# print.pillar_shaft ------------------------------------------------------------------

test_that("`print.pillar_shaft()` snapshot test", {
  expect_snapshot({
    print(pillar_shaft(c(1.5, 10)))
    print(pillar_shaft(c("abcdef", "gh")), width = 4)
  })
})


# format.pillar_shaft -----------------------------------------------------------------

test_that("`format.pillar_shaft()` snapshot test", {
  shaft <- new_pillar_shaft(list(1:3), width = 5, class = "my_shaft")

  expect_snapshot(error = TRUE, {
    format(shaft, width = 5)
  })
})


# pillar_shaft.logical ----------------------------------------------------------------

test_that("`pillar_shaft.logical()` snapshot test", {
  expect_snapshot({
    pillar_shaft(c(TRUE, FALSE, NA))
  })
})


# pillar_shaft.numeric ----------------------------------------------------------------

test_that("`pillar_shaft.numeric()` snapshot test", {
  expect_snapshot({
    pillar_shaft(c(1.5, 10, NA))
    pillar_shaft(1:3)
    pillar_shaft(c(1.2345, 10), sigfig = 5)
    pillar_shaft(structure(c(1.5, 10), class = "my_numeric"))
  })
})


# pillar_shaft_number_attr ------------------------------------------------------------

test_that("`pillar_shaft_number_attr()` snapshot test", {
  expect_snapshot({
    pillar_shaft_number_attr(c(0.012, 0.5), attr(num(1, label = "%", scale = 100), "pillar"))
    pillar_shaft_number_attr(c(1.2345, 10), attr(num(1, sigfig = 2), "pillar"), sigfig = 5)
    pillar_shaft_number_attr(c(1.2345, 10), NULL)
  })
})


# pillar_shaft_number -----------------------------------------------------------------

test_that("`pillar_shaft_number()` snapshot test", {
  expect_snapshot({
    pillar_shaft_number(c(1.2345, 123.45))
    pillar_shaft_number(c(1.2345, 123.45), sigfig = 2)
    pillar_shaft_number(c(1.2345, 123.45), digits = 1)
    pillar_shaft_number(c(1.2345, 123.45), notation = "sci")
    pillar_shaft_number(c(1.2345, 12345), notation = "eng")
    pillar_shaft_number(c(1.2345, 12345), notation = "si")
    pillar_shaft_number(c(1.2345, 12345), notation = "sci", fixed_exponent = 3)
    pillar_shaft_number(c(123.456, 123.457), extra_sigfig = TRUE)
    pillar_shaft_number(1e15, notation = "dec")
    pillar_shaft_number(1e15)
  })
  expect_snapshot(error = TRUE, {
    pillar_shaft_number(1, digits = "a")
    pillar_shaft_number(1, notation = "foo")
  })
})


# pillar_shaft.integer64 --------------------------------------------------------------

test_that("`pillar_shaft.integer64()` snapshot test", {
  skip_if_not_installed("bit64")

  expect_snapshot({
    pillar_shaft(bit64::as.integer64(c(1, 1e10, NA)))
    pillar_shaft(bit64::as.integer64(123456), sigfig = 2)
  })
})


# pillar_shaft.Surv -------------------------------------------------------------------

test_that("`pillar_shaft.Surv()` snapshot test", {
  skip_if_not_installed("survival")

  expect_snapshot({
    pillar_shaft(survival::Surv(c(1, 5, 10), c(1, 0, 1)))
  })
})


# pillar_shaft.Surv2 ------------------------------------------------------------------

test_that("`pillar_shaft.Surv2()` works", {
  skip_if_not_installed("survival")
  skip_if_not(exists("Surv2", asNamespace("survival"), mode = "function"))

  shaft <- pillar_shaft(survival::Surv2(c(1, 5, 10), c(1, 0, 1)))
  expect_s3_class(shaft, "pillar_shaft")

  out <- format(shaft, width = 20)
  expect_length(out, 3)
  expect_equal(attr(out, "align"), "right")
  expect_length(unique(nchar(as.character(out))), 1)
})


# type_sum.Surv -----------------------------------------------------------------------

test_that("`type_sum.Surv()` snapshot test", {
  skip_if_not_installed("survival")

  expect_snapshot({
    type_sum(survival::Surv(c(1, 5, 10), c(1, 0, 1)))
  })
})


# type_sum.Surv2 ----------------------------------------------------------------------

test_that("`type_sum.Surv2()` snapshot test", {
  skip_if_not_installed("survival")

  expect_snapshot({
    type_sum(survival::Surv2(c(1, 5, 10), c(1, 0, 1)))
  })
})


# pillar_shaft.Date -------------------------------------------------------------------

test_that("`pillar_shaft.Date()` snapshot test", {
  expect_snapshot({
    pillar_shaft(as.Date("2020-02-29") + c(0:1, NA))
  })
})


# pillar_shaft.POSIXt -----------------------------------------------------------------

test_that("`pillar_shaft.POSIXt()` snapshot test", {
  expect_snapshot({
    pillar_shaft(as.POSIXct("2020-02-29 12:34:56", tz = "UTC") + c(0, 3600, NA))
    pillar_shaft(as.POSIXlt("2020-02-29 12:34:56", tz = "UTC"))
    withr::with_options(
      list(digits.secs = 3),
      pillar_shaft(as.POSIXct("2020-02-29 12:34:56.789", tz = "UTC"))
    )
  })
})


# pillar_shaft.character --------------------------------------------------------------

test_that("`pillar_shaft.character()` snapshot test", {
  expect_snapshot({
    pillar_shaft(c("a", "bcd", NA))
    pillar_shaft(c("a", " b", NA))
    pillar_shaft(c("a", "b\"c"))
    get_min_width(pillar_shaft(c("a", "bcdefghijklmnopqrstuvwxyz")))
    get_min_width(pillar_shaft(c("a", "bcdefghijklmnopqrstuvwxyz"), min_width = 7))
  })
})


# pillar_shaft.glue -------------------------------------------------------------------

test_that("`pillar_shaft.glue()` snapshot test", {
  expect_snapshot({
    pillar_shaft(as_glue(c("a", "bcd", NA)))
    get_min_width(pillar_shaft(as_glue("abcdefghij"), min_width = 5))
    get_min_width(pillar_shaft(as_glue("abcdefghij")))
    format(pillar_shaft(as_glue("abcdefghij"), shorten = "front"), width = 5)
  })
})


# pillar_shaft.list -------------------------------------------------------------------

test_that("`pillar_shaft.list()` snapshot test", {
  expect_snapshot({
    pillar_shaft(list(1:3, "a", NULL, trees, matrix(1:6, nrow = 2)))
    format(pillar_shaft(list(1:3, matrix(1:6, nrow = 2))), width = 10)
  })
})


# pillar_shaft.factor -----------------------------------------------------------------

test_that("`pillar_shaft.factor()` snapshot test", {
  expect_snapshot({
    pillar_shaft(factor(c("a", "bcd", NA)))
  })
})


# pillar_shaft.AsIs -------------------------------------------------------------------

test_that("`pillar_shaft.AsIs()` snapshot test", {
  expect_snapshot({
    pillar_shaft(I(c(1.5, 10)))
    pillar_shaft(I(c("a", "bcd")))
  })
})


# pillar_shaft.default ----------------------------------------------------------------

test_that("`pillar_shaft.default()` snapshot test", {
  expect_snapshot({
    pillar_shaft(as.difftime(c(1, 10), units = "mins"))
    pillar_shaft(complex(real = 1:2, imaginary = 1))
  })
})


# Legacy tests ------------------------------------------------------------------------

test_that("S4 character class (tidyverse/tibble#1367)", {
  skip_if_not_installed("DBI")
  expect_snapshot({
    pillar(DBI::SQL("x"))
  })
})

test_that("Infinite times (#645)", {
  skip_if(getRversion() < "4.3")
  expect_snapshot({
    pillar(.POSIXct(Inf))
  })
})
