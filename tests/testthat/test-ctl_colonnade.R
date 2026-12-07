# ctl_colonnade -----------------------------------------------------------------------

test_that("`ctl_colonnade()` snapshot test", {
  expect_snapshot({
    ctl_colonnade(list(a = 1:3, b = c("x", "y", "z")), width = 30)
    ctl_colonnade(list(a = 1:3, b = c("x", "y", "z"), c = c(1.5, 2, 3)), has_row_id = FALSE, width = 12)
    ctl_colonnade(list(a = 1:3, b = c("x", "y", "z"), c = c(1.5, 2, 3)), has_row_id = "*", width = 14, focus = "c")
    ctl_colonnade(list(a = integer(), b = character()), width = 30)
  })
  expect_snapshot(error = TRUE, {
    ctl_colonnade(list(a = 1:3), width = 30, focus = "b")
  })
})


# new_emit_tiers_callbacks ------------------------------------------------------------

test_that("`new_emit_tiers_callbacks()` snapshot test", {
  expect_snapshot({
    cb <- new_emit_tiers_callbacks(new_tbl(), NULL, 0L, FALSE, identity, toupper, tolower, nchar)
    names(cb)
    cb$controller
    cb$rowid_width
    cb$has_star
    cb$on_extra_cols("a")
    cb$on_get_n_abbrev_cols("abc")
  })
})


# do_emit_tiers -----------------------------------------------------------------------

test_that("`do_emit_tiers()` snapshot test", {
  tiers <- list()
  extra_cols <- NULL
  abbrev_cols <- character()
  x <- new_tbl(list(a = 1:3, a_long_title = c("x", "y", "z"), c = c(1.5, 2, 3), d = 4:6))
  cb <- new_emit_tiers_callbacks(
    new_tbl(),
    rowid = ctl_new_rowid_pillar(new_tbl(), x, 20),
    rowid_width = 1L,
    has_star = FALSE,
    on_tier = function(formatted) tiers <<- c(tiers, list(formatted)),
    on_extra_cols = function(x) extra_cols <<- x,
    on_abbrev_col = function(title) abbrev_cols <<- c(abbrev_cols, title),
    on_get_n_abbrev_cols = function() length(abbrev_cols)
  )
  local_utf8(FALSE)

  expect_snapshot({
    do_emit_tiers(x, c(13, 13), 0, cb, NULL)
    tiers
    extra_cols$cols
    abbrev_cols
  })
})


# new_emit_pillars_callbacks ----------------------------------------------------------

test_that("`new_emit_pillars_callbacks()` snapshot test", {
  expect_snapshot({
    cb <- new_emit_pillars_callbacks(new_tbl(), identity, identity, toupper, identity, identity, tolower, nchar)
    names(cb)
    cb$controller
    cb$on_pillar("a")
    cb$on_abbrev_col("A")
    cb$on_get_n_abbrev_cols("abc")
  })
})


# emit_pillars ------------------------------------------------------------------------

test_that("`emit_pillars()` snapshot test", {
  expect_snapshot({
    x <- new_tbl(list(a = 1:2, b = c("x", "y"), c = c(1.5, 2)))
    cb <- new_test_emit_pillars_callbacks()
    emit_pillars(x, 20, cb$cb, NULL)
    cb$events()
    cb <- new_test_emit_pillars_callbacks()
    emit_pillars(x, c(8, 8), cb$cb, "c")
    cb$events()
  })
})


# do_emit_focus_pillars ---------------------------------------------------------------

test_that("`do_emit_focus_pillars()` snapshot test", {
  expect_snapshot({
    x <- new_tbl(list(a = 1:2, b = c("x", "y"), c = c(1.5, 2)))
    cb <- new_test_emit_pillars_callbacks()
    do_emit_focus_pillars(x, 12, cb$cb, "c")
    cb$events()
    cb <- new_test_emit_pillars_callbacks()
    do_emit_focus_pillars(x, 12, cb$cb, NULL)
    cb$events()
  })
  expect_snapshot(error = TRUE, {
    do_emit_focus_pillars(as.list(x), 12, cb$cb, NULL)
  })
})


# advance_emit_pillars ----------------------------------------------------------------

