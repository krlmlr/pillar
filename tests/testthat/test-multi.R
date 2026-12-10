# colonnade ---------------------------------------------------------------------------

test_that("`colonnade()` snapshot test", {
  expect_snapshot(error = TRUE, {
    colonnade(list(a = 1:3))
  })
})


# flatten_colonnade -------------------------------------------------------------------

test_that("`flatten_colonnade()` snapshot test", {
  expect_snapshot({
    flatten_colonnade(list(a = 1:3, `b c` = c("x", "y", "z")))
    flatten_colonnade(list(
      a = 1:3,
      df = data.frame(b = 4:6, c = 7:9),
      m = matrix(1:6, nrow = 3)
    ))
    flatten_colonnade(list(1:3))
    flatten_colonnade(list())
  })
})


# flatten_column ----------------------------------------------------------------------

test_that("`flatten_column()` snapshot test", {
  expect_snapshot({
    flatten_column(1:3, "a")
    flatten_column(1:3, "a b")
    flatten_column(1:3, "")
    flatten_column(data.frame(b = 4:6), "df")
    flatten_column(matrix(1:6, nrow = 3), "m")
  })
})


# flatten_df_column -------------------------------------------------------------------

test_that("`flatten_df_column()` snapshot test", {
  expect_snapshot({
    flatten_df_column(data.frame(b = 4:6, c = 7:9), "df")
    flatten_df_column(data.frame(b = 4:6)[0], "df")
  })
})


# flatten_matrix_column ---------------------------------------------------------------

test_that("`flatten_matrix_column()` snapshot test", {
  expect_snapshot({
    flatten_matrix_column(matrix(1:6, nrow = 3), "m")
    flatten_matrix_column(
      matrix(1:6, nrow = 3, dimnames = list(NULL, c("x", "y"))),
      "m"
    )
    flatten_matrix_column(matrix(integer(), nrow = 3, ncol = 0), "m")
  })
})


# new_empty_col_sentinel --------------------------------------------------------------

test_that("`new_empty_col_sentinel()` snapshot test", {
  expect_snapshot({
    new_empty_col_sentinel(1:3)
  })
})


# squeeze -----------------------------------------------------------------------------

test_that("`squeeze()` snapshot test", {
  expect_snapshot(error = TRUE, {
    squeeze(new_test_colonnade(list(a = 1:3)))
  })
})


# squeeze_impl ------------------------------------------------------------------------

test_that("`squeeze_impl()` snapshot test", {
  local_options(width = 80)

  expect_snapshot({
    squeeze_impl(new_test_colonnade(list(a = 1:3, b = c("x", "y", "z"))))
    squeeze_impl(
      new_test_colonnade(
        list(a = 1:3, b = c("x", "y", "z"), c = c(1.5, 2, 3)),
        has_row_id = FALSE
      ),
      width = 12
    )
    squeeze_impl(new_test_colonnade(
      list(a = 1:3, b = c("x", "y", "z")),
      has_row_id = "*",
      width = 30
    ))
    squeeze_impl(new_test_colonnade(list(a = integer())))
    squeeze_impl(new_test_colonnade(list()))
  })
})


# get_rowid_from_colonnade ------------------------------------------------------------

test_that("`get_rowid_from_colonnade()` snapshot test", {
  expect_snapshot({
    get_rowid_from_colonnade(new_test_colonnade(list(a = 1:3)))
    get_rowid_from_colonnade(new_test_colonnade(list(1:3), has_row_id = "*"))
    get_rowid_from_colonnade(new_test_colonnade(
      list(a = 1:3),
      has_row_id = FALSE
    ))
    get_rowid_from_colonnade(new_test_colonnade(list()))
  })
})


# new_colonnade_squeezed --------------------------------------------------------------

test_that("`new_colonnade_squeezed()` snapshot test", {
  expect_snapshot({
    colonnade <- new_test_colonnade(list(a = 1:3, b = c("x", "y", "z")))
    tier <- list(
      pillar_format_parts(rowidformat(3, has_title_row = TRUE), 1),
      pillar_format_parts(
        new_pillar_1e(pillar_capital(1:3, "a"), pillar_shaft(1:3)),
        5
      )
    )
    x <- new_colonnade_squeezed(list(tier), colonnade, 2L)
    x
    attr(x, "extra_cols")
    new_colonnade_squeezed(list(), colonnade, 1:2)
  })
})


