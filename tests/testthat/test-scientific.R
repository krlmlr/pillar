# format_exp --------------------------------------------------------------------------

test_that("`format_exp()` snapshot test", {
  expect_snapshot({
    format_exp(c(3L, 6L, NA), si = TRUE)
    format_exp(c(3L, -6L, NA), si = FALSE)
  })
})

test_that("`format_exp()` snapshot test for the micro prefix", {
  skip_if(!l10n_info()$`UTF-8`)

  expect_snapshot({
    format_exp(c(3L, -6L, NA), si = TRUE)
  })
})


# si ----------------------------------------------------------------------------------

test_that("`si()` snapshot test", {
  expect_snapshot({
    si(c(-24L, -3L, 0L, 3L, 24L))
    si(c(0L, 0L))
    si(NA_integer_)
    si(c(6L, NA))
  })
})


# supernum ----------------------------------------------------------------------------

test_that("`supernum()` snapshot test", {
  expect_snapshot({
    supernum(c(1L, 10L, 100L))
    supernum(c(-1L, 10L, NA))
    supernum(NA_integer_)
  })
  expect_snapshot(error = TRUE, {
    supernum(1)
  })
})
