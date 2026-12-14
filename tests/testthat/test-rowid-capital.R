# rif_capital -------------------------------------------------------------------------

test_that("`rif_capital()` snapshot test", {
  expect_snapshot({
    format(rif_capital(has_title_row = FALSE, has_star = FALSE), width = 1)
    format(rif_capital(has_title_row = TRUE, has_star = TRUE), width = 1)
    get_width(rif_capital(has_title_row = TRUE, has_star = TRUE))
  })
})
