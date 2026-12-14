# tbl_sum -----------------------------------------------------------------------------

test_that("`tbl_sum()` snapshot test", {
  expect_snapshot({
    tbl_sum(new_tbl(trees))
    tbl_sum(trees)
    tbl_sum(1:3)
  })
})


# tbl_sum.default ---------------------------------------------------------------------

test_that("`tbl_sum.default()` snapshot test", {
  expect_snapshot({
    tbl_sum(trees)
    tbl_sum(matrix(1:6, nrow = 2))
    tbl_sum(mean)
  })
})


# tbl_sum.tbl -------------------------------------------------------------------------

test_that("`tbl_sum.tbl()` snapshot test", {
  expect_snapshot({
    tbl_sum(new_tbl(list(a = 1:3)))
    tbl_sum(new_tbl())
  })
})
