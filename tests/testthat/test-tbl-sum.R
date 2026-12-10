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

test_that("tbl_sum() passes extra arguments to methods", {
  local_methods(
    tbl_sum.pillar_dots_tbl = function(x, ..., n = NULL) {
      c("Dots" = paste0(n %||% nrow(x), " rows"))
    }
  )

  x <- structure(data.frame(a = 1:3), class = c("pillar_dots_tbl", "tbl", "data.frame"))

  expect_equal(tbl_sum(x), c("Dots" = "3 rows"))
  expect_equal(tbl_sum(x, n = 10), c("Dots" = "10 rows"))
})

test_that("built-in tbl_sum() methods accept and ignore extra arguments", {
  x <- structure(data.frame(a = 1:3), class = c("tbl", "data.frame"))

  expect_equal(tbl_sum(x, n = 10), tbl_sum(x))
  expect_equal(tbl_sum(1:3, n = 10), tbl_sum(1:3))
})
