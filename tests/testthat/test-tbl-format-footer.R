# tbl_format_footer -------------------------------------------------------------------

test_that("`tbl_format_footer()` snapshot test", {
  expect_snapshot({
    x <- new_tbl(list(a = 1:30, b_long_name = 1:30, c = 1:30))
    tbl_format_footer(x, tbl_format_setup(x, width = 30, n = 3))
    tbl_format_footer(x, tbl_format_setup(x, width = 30, n = 30))
  })
  expect_error(
    tbl_format_footer(new_tbl(), tbl_format_setup(new_tbl()), 1),
    class = "rlib_error_dots_nonempty"
  )
})


# tbl_format_footer.pillar_tbl_format_setup -------------------------------------------

test_that("`tbl_format_footer.pillar_tbl_format_setup()` snapshot test", {
  expect_snapshot({
    x <- new_tbl(list(a = 1:30, b_long_name = 1:30, c = 1:30))
    tbl_format_footer(tbl_format_setup(x, width = 30, n = 3))
  })
})


# tbl_format_footer.tbl ---------------------------------------------------------------

test_that("`tbl_format_footer.tbl()` snapshot test", {
  expect_snapshot({
    x <- new_tbl(list(a = 1:30, b_long_name = 1:30, c = 1:30, d = 1:30))
    tbl_format_footer(x, tbl_format_setup(x, width = 20, n = 3))
    tbl_format_footer(x, tbl_format_setup(x, width = 20, n = 3, max_footer_lines = 1))
    tbl_format_footer(x, tbl_format_setup(x, width = 20, n = 3, max_extra_cols = 1))
    tbl_format_footer(x, tbl_format_setup(x, width = 80, n = 30))
    withr::with_options(
      list(pillar.advice = TRUE),
      tbl_format_footer(x, tbl_format_setup(x, width = 40, n = 3, max_extra_cols = 0))
    )
  })
})


# format_footer -----------------------------------------------------------------------

test_that("`format_footer()` snapshot test", {
  expect_snapshot({
    x <- new_tbl(list(a = 1:30, b_long_name = 1:30, c = 1:30, d = 1:30))
    format_footer(x, tbl_format_setup(x, width = 20, n = 3))
    format_footer(x, tbl_format_setup(x, width = 80, n = 30))
  })
})


# format_footer_extra_rows ------------------------------------------------------------

test_that("`format_footer_extra_rows()` snapshot test", {
  expect_snapshot({
    x <- new_tbl(list(a = 1:3000))
    format_footer_extra_rows(x, tbl_format_setup(x, n = 3))
    format_footer_extra_rows(x, tbl_format_setup(x, n = 2999))
    format_footer_extra_rows(x, tbl_format_setup(x, n = 3000))
    format_footer_extra_rows(x, new_tbl_format_setup(80, "x", df = x, rows_missing = NA))
    format_footer_extra_rows(x, new_tbl_format_setup(80, "x", df = new_tbl(n = 5L), rows_total = NA))
    format_footer_extra_rows(x, new_tbl_format_setup(80, "x", df = new_tbl(n = 5L), rows_total = 5L))
  })
})


# format_footer_abbrev_cols -----------------------------------------------------------

test_that("`format_footer_abbrev_cols()` snapshot test", {
  local_utf8(FALSE)

  expect_snapshot({
    format_footer_abbrev_cols(NULL, list(abbrev_cols = character()))
    format_footer_abbrev_cols(NULL, list(abbrev_cols = "a_long_name"))
    format_footer_abbrev_cols(NULL, list(abbrev_cols = c("a_long_name", "`another name`", "c")))
  })
})


# format_footer_extra_cols ------------------------------------------------------------