# format_colonnade_tier ---------------------------------------------------------------

test_that("`format_colonnade_tier()` snapshot test", {
  expect_snapshot({
    format_colonnade_tier(list(
      pillar_format_parts(rowidformat(3, has_title_row = TRUE), 1),
      pillar_format_parts(
        new_pillar_1e(pillar_capital(1:3, "a"), pillar_shaft(1:3)),
        5
      ),
      pillar_format_parts(
        new_pillar_1e(
          pillar_capital(c("x", "y", "z"), "b"),
          pillar_shaft(c("x", "y", "z"))
        ),
        5
      )
    ))
    format_colonnade_tier(list())
  })
})


# format.pillar_squeezed_colonnade ----------------------------------------------------

test_that("`format.pillar_squeezed_colonnade()` snapshot test", {
  local_options(width = 80)

  expect_snapshot({
    format(squeeze_impl(new_test_colonnade(list(
      a = 1:3,
      b = c("x", "y", "z")
    ))))
    format(squeeze_impl(new_test_colonnade(list(a = integer()))))
  })
})


# print.pillar_squeezed_colonnade -----------------------------------------------------

test_that("`print.pillar_squeezed_colonnade()` snapshot test", {
  local_options(width = 80)

  expect_snapshot({
    out <- print(squeeze_impl(new_test_colonnade(list(
      a = 1:3,
      b = c("x", "y", "z")
    ))))
    class(out)
  })
})


# knit_print.pillar_squeezed_colonnade ------------------------------------------------

# FIXME: `knitr::knit_print(squeeze_impl(new_test_colonnade(list(a = 1:3))))` fails with "subscript out of bounds",
# so this block covers the empty input only.
test_that("`knit_print.pillar_squeezed_colonnade()` works", {
  skip_if_not_installed("knitr")
  local_options(width = 80)
  x <- squeeze_impl(new_test_colonnade(list()))

  expect_identical(knitr::knit_print(x), character())
})


# knit_print_squeezed_colonnade_tier --------------------------------------------------

# FIXME: `knitr::knit_print(squeeze_impl(new_test_colonnade(list(a = 1:3))))` fails with "subscript out of bounds"
# for non-empty input, so this block covers the empty input only.
test_that("`knit_print_squeezed_colonnade_tier()` works", {
  skip_if_not_installed("knitr")

  out <- knit_print_squeezed_colonnade_tier(list())
  expect_s3_class(out, "knitr_kable")
  expect_identical(nchar(out), integer())
})


# extra_cols --------------------------------------------------------------------------

test_that("`extra_cols()` snapshot test", {
  expect_snapshot(error = TRUE, {
    extra_cols(squeeze_impl(new_test_colonnade(list(a = 1:3))))
  })
})


# extra_cols.pillar_squeezed_colonnade ------------------------------------------------

test_that("`extra_cols.pillar_squeezed_colonnade()` snapshot test", {
  local_options(width = 80)
  x <- squeeze_impl(
    new_test_colonnade(list(a = 1:3, b = c("x", "y", "z"), c = c(1.5, 2, 3))),
    width = 8
  )

  expect_snapshot({
    gsub(NBSP, "_", extra_cols.pillar_squeezed_colonnade(x))
    gsub(NBSP, "_", extra_cols.pillar_squeezed_colonnade(x, n = 1))
  })
})


# extra_cols_impl ---------------------------------------------------------------------

test_that("`extra_cols_impl()` snapshot test", {
  local_options(width = 80)
  x <- squeeze_impl(
    new_test_colonnade(list(a = 1:3, b = c("x", "y", "z"), c = c(1.5, 2, 3))),
    width = 8
  )

  expect_snapshot({
    gsub(NBSP, "_", extra_cols_impl(x))
    gsub(NBSP, "_", extra_cols_impl(x, n = 1))
    extra_cols_impl(squeeze_impl(new_test_colonnade(list(a = 1:3))))
  })
})


# format.pillar_colonnade -------------------------------------------------------------

test_that("`format.pillar_colonnade()` snapshot test", {
  local_options(width = 80)

  expect_snapshot({
    format(new_test_colonnade(list(a = 1:3, b = c("x", "y", "z"))))
    format(new_test_colonnade(list(a = 1:3, b = c("x", "y", "z"))), width = 8)
  })
})


