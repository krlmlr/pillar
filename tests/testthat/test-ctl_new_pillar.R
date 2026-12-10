# ctl_new_pillar ----------------------------------------------------------------------

test_that("`ctl_new_pillar()` snapshot test", {
  expect_snapshot({
    ctl_new_pillar(new_tbl(), 1:3, width = 20)
    ctl_new_pillar(new_tbl(), c("a", "bcd"), width = NULL, title = "chr")
  })
  expect_error(ctl_new_pillar(new_tbl(), 1:3, 20, "a"), class = "rlib_error_dots_nonempty")
})


# ctl_new_pillar.tbl ------------------------------------------------------------------

test_that("`ctl_new_pillar.tbl()` snapshot test", {
  expect_snapshot({
    ctl_new_pillar(new_tbl(), c(1.5, 10), width = c(20, 30), title = "a_long_title")
    ctl_new_pillar(new_tbl(), c(1.5, 10), width = 8, title = "a_long_title")
    ctl_new_pillar(new_tbl(), c(1.5, 10), width = integer(), title = "a")
  })
})


# ctl_new_rowid_pillar ----------------------------------------------------------------

test_that("`ctl_new_rowid_pillar()` snapshot test", {
  expect_snapshot({
    ctl_new_rowid_pillar(new_tbl(), new_tbl(list(a = 1:3)), width = 20)
    ctl_new_rowid_pillar(new_tbl(), new_tbl(list(a = 1:3)), width = integer())
  })
  expect_error(
    ctl_new_rowid_pillar(new_tbl(), new_tbl(list(a = 1:3)), 20, "a"),
    class = "rlib_error_dots_nonempty"
  )
})


# ctl_new_rowid_pillar.tbl ------------------------------------------------------------

test_that("`ctl_new_rowid_pillar.tbl()` snapshot test", {
  expect_snapshot({
    ctl_new_rowid_pillar(new_tbl(), new_tbl(list(a = 1:12)), width = 20, title = "a", type = "*")
    names(ctl_new_rowid_pillar(new_tbl(), new_tbl(list(a = 1:12)), width = 20))
    get_width(ctl_new_rowid_pillar(new_tbl(), new_tbl(list(a = 1:12)), width = 20))
    ctl_new_rowid_pillar(new_tbl(), new_tbl(list(a = 1:3)), width = 20, title = "a_long_title")
  })
})


# max0 --------------------------------------------------------------------------------

test_that("`max0()` snapshot test", {
  expect_snapshot({
    max0(c(1, 3, 2))
    max0(integer())
  })
})


# Legacy tests ------------------------------------------------------------------------

test_that("ctl_new_pillar()", {
  expect_snapshot({
    ctl_new_pillar(new_tbl(), 1:3, width = 20, title = "a")
  })
})

test_that("ctl_new_pillar_list()", {
  expect_snapshot({
    ctl_new_pillar_list(new_tbl(), 1:3, width = 20, title = "a")
    ctl_new_pillar_list(new_tbl(), trees[1:3, ], width = 8, title = "a")
    ctl_new_pillar_list(new_tbl(), trees[1:3, ], width = 20, title = "a")
    ctl_new_pillar_list(new_tbl(), as.matrix(trees[1:3, ]), width = 8, title = "a")
    ctl_new_pillar_list(new_tbl(), as.matrix(trees[1:3, ]), width = 20, title = "a")
    ctl_new_pillar_list(new_tbl(), matrix(1:6, ncol = 2), width = 8, title = "a")
    ctl_new_pillar_list(new_tbl(), matrix(1:6, ncol = 2), width = 20, title = "a")
    ctl_new_pillar_list(new_tbl(), matrix(1:6, ncol = 3), width = 10, title = "a")
  })
})

test_that("ctl_new_pillar_list() for tables", {
  skip_if_not_installed("vctrs", "0.3.6.9000")
  expect_snapshot({
    ctl_new_pillar_list(new_tbl(), Titanic, width = 20, title = "a")
  })
})