test_that("`format_footer_extra_cols()` snapshot test", {
  expect_snapshot({
    x <- new_tbl(list(a = 1:3, b = c("x", "y", "z")))
    format_footer_extra_cols(x, tbl_format_setup(x, width = 30))
    format_footer_extra_cols(x, tbl_format_setup(x, width = 8))
    format_footer_extra_cols(x, tbl_format_setup(x, width = 2))
    format_footer_extra_cols(x, tbl_format_setup(x, width = 2, max_extra_cols = 1))
    format_footer_extra_cols(x[0, ], tbl_format_setup(x[0, ], width = 30))
  })
})


# format_extra_vars -------------------------------------------------------------------

test_that("`format_extra_vars()` snapshot test", {
  expect_snapshot({
    format_extra_vars(list(a = 1:3, `b c` = c("x", "y", "z")), 2)
    format_extra_vars(list(a = 1:3, `b c` = c("x", "y", "z")), 5)
    format_extra_vars(list(a = 1:3), 1)
  })
})


# format_footer_advice ----------------------------------------------------------------

test_that("`format_footer_advice()` snapshot test", {
  local_options(pillar.advice = TRUE)

  expect_snapshot({
    x <- new_tbl(list(a = 1:30, b = 1:30, c = 1:30))
    format_footer_advice(x, tbl_format_setup(x, width = 30))
    format_footer_advice(x, tbl_format_setup(x, width = 30, n = 30))
    format_footer_advice(x, tbl_format_setup(x, width = 8, n = 30, max_extra_cols = 1))
    format_footer_advice(x, tbl_format_setup(x, width = 8, max_extra_cols = 1))
    withr::with_options(list(pillar.advice = FALSE), format_footer_advice(x, tbl_format_setup(x, width = 30)))
  })
})


# wrap_footer_bullet ------------------------------------------------------------------

test_that("`wrap_footer_bullet()` snapshot test", {
  expect_snapshot({
    footers <- list(c("27", "more", "rows"), c("2", "more", "variables:", "b_long_name <int>,", "c <int>"))
    wrap_footer_bullet(footers, list(width = 30, max_footer_lines = 7))
    wrap_footer_bullet(footers, list(width = 30, max_footer_lines = 2))
    wrap_footer_bullet(footers, list(width = 30, max_footer_lines = 0))
    wrap_footer_bullet(footers, list(width = 30), lines = 3, ellipsis = FALSE, bullet = "*")
    wrap_footer_bullet(list(), list(width = 30, max_footer_lines = 7))
  })
})


# wrap_footer_bullet_one --------------------------------------------------------------

test_that("`wrap_footer_bullet_one()` snapshot test", {
  expect_snapshot({
    footer <- c("2", "more", "variables:", "b_long_name <int>,", "c <int>")
    wrap_footer_bullet_one(footer, list(width = 80), 7, TRUE, "i")
    wrap_footer_bullet_one(footer, list(width = 30), 7, TRUE, "i")
    wrap_footer_bullet_one(footer, list(width = 30), 1, TRUE, "i")
    wrap_footer_bullet_one(footer, list(width = 30), 1, FALSE, "i")
    wrap_footer_bullet_one("a_word_that_is_much_wider_than_the_width", list(width = 20), 7, TRUE, "i")
  })
})


# get_footer_tier_widths_bullets ------------------------------------------------------

test_that("`get_footer_tier_widths_bullets()` snapshot test", {
  expect_snapshot({
    get_footer_tier_widths_bullets(c("a", "b", "c"), 79, 7)
    get_footer_tier_widths_bullets(c("a", "b", "c"), 79, 2)
    get_footer_tier_widths_bullets(c("a", "b", "c"), 79, 2, ellipsis = FALSE)
    get_footer_tier_widths_bullets("a", 79, 7)
  })
})


# pre_dots ----------------------------------------------------------------------------

test_that("`pre_dots()` snapshot test", {
  expect_snapshot({
    pre_dots("and 3 more")
    pre_dots(c("a", "b"))
    pre_dots(character())
  })
})


# collapse ----------------------------------------------------------------------------

test_that("`collapse()` snapshot test", {
  expect_snapshot({
    collapse(c("a", "b", "c"))
    collapse("a")
    collapse(character())
  })
})