# print.pillar_colonnade --------------------------------------------------------------

test_that("`print.pillar_colonnade()` snapshot test", {
  local_options(width = 80)

  expect_snapshot({
    print(new_test_colonnade(list(a = 1:3, b = c("x", "y", "z"))))
    print(new_test_colonnade(
      list(a = 1:3, b = c("x", "y", "z")),
      has_row_id = FALSE,
      width = 8
    ))
  })
})


# colonnade_get_width -----------------------------------------------------------------

test_that("`colonnade_get_width()` snapshot test", {
  local_options(width = 80)
  x <- new_test_colonnade(list(a = 1:3, b = c("x", "y", "z"), c = c(1.5, 2, 3)))

  expect_snapshot({
    out <- colonnade_get_width(x, 30, 2)
    out[names(out) != "pillar"]
    map_chr(out$pillar, function(x) class(x)[[1]])
    out <- colonnade_get_width(x, 14, 2)
    out[names(out) != "pillar"]
  })
})


# get_tier_widths ---------------------------------------------------------------------

test_that("`get_tier_widths()` snapshot test", {
  expect_snapshot({
    get_tier_widths(60, 5, 2, tier_width = 80)
    get_tier_widths(80, 5, 2, tier_width = 80)
    get_tier_widths(200, 5, 2, tier_width = 80)
    get_tier_widths(Inf, 3, 2, tier_width = 80)
    get_tier_widths(2, 3, 2, tier_width = 80)
    withr::with_options(list(width = 50), get_tier_widths(100, 5, 0))
  })
})


# colonnade_compute_tiered_col_widths -------------------------------------------------

test_that("`colonnade_compute_tiered_col_widths()` snapshot test", {
  expect_snapshot({
    pillars <- list(
      new_pillar_1e(pillar_capital(1:3, "a"), pillar_shaft(1:3)),
      new_pillar_1e(
        pillar_capital("x", "a_long_title"),
        pillar_shaft("abcdefghijklmnopqrstuvwxyz")
      )
    )
    out <- colonnade_compute_tiered_col_widths(pillars, 40)
    out[names(out) != "pillar"]
    identical(out$pillar, pillars)
    out <- colonnade_compute_tiered_col_widths(pillars, 20)
    out[names(out) != "pillar"]
  })
})


# colonnade_compute_tiered_col_widths_df ----------------------------------------------

test_that("`colonnade_compute_tiered_col_widths_df()` snapshot test", {
  expect_snapshot({
    colonnade_compute_tiered_col_widths_df(c(5, 10, 15), c(5, 5, 5), 40)
    colonnade_compute_tiered_col_widths_df(c(5, 10, 15), c(5, 5, 5), c(20, 20))
    colonnade_compute_tiered_col_widths_df(c(5, 10, 15), c(5, 5, 5), 20)
    colonnade_compute_tiered_col_widths_df(c(5, 10, 15), c(5, 5, 5), 12)
    colonnade_compute_tiered_col_widths_df(c(5, 100), c(5, 50), 20)
  })
})


# combine_pillar_distributions --------------------------------------------------------

test_that("`combine_pillar_distributions()` snapshot test", {
  expect_snapshot({
    max_fit <- distribute_pillars(c(5, 10, 15), 20)
    min_fit_rev <- distribute_pillars_rev(c(5, 5, 5), 20)
    max_fit
    min_fit_rev
    combine_pillar_distributions(max_fit, min_fit_rev, 20)
  })
})


# distribute_pillars ------------------------------------------------------------------

test_that("`distribute_pillars()` snapshot test", {
  expect_snapshot({
    distribute_pillars(c(5, 10, 15), 40)
    distribute_pillars(c(5, 10, 15), c(20, 20))
    distribute_pillars(c(5, 10, 15), 20)
    distribute_pillars(c(5, 30, 5), c(20, 20))
    distribute_pillars(numeric(), 20)
  })
})


# distribute_pillars_rev --------------------------------------------------------------

test_that("`distribute_pillars_rev()` snapshot test", {
  expect_snapshot({
    distribute_pillars_rev(c(5, 10, 15), 40)
    distribute_pillars_rev(c(5, 10, 15), c(20, 20))
  })
})


# all_pillars_fit ---------------------------------------------------------------------

