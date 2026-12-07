# rif_title ---------------------------------------------------------------------------

test_that("`rif_title()` snapshot test", {
  expect_snapshot({
    rif_title(TRUE)
    get_width(rif_title(FALSE))
  })
})


# format.pillar_rif_title -------------------------------------------------------------

test_that("`format.pillar_rif_title()` snapshot test", {
  expect_snapshot({
    format(rif_title(TRUE), width = 1)
    format(rif_title(FALSE), width = 1)
  })
})
