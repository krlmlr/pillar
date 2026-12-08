# style_rowid -------------------------------------------------------------------------

test_that("`style_rowid()` snapshot test", {
  expect_snapshot({
    style_rowid("1")
    style_rowid(c("1", "", NA))
  })
})


# rif_shaft ---------------------------------------------------------------------------

test_that("`rif_shaft()` snapshot test", {
  expect_snapshot({
    rif_shaft(3)
    get_width(rif_shaft(9))
    get_width(rif_shaft(10))
    get_width(rif_shaft(0))
  })
})


# format.pillar_rif_shaft -------------------------------------------------------------

test_that("`format.pillar_rif_shaft()` snapshot test", {
  expect_snapshot({
    format(rif_shaft(3), width = 1)
    format(rif_shaft(10), width = 4)
  })
})