test_that("`advance_emit_pillars()` snapshot test", {
  expect_snapshot({
    x <- new_tbl(list(a = 1:2, b = c("x", "y")))
    cb <- new_test_emit_pillars_callbacks()
    advance_emit_pillars(0L, 1L, x, 20, cb$cb)
    cb$events()
    cb <- new_test_emit_pillars_callbacks()
    advance_emit_pillars(6L, 1L, x, c(3, 20), cb$cb)
    cb$events()
  })
})


# do_emit_pillars ---------------------------------------------------------------------

test_that("`do_emit_pillars()` snapshot test", {
  expect_snapshot({
    x <- new_tbl(list(a = 1:2, b = c("x", "y"), c = c(1.5, 2)))
    cb <- new_test_emit_pillars_callbacks()
    do_emit_pillars(x, 20, cb$cb)
    cb$events()
    cb <- new_test_emit_pillars_callbacks()
    do_emit_pillars(x, c(11, 11), cb$cb)
    cb$events()
    cb <- new_test_emit_pillars_callbacks()
    do_emit_pillars(x, 12, cb$cb)
    cb$events()
    cb <- new_test_emit_pillars_callbacks()
    do_emit_pillars(new_tbl(list(df = x)), 12, cb$cb)
    cb$events()
  })
})


# compute_used_width ------------------------------------------------------------------

test_that("`compute_used_width()` snapshot test", {
  expect_snapshot({
    compute_used_width(c(10, 20), 5)
    compute_used_width(c(10, 20), 15)
    compute_used_width(c(10, 20), 25)
  })
})


# compute_sub_tier_widths -------------------------------------------------------------

test_that("`compute_sub_tier_widths()` snapshot test", {
  expect_snapshot({
    compute_sub_tier_widths(c(20, 20), 0L, 1L, 10, 1)
    compute_sub_tier_widths(c(20, 20), 5L, 1L, 10, 1)
    compute_sub_tier_widths(c(20, 20, 20), 5L, 1L, 10, 3)
    compute_sub_tier_widths(c(20, 20), 0L, 2L, 10, 2)
  })
  expect_snapshot(error = TRUE, {
    compute_sub_tier_widths(c(20, 20), 0L, 2L, 10, 1)
  })
})


# advance_pos -------------------------------------------------------------------------

test_that("`advance_pos()` snapshot test", {
  expect_snapshot({
    advance_pos(0L, 1L, list(tiers = 0L, width = 5L))
    advance_pos(5L, 1L, list(tiers = 0L, width = 5L))
    advance_pos(5L, 1L, list(tiers = 1L, width = 7L))
    advance_pos(5L, 1L, NULL)
  })
})


# emit_extra_cols ---------------------------------------------------------------------

test_that("`emit_extra_cols()` snapshot test", {
  expect_snapshot({
    x <- new_tbl(list(a = 1:2, `b c` = c("x", "y")))
    cb <- new_test_emit_pillars_callbacks()
    emit_extra_cols(NULL, x, NULL, cb$cb)
    emit_extra_cols("b c", x, NULL, cb$cb)
    emit_extra_cols(c("a", "b c"), x, "df", cb$cb)
    emit_extra_cols(3, matrix(1:6, nrow = 2), "m", cb$cb)
    emit_extra_cols(2:3, matrix(1:6, nrow = 2), c("df", "m"), cb$cb)
    cb$events()
  })
})


# fsi ---------------------------------------------------------------------------------

test_that("`fsi()` snapshot test", {
  expect_equal(fsi("a"), "\u2068a\u2069")
  expect_equal(fsi(c("a", "bc")), c("\u2068a\u2069", "\u2068bc\u2069"))
  expect_equal(get_extent(fsi("a")), 1)
})


# lro ---------------------------------------------------------------------------------

test_that("`lro()` snapshot test", {
  expect_equal(lro("a"), "\u202da\u202c")
  expect_equal(lro(c("a", "bc")), c("\u202da\u202c", "\u202dbc\u202c"))
  expect_equal(get_extent(lro("a")), 1)
})


# format_colonnade_tier_2 -------------------------------------------------------------

test_that("`format_colonnade_tier_2()` snapshot test", {
  expect_snapshot({
    format_colonnade_tier_2(list(c("a", "1", "2"), c("b", "x", "y")))
    format_colonnade_tier_2(list(c("a", "1", "2")))
    format_colonnade_tier_2(list())
  })
  expect_equal(
    format_colonnade_tier_2(list(c("a", "1"), c("b", "x")), bidi = TRUE),
    lro(paste(fsi(c("a", "1")), fsi(c("b", "x"))))
  )
})


