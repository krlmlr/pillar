# ctl_new_pillar_list -----------------------------------------------------------------

test_that("`ctl_new_pillar_list()` snapshot test", {
  expect_snapshot({
    ctl_new_pillar_list(new_tbl(), 1:3, width = 20, title = "a")
    ctl_new_pillar_list(new_tbl(), new_tbl(list(a = 1:3, b = c("x", "y", "z"))), width = 20)
  })
  expect_error(ctl_new_pillar_list(new_tbl(), 1:3, 20, "a"), class = "rlib_error_dots_nonempty")
})


# ctl_new_pillar_list.tbl -------------------------------------------------------------

test_that("`ctl_new_pillar_list.tbl()` snapshot test", {
  expect_snapshot({
    ctl_new_pillar_list(new_tbl(), c(1.5, 10), width = NULL, title = c("a", "b"))
    ctl_new_pillar_list(new_tbl(), matrix(1:6, nrow = 2), width = 20, title = "m")
    ctl_new_pillar_list(new_tbl(), array(1:24, dim = 2:4), width = 20, title = "arr")
    ctl_new_pillar_list(new_tbl(), 1:3, width = 20, title = "a", first_pillar = pillar(4:6, "first"))
  })
})


# new_data_frame_pillar_list ----------------------------------------------------------

test_that("`new_data_frame_pillar_list()` snapshot test", {
  expect_snapshot({
    x <- new_tbl(list(a = 1:3, `b c` = c("x", "y", "z"), d = c(1.5, 2, 3)))
    new_data_frame_pillar_list(x, new_tbl(), 20, title = NULL)
    new_data_frame_pillar_list(x, new_tbl(), 12, title = "df")
    new_data_frame_pillar_list(x, new_tbl(), NULL, title = "df")
    new_data_frame_pillar_list(x[0], new_tbl(), 20, title = "df")
    new_data_frame_pillar_list(x, new_tbl(), 20, title = NULL, first_pillar = pillar(4:6, "first"))
  })
})


# new_matrix_pillar_list --------------------------------------------------------------

test_that("`new_matrix_pillar_list()` snapshot test", {
  expect_snapshot({
    x <- matrix(1:6, nrow = 2)
    new_matrix_pillar_list(x, new_tbl(), 20, title = NULL)
    new_matrix_pillar_list(x, new_tbl(), 12, title = "m")
    new_matrix_pillar_list(x, new_tbl(), NULL, title = "m")
    new_matrix_pillar_list(matrix(1:4, nrow = 2, dimnames = list(NULL, c("a", "b"))), new_tbl(), 30, title = "m")
    new_matrix_pillar_list(x[, 0], new_tbl(), 20, title = "m")
  })
})


# new_array_pillar_list ---------------------------------------------------------------

test_that("`new_array_pillar_list()` snapshot test", {
  expect_snapshot({
    new_array_pillar_list(array(1:24, dim = 2:4), new_tbl(), 20, title = "arr")
    new_array_pillar_list(array(1:24, dim = 2:4), new_tbl(), NULL, title = "arr")
    new_array_pillar_list(array(1:24, dim = 2:4), new_tbl(), 20, title = "arr", first_pillar = pillar(4:5, "first"))
  })
})


# deduct_width ------------------------------------------------------------------------

test_that("`deduct_width()` snapshot test", {
  expect_snapshot({
    deduct_width(20, 5)
    deduct_width(c(20, 30), c(5, 6))
    deduct_width(c(3, 30), 5)
    deduct_width(c(5, 30), 5)
    deduct_width(3, 5)
    deduct_width(20, integer())
  })
})


# new_single_pillar_list --------------------------------------------------------------

test_that("`new_single_pillar_list()` snapshot test", {
  expect_snapshot({
    new_single_pillar_list(pillar(1:3, "a"), 20)
    new_single_pillar_list(pillar(1:3, "a"), NULL)
  })
  expect_snapshot(error = TRUE, {
    new_single_pillar_list(pillar(1:3, "a"), 3)
  })
})


# new_pillar_list ---------------------------------------------------------------------

test_that("`new_pillar_list()` snapshot test", {
  expect_snapshot({
    new_pillar_list(list(pillar(1:3, "a")), extra = "b", remaining_width = 10)
    new_pillar_list(list(), extra = NULL, remaining_width = 20, simple = TRUE)
  })
})


# prepare_title -----------------------------------------------------------------------

test_that("`prepare_title()` snapshot test", {
  expect_snapshot({
    prepare_title(NULL)
    prepare_title("a")
    prepare_title(c("a", "b", "c"))
    prepare_title(c("a", "b", "[,1]"))
    prepare_title("[,1]")
  })
})