test_that("`all_pillars_fit()` snapshot test", {
  expect_snapshot({
    all_pillars_fit(distribute_pillars(c(5, 10, 15), 40))
    all_pillars_fit(distribute_pillars(c(5, 10, 15), 20))
    all_pillars_fit(distribute_pillars(numeric(), 20))
  })
})


# colonnade_distribute_space_df -------------------------------------------------------

test_that("`colonnade_distribute_space_df()` snapshot test", {
  expect_snapshot({
    col_widths_df <- colonnade_compute_tiered_col_widths_df(
      c(5, 10, 15),
      c(5, 5, 5),
      26
    )
    col_widths_df
    colonnade_distribute_space_df(col_widths_df, 26)
    colonnade_distribute_space_df(
      colonnade_compute_tiered_col_widths_df(
        c(5, 10, 15),
        c(5, 5, 5),
        c(20, 20)
      ),
      c(20, 20)
    )
  })
})


# colonnade_distribute_space ----------------------------------------------------------

test_that("`colonnade_distribute_space()` snapshot test", {
  expect_snapshot({
    colonnade_distribute_space(c(5, 5, 5), c(5, 10, 15), 26)
    colonnade_distribute_space(c(5, 5, 5), c(5, 10, 15), 40)
    colonnade_distribute_space(c(5, 5, 5), c(5, 10, 15), 17)
    colonnade_distribute_space(c(5, 10), c(5, 10), 40)
  })
})


# Legacy tests ------------------------------------------------------------------------

test_that("colonnade_compute_tiered_col_widths_df()", {
  expect_snapshot({
    colonnade_compute_tiered_col_widths_df(rep(30, 4), rep(15, 4), rep(60, 4))
    colonnade_compute_tiered_col_widths_df(rep(30, 4), rep(15, 4), rep(60, 3))
    colonnade_compute_tiered_col_widths_df(rep(30, 4), rep(15, 4), rep(60, 2))
    colonnade_compute_tiered_col_widths_df(rep(30, 5), rep(15, 5), rep(60, 3))
    colonnade_compute_tiered_col_widths_df(rep(30, 5), rep(15, 5), rep(60, 4))
    colonnade_compute_tiered_col_widths_df(rep(30, 10), rep(15, 10), rep(60, 5))
    colonnade_compute_tiered_col_widths_df(c(6, 5, 10), c(5, 5, 10), 21)
    colonnade_compute_tiered_col_widths_df(c(6, 5, 10), c(5, 5, 10), 22)
    colonnade_compute_tiered_col_widths_df(c(6, 5, 10), c(5, 5, 10), 23)
    colonnade_compute_tiered_col_widths_df(c(5, 6, 10), c(5, 5, 10), 21)
    colonnade_compute_tiered_col_widths_df(c(5, 6, 10), c(5, 5, 10), 22)
    colonnade_compute_tiered_col_widths_df(c(5, 6, 10), c(5, 5, 10), 23)
  })
})

test_that("distribute_pillars()", {
  expect_snapshot({
    distribute_pillars(1:3, 10)
    distribute_pillars(1:3, 5)
    distribute_pillars(1:3, c(5, 5))
    distribute_pillars(1:5, 7:9)
    distribute_pillars(3:5, 8:10)
    distribute_pillars(5:3, 9:8)
    distribute_pillars(c(5, 5), c(2, 8, 8))
    distribute_pillars(c(5, 5), c(8, 8, 2))
  })
})

test_that("distribute_pillars_rev()", {
  expect_snapshot({
    distribute_pillars_rev(1:3, 10)
    distribute_pillars_rev(1:3, 5)
    distribute_pillars_rev(1:3, c(5, 5))
    distribute_pillars_rev(1:5, 7:9)
    distribute_pillars_rev(3:5, 8:10)
    distribute_pillars_rev(5:3, 9:8)
    distribute_pillars_rev(c(5, 5), c(8, 8, 2))
    distribute_pillars_rev(c(5, 5), c(2, 8, 8))
  })
})

test_that("colonnade() is defunct", {
  expect_error(
    colonnade(list(a = 1:3)),
    class = "lifecycle_error_deprecated"
  )
})

test_that("squeeze() is defunct", {
  expect_error(
    squeeze(list(a = 1:3)),
    class = "lifecycle_error_deprecated"
  )
})

test_that("extra_cols() is defunct", {
  expect_error(
    extra_cols(list(a = 1:3)),
    class = "lifecycle_error_deprecated"
  )
})
