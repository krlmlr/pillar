# tbl_format_header -------------------------------------------------------------------

test_that("`tbl_format_header()` snapshot test", {
  expect_snapshot({
    x <- new_tbl(list(a = 1:3, b = c("x", "y", "z")))
    tbl_format_header(x, tbl_format_setup(x, width = 30))
  })
  expect_error(
    tbl_format_header(new_tbl(), tbl_format_setup(new_tbl()), 1),
    class = "rlib_error_dots_nonempty"
  )
})


# tbl_format_header.tbl ---------------------------------------------------------------

test_that("`tbl_format_header.tbl()` snapshot test", {
  expect_snapshot({
    x <- new_tbl(list(a = 1:3, b = c("x", "y", "z")))
    tbl_format_header(x, list(tbl_sum = c("A data frame" = "3 x 2", Groups = "b [3]"), width = 30))
    tbl_format_header(x, list(tbl_sum = "An unnamed header", width = 30))
    tbl_format_header(x, list(tbl_sum = c("A data frame with a long description" = "3 x 2"), width = 20))
    tbl_format_header(structure(x, pillar_focus = c("b", "a b")), tbl_format_setup(x, width = 30))
  })
})


# tbl_format_header.pillar_tbl_format_setup -------------------------------------------

test_that("`tbl_format_header.pillar_tbl_format_setup()` snapshot test", {
  expect_snapshot({
    tbl_format_header(tbl_format_setup(new_tbl(list(a = 1:3, b = c("x", "y", "z"))), width = 30))
  })
})


# Legacy tests ------------------------------------------------------------------------

test_that("tbl_format_header() results", {
  local_unknown_rows()
  local_foo_tbl()

  expect_snapshot({
    tbl_format_header(tbl_format_setup(as_tbl(mtcars), width = 80))

    tbl_format_header(tbl_format_setup(as_unknown_rows(trees), width = 30, n = 10))

    "Narrow"
    tbl_format_header(tbl_format_setup(as_tbl(mtcars), width = 10))

    "Custom tbl_sum()"
    tbl_format_header(tbl_format_setup(new_foo_tbl(), width = 30))

    "Focus columns"
    tbl_format_header(tbl_format_setup(new_tbl(trees, pillar_focus = "Volume"), width = 30))
  })
})