# split_lines -------------------------------------------------------------------------

test_that("`split_lines()` snapshot test", {
  expect_snapshot({
    split_lines("a\nb")
    split_lines(c("a\nb", "c"))
    split_lines(character())
    split_lines(NULL)
  })
})


# enum_collapse -----------------------------------------------------------------------

test_that("`enum_collapse()` snapshot test", {
  expect_snapshot({
    enum_collapse(c("a", "b", "c"))
    enum_collapse(c("a", "b"))
    enum_collapse("a")
    enum_collapse(character())
  })
})


# Legacy tests ------------------------------------------------------------------------

test_that("tbl_format_footer() results", {
  local_colors()

  expect_snapshot({
    tbl_format_footer(tbl_format_setup(new_tbl(as.list(set_names(letters))), width = 80))

    tbl_format_footer(tbl_format_setup(new_tbl(as.list(set_names(letters))), width = 30))
  })
})

test_that("wrapping column names with spaces in the footer", {
  expect_snapshot({
    tbl_format_footer(tbl_format_setup(
      new_tbl(list2(!!!set_names(letters), !!paste(letters, collapse = " ") := 2)),
      width = 70
    ))
  })
})

test_that("overflow", {
  expect_snapshot({
    tbl_format_footer(tbl_format_setup(
      new_tbl(list2(!!!set_names(rep(letters, 6)))),
      width = 70
    ))
  })
})

test_that("max_footer_lines option", {
  new_footer_tbl <- function(prefix) {
    names <- outer(letters[1:2], letters, paste0)
    x <- setNames(as.list(seq_along(names)), paste0(prefix, names))
    new_tbl(x)
  }

  expect_identical(
    local({
      local_pillar_option_max_footer_lines(3)
      tbl_format_footer(tbl_format_setup(new_footer_tbl("")))
    }),
    tbl_format_footer(
      tbl_format_setup(new_footer_tbl(""), max_footer_lines = 3)
    )
  )

  expect_snapshot({
    tbl_format_footer(
      tbl_format_setup(new_footer_tbl(""))
    )
    tbl_format_footer(
      tbl_format_setup(new_footer_tbl("prefix_"))
    )
    tbl_format_footer(
      tbl_format_setup(new_footer_tbl("a_very_long_prefix_"))
    )

    tbl_format_footer(
      tbl_format_setup(new_footer_tbl(""), max_footer_lines = 3)
    )
    tbl_format_footer(
      tbl_format_setup(new_footer_tbl("prefix_"), max_footer_lines = 3)
    )
    tbl_format_footer(
      tbl_format_setup(new_footer_tbl("a_very_long_prefix_"), max_footer_lines = 3)
    )

    tbl_format_footer(
      tbl_format_setup(new_footer_tbl(""), max_footer_lines = Inf)
    )
    tbl_format_footer(
      tbl_format_setup(new_footer_tbl("prefix_"), max_footer_lines = Inf)
    )
    tbl_format_footer(
      tbl_format_setup(new_footer_tbl("a_very_long_prefix_"), max_footer_lines = Inf)
    )
  })
})

test_that("pillar.advice option (#575)", {
  local_options(pillar.advice = TRUE)
  expect_snapshot({
    tbl_format_footer(tbl_format_setup(new_tbl(as.list(set_names(letters))), width = 80))
  })
})

test_that("colnames() hint (#622)", {
  local_options(pillar.advice = TRUE)
  letters2 <- do.call(paste0, expand.grid(letters, letters))
  expect_snapshot({
    tbl_format_footer(tbl_format_setup(new_tbl(as.list(set_names(letters2))), width = 80))
  })
})

test_that("advice when interactive (#575)", {
  local_interactive()
  expect_snapshot({
    tbl_format_footer(tbl_format_setup(new_tbl(as.list(set_names(letters))), width = 80))
    tbl_format_footer(tbl_format_setup(new_tbl(list(a = 1:30)), width = 80))
  })
})
