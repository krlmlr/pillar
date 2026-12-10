# print.tbl ---------------------------------------------------------------------------

test_that("`print.tbl()` snapshot test", {
  expect_snapshot({
    x <- new_tbl(list(a = 1:30, b_long_name = 1:30, c = 1:30))
    print(x, width = 30, n = 3)
    print(x, width = 20, n = 3, max_extra_cols = 1, max_footer_lines = 2)
    out <- print(x[1:2, ])
    class(out)
  })
})


# print_tbl ---------------------------------------------------------------------------

test_that("`print_tbl()` snapshot test", {
  expect_snapshot({
    x <- new_tbl(list(a = 1:30, b_long_name = 1:30, c = 1:30))
    out <- print_tbl(x, width = 20, n = 3, max_extra_cols = 1, max_footer_lines = 2)
    identical(out, x)
  })
  expect_snapshot(error = TRUE, {
    print_tbl(x, n_extra = 1)
  })
})


# format.tbl --------------------------------------------------------------------------

test_that("`format.tbl()` snapshot test", {
  expect_snapshot({
    x <- new_tbl(list(a = 1:30, b_long_name = 1:30, c = 1:30))
    format(x, width = 30, n = 3)
    format(x, width = 20, n = 3, max_extra_cols = 1, max_footer_lines = 2)
  })
})


# format_tbl --------------------------------------------------------------------------

test_that("`format_tbl()` snapshot test", {
  expect_snapshot({
    x <- new_tbl(list(a = 1:30, b_long_name = 1:30, c = 1:30))
    format_tbl(x, width = 30, n = 3)
    out <- format_tbl(x, width = 30, n = 3, transform = toupper)
    out
    format_tbl(structure(x, pillar_focus = "c"), width = 20, n = 3)
  })
  expect_snapshot(error = TRUE, {
    format_tbl(x, n_extra = 1)
  })
})


# format_comment ----------------------------------------------------------------------

test_that("`format_comment()` snapshot test", {
  expect_snapshot({
    format_comment("A data frame: 3 x 2", width = 30)
    format_comment(c("A data frame: 3 x 2", "Groups: a_group_with_a_long_name [3]"), width = 20)
    format_comment(character(), width = 30)
  })
})


# wrap --------------------------------------------------------------------------------

test_that("`wrap()` snapshot test", {
  expect_snapshot({
    wrap("a b c d e f g h", width = 5)
    wrap("a b ", "c d e f g h", prefix = "# ", width = 9)
    wrap("a b c d e f g h", indent = 2, width = 9)
    wrap("a", NBSP, "b c d e f g h", width = 5)
  })
})


# strwrap2 ----------------------------------------------------------------------------

test_that("`strwrap2()` snapshot test", {
  expect_snapshot({
    as.character(strwrap2("a b c d e f g h", 5, 0))
    as.character(strwrap2("a b c d e f g h", 5, 2))
    map(strwrap2(c("a b c d e f g h", "i j"), 7, 0), as.character)
    as.character(strwrap2("a b c", -1, 0))
  })
})


# Legacy tests ------------------------------------------------------------------------

test_that("print() returns output invisibly", {
  expect_output(ret <- withVisible(print(as_tbl(trees))))
  expect_false(ret$visible)
  expect_identical(ret$value, as_tbl(trees))
})

test_that("format() reacts on cli.num_colors option", {
  local_colors()

  expect_snapshot({
    format(as_tbl(trees))
    options(cli.num_colors = 1)
    format(as_tbl(trees))
  })
})

test_that("print() output", {
  expect_snapshot({
    as_tbl(mtcars)

    print(as_tbl(mtcars), n = 8, width = 30)

    print(as_tbl(mtcars), n = 30)

    print(as_tbl(mtcars), n = 100)

    print(as_tbl(mtcars), width = 40, max_extra_cols = 1)

    print(as_tbl(mtcars), width = 30, max_footer_lines = 3)

    rlang::with_options(
      tibble.print_min = 5,
      as_tbl(mtcars)
    )

    rlang::with_options(
      tibble.print_max = 50,
      as_tbl(mtcars)
    )

    rlang::with_options(
      tibble.width = 30,
      as_tbl(mtcars)
    )
  })

  expect_snapshot({
    print(as_tbl(mtcars), width = 40, max_extra_cols = 1)

    print(tbl_format_setup(new_tbl(trees, pillar_focus = "Volume"), width = 30))
  })
})

test_that("get_n_print()", {
  local_options(tibble.print_min = 3, tibble.print_max = 6)

  expect_equal(get_n_print(5, 2), 5)
  expect_equal(get_n_print(5, 3), 5)
  expect_equal(get_n_print(5, 5), 5)
  expect_equal(get_n_print(5, 6), 5)
  expect_equal(get_n_print(5, 7), 5)

  expect_equal(get_n_print(Inf, 7), Inf)

  expect_equal(get_n_print(NULL, 2), 2)
  expect_equal(get_n_print(NULL, 3), 3)
  expect_equal(get_n_print(NULL, 5), 5)
  expect_equal(get_n_print(NULL, 6), 6)
  expect_equal(get_n_print(NULL, 7), 3)

  expect_equal(get_n_print(NULL, NA), structure(3, max = 6))
})

test_that("get_width_print()", {
  local_options(tibble.width = 120)

  expect_equal(get_width_print(NULL), 120)
  expect_equal(get_width_print(40), 40)
  expect_equal(get_width_print(80), 80)
  expect_equal(get_width_print(140), 140)
})

test_that("format() is silent if not all arguments in `...` are used", {
  tbl <- new_tbl(trees)
  expect_error(format(tbl, unknown_arg = TRUE), NA)
})

test_that("print() and format() can pass down arguments in `...`", {
  local_methods(
    tbl_format_setup.my_tibble = function(x, ..., known_arg = TRUE) {
      setup <- NextMethod()
      if (known_arg) {
        setup$tbl_sum <- c(setup$tbl_sum, "Attribute" = "Set")
      }
      setup
    }
  )

  tbl <- new_tbl(trees, class = "my_tibble")

  expect_snapshot({
    format(tbl, known_arg = TRUE)
    print(tbl, known_arg = TRUE)
    print(tbl, known_arg = FALSE)
  })
})
