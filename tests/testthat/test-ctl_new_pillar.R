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

test_that("titles changed in a ctl_new_pillar() method are shortened", {
  local_methods(
    ctl_new_pillar.foo = function(controller, x, width, ..., title = NULL) {
      out <- NextMethod()
      out$title[[1]][[1]] <- "a longer title"
      out
    }
  )

  x <- new_tbl(list(a = 1:2, b = 3:4), class = "foo")
  short <- paste0(get_ellipsis(), superdigit(1))
  expect_equal(
    as.character(tbl_format_setup(x, width = 30)$body),
    c(paste0("     ", short, "    ", short), "  <int> <int>", "1     1     3", "2     2     4")
  )
})

test_that("titles changed in a ctl_new_pillar() method fit in focus columns", {
  local_methods(
    ctl_new_pillar.foo = function(controller, x, width, ..., title = NULL) {
      out <- NextMethod()
      out$title[[1]][[1]] <- "changed_long_title"
      out
    }
  )

  x <- new_tbl(list(abc = 1:2, defg = c("aa", "bb"), h = c(1.5, 2)), class = "foo")
  expect_equal(
    as.character(tbl_format_setup(x, width = 12, focus = "h")$body),
    c(paste0("     ", get_ellipsis(), superdigit(1)), "  <dbl>", "1   1.5", "2   2  ")
  )
})