# new_colonnade_body ------------------------------------------------------------------

test_that("`new_colonnade_body()` snapshot test", {
  expect_snapshot({
    new_colonnade_body(list(c("a", "1"), c("b", "x")), extra_cols = list(c = 1:3), abbrev_cols = "a_long_title")
    new_colonnade_body(list(), extra_cols = new_tbl(list(c = 1:3)), abbrev_cols = character(), abbrev_col_idxs = 1)
  })
})


# Legacy tests ------------------------------------------------------------------------

test_that("output test", {
  expect_snapshot({
    ctl_colonnade(rep(list(paste(letters, collapse = " ")), 4), width = Inf)
  })
})

test_that("tests from tibble", {
  skip_if_not_installed("rlang", "0.4.11.9000")
  local_options(width = 80)

  expect_snapshot({
    ctl_colonnade(mtcars[1:8, ], has_row_id = "*", width = 30)
    ctl_colonnade(trees[1:5, ], width = 20)
    ctl_colonnade(trees[1:5, ], width = 10)
    ctl_colonnade(trees[1:3, ], width = 10)
    ctl_colonnade(df_all, width = 30)
    ctl_colonnade(df_all, width = 300)
    options(width = 70)
    ctl_colonnade(df_all, width = 300)
    options(width = 60)
    ctl_colonnade(df_all, width = 300)
    options(width = 50)
    ctl_colonnade(df_all, width = 300)
    options(width = 40)
    ctl_colonnade(df_all, width = 300)
    options(width = 30)
    ctl_colonnade(df_all, width = 300)
    options(width = 20)
    ctl_colonnade(df_all, width = 300)
    list_with_ctl <- list(c("\n", '"'), factor(c("\n", "\n")))
    names(list_with_ctl) <- c("\n", "\r")
    ctl_colonnade(list_with_ctl, width = 30)
    ctl_colonnade(list(a = c("", " ", "a ", " a")), width = 30)
    ctl_colonnade(list("mean(x)" = 5, "var(x)" = 3), width = 30)
  })
})

test_that("empty", {
  expect_equal(
    format(ctl_colonnade(list(a = character(), b = logical()), width = 30)$body),
    character()
  )
  expect_equal(
    format(ctl_colonnade(trees[1:5, character()], width = 30)$body),
    character()
  )
})

test_that("NA names", {
  expect_snapshot({
    x <- list(`NA` = 1:3, set_to_NA = 4:6)
    names(x)[[2]] <- NA_character_
    ctl_colonnade(x, width = 30)
  })
})

test_that("sep argument", {
  x <- list(sep = 1:3)
  expect_snapshot({
    ctl_colonnade(x, width = 30)
    "dummy"
  })
})

test_that("color", {
  skip_if_not_installed("testthat", "3.1.1")

  local_colors()
  expect_equal(cli::num_ansi_colors(), 16)

  if (l10n_info()$`UTF-8`) {
    local_utf8()
    expect_true(cli::is_utf8_output())
    variant <- "unicode"
  } else {
    variant <- "ansi"
  }

  expect_snapshot(variant = variant, {
    style_na("NA")
    style_neg("-1")
  })

  expect_snapshot(variant = variant, {
    xf <- function() ctl_colonnade(list(x = c((10^(-3:4)) * c(-1, 1), NA)))
    print(xf())
    with_options(pillar.subtle_num = TRUE, print(xf()))
    with_options(pillar.subtle = FALSE, print(xf()))
    with_options(pillar.neg = FALSE, print(xf()))
    with_options(pillar.subtle = FALSE, pillar.neg = FALSE, print(xf()))
    with_options(pillar.bold = TRUE, print(xf()))
  })

  expect_snapshot(variant = variant, {
    ctl_colonnade(list(a_very_long_column_name = 0), width = 20)
  })
})

# Run opposite test to snapshot output but not alter it
if (l10n_info()$`UTF-8`) {
  test_that("color, options: UTF-8 is FALSE", {
    skip("Symmetry")
  })
}

