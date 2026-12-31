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

test_that("deduct_width() skips tiers that are too narrow", {
  expect_equal(deduct_width(10, 4L), 5)
  expect_equal(deduct_width(10, 10L), 0)
  expect_null(deduct_width(10, 11L))
  expect_equal(deduct_width(c(3, 10, 20), 4L), c(5, 20))
  expect_equal(deduct_width(c(4, 10, 20), 4L), c(0, 10, 20))
  expect_null(deduct_width(c(3, 2), 4L))
  expect_null(deduct_width(numeric(), 4L))
})

test_that("ctl_new_pillar_list() returns the pillars that fit, and the names of the others", {
  x <- data.frame(a = 1, b = 2, c = 3)

  pillars <- ctl_new_pillar_list(new_tbl(), x, width = 12)
  expect_length(pillars, 2)
  expect_equal(attr(pillars, "extra"), "c")

  pillars <- ctl_new_pillar_list(new_tbl(), x, width = 4)
  expect_length(pillars, 0)
  expect_equal(attr(pillars, "extra"), c("a", "b", "c"))

  pillars <- ctl_new_pillar_list(new_tbl(), as.matrix(x), width = c(7, 7))
  expect_length(pillars, 2)
  expect_equal(attr(pillars, "extra"), 3)

  pillars <- ctl_new_pillar_list(new_tbl(), x, width = rep(80, 100))
  expect_length(pillars, 3)
  expect_equal(attr(pillars, "extra"), character())
})

test_that("ctl_new_pillar() methods can return NULL if the pillar doesn't fit", {
  local_methods(
    ctl_new_pillar.null_pillar_tbl = function(controller, x, width, ..., title = NULL) {
      if (identical(title, "b")) {
        return(NULL)
      }
      NextMethod()
    }
  )

  x <- new_tbl(list(a = 1:2, b = 3:4, c = 5:6), class = "null_pillar_tbl")

  expect_silent(setup <- tbl_format_setup(x, width = 80))
  expect_length(setup$body, 4)
  expect_equal(names(setup$extra_cols), c("b", "c"))
})

test_that("ctl_new_pillar_list() shows all columns in an infinite width", {
  x <- data.frame(a = 1, b = 2, c = 3)
  expect_length(ctl_new_pillar_list(new_tbl(list()), x, width = Inf), 3)
})
