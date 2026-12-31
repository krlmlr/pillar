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

test_that("format_comment() wraps, squeezes and trims", {
  expect_equal(format_comment("A tibble: 1,000 \u00d7 10", 80), "# A tibble: 1,000 \u00d7 10")
  expect_equal(format_comment(paste0("Groups:", NBSP, " a. b [2]"), 80), "# Groups:  a. b [2]")
  expect_equal(format_comment("abc de fg", 13), "# abc de fg")
  expect_equal(format_comment("abc de fg", 12), "# abc de fg")
  expect_equal(format_comment("abc de fg", 11), "# abc de\n#   fg")
  expect_equal(format_comment(" a  b\tc\n", 80), "# a b c")
  expect_equal(format_comment("a.  b", 80), "# a.  b")
  expect_equal(format_comment("a\n", 80), "# a")
  expect_equal(format_comment("", 80), "# ")
  expect_equal(format_comment(character(), 80), character())
})

test_that("strwrap2() gives the same with and without the shortcut", {
  x <- c(
    "a", "a b", "a. b", "a.  b", "a ", " a", "a  b", "a\n", "a\tb", "", "\u200b",
    "a\u00a0b", "a:\u00a0 b", "2 \u00d7 3", "\u65e5\u672c", "a\u001b[31mb\u001b[39m", "\u001b[31ma\u001b[39m",
    enc2native("a\u00a0b"), iconv("a\u00a0b", "UTF-8", "latin1")
  )
  # The width can be a fraction, half of the columns for example
  for (width in c(0:8, 3.5, 4.5, 5.9, 80)) {
    for (indent in c(0, 2)) {
      cli <- cli::ansi_strwrap(x, width = width, indent = indent, exdent = indent + 2, simplify = FALSE)
      mine <- map(x, strwrap2, width = width, indent = indent)
      expect_equal(map(map(mine, unlist), as.character), map(cli, as.character))
    }
  }
})