test_that("tibble columns", {
  x <- list(a = 1:3, b = data.frame(c = 4:6, d = 7:9))
  expect_snapshot({
    ctl_colonnade(x, width = 30)
  })
})

test_that("tibble columns (nested)", {
  x <- data_frame(
    a = 1:3,
    b = data_frame(
      c = 4:6, d = 7:9,
      e = data_frame(f = data_frame(g = 10:12, h = 13:15))
    )
  )
  expect_snapshot({
    ctl_colonnade(x, width = 40)
  })
})

test_that("tibble columns (empty)", {
  x <- data_frame(
    a = 1:3,
    b = data_frame(
      c = 4:6, d = 7:9,
      e = data_frame(f = 10:12)[, 0]
    ),
    c = 10:12
  )
  expect_snapshot({
    ctl_colonnade(x, width = 40)
  })
})

test_that("matrix columns (unnamed)", {
  x <- list(a = 1:3, b = matrix(4:9, ncol = 2))
  expect_snapshot({
    ctl_colonnade(x, width = 30)
  })
})

test_that("matrix columns (named)", {
  x <- list(a = 1:3, b = matrix(4:9, ncol = 2, dimnames = list(NULL, c("c", "d"))))
  expect_snapshot({
    ctl_colonnade(x, width = 30)
  })
})

test_that("matrix columns (empty)", {
  expect_snapshot({
    ctl_colonnade(
      list(a = 1:3, b = matrix(4:6, ncol = 1)[, 0], c = 4:6),
      width = 30
    )
  })
})

test_that("filling unused width (#331)", {
  new_foo <- function(x = character()) {
    vec_assert(x, character())
    new_vctr(x, class = "foo")
  }

  data <- new_tbl(list(
    month = month.name[1],
    sentences = new_foo(paste(letters, collapse = " ")),
    blah = paste(LETTERS, collapse = " ")
  ))

  pillar_shaft.foo <- function(x, ...) {
    full <- format(x)
    trunc <- format(paste0(substr(x, 1, 7), symbol$continue))
    pillar::new_pillar_shaft(
      list(full = full, trunc = trunc),
      width = pillar::get_max_extent(full),
      min_width = pillar::get_max_extent(trunc),
      class = "pillar_shaft_foo"
    )
  }

  format.pillar_shaft_foo <- function(x, width, ...) {
    if (pillar::get_max_extent(x$full) <= width) {
      ornament <- x$full
    } else {
      ornament <- x$trunc
    }

    pillar::new_ornament(ornament, align = "left")
  }

  local_methods(pillar_shaft.foo = pillar_shaft.foo, format.pillar_shaft_foo = format.pillar_shaft_foo)

  expect_snapshot({
    data
    options(width = 60)
    print(data)
  })
})

test_that("focus columns", {
  skip_if_not_installed("testthat", "3.1.1")

  local_colors()

  if (l10n_info()$`UTF-8`) {
    local_utf8()
    expect_true(cli::is_utf8_output())
    variant <- "unicode"
  } else {
    variant <- "ansi"
  }

  x <- new_tbl(list(a = new_tbl(list(x = 1, y = 2)), b = "long enough"))

  local_options(width = 80)

  expect_snapshot(variant = variant, {
    tbl_format_setup(x, width = 30, focus = "b")
    tbl_format_setup(x, width = 20, focus = "b")
    tbl_format_setup(x, width = 15, focus = "b")
    tbl_format_setup(x, width = 10, focus = "b")
    tbl_format_setup(x[2:1], width = 30, focus = "a")
    tbl_format_setup(x[2:1], width = 20, focus = "a")
    tbl_format_setup(x[2:1], width = 15, focus = "a")
    tbl_format_setup(x[2:1], width = 10, focus = "a")
    tbl_format_setup(x, width = 30, focus = c("a", "b"))
    tbl_format_setup(x, width = 20, focus = c("a", "b"))
    tbl_format_setup(x, width = 15, focus = c("a", "b"))
    tbl_format_setup(x, width = 10, focus = c("a", "b"))
    tbl_format_setup(x[2:1], width = 30, focus = c("a", "b"))
    tbl_format_setup(x[2:1], width = 20, focus = c("a", "b"))
    tbl_format_setup(x[2:1], width = 15, focus = c("a", "b"))
    tbl_format_setup(x[2:1], width = 10, focus = c("a", "b"))
  })
})
