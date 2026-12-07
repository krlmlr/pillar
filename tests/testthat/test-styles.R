# keep_empty --------------------------------------------------------------------------

test_that("`keep_empty()` snapshot test", {
  expect_snapshot({
    upper <- keep_empty(toupper)
    upper(c("a", "", NA, "b"))
    upper(character())
  })
})


# style_subtle_num --------------------------------------------------------------------

test_that("`style_subtle_num()` snapshot test", {
  local_colors()

  expect_snapshot({
    style_subtle_num(c("1", "-1"), c(FALSE, TRUE))
    withr::with_options(list(pillar.subtle_num = TRUE), style_subtle_num(c("1", "-1"), c(FALSE, TRUE)))
  })
})


# style_spark_na ----------------------------------------------------------------------

test_that("`style_spark_na()` snapshot test", {
  local_colors()

  expect_snapshot({
    style_spark_na("NA")
  })
})


# style_na ----------------------------------------------------------------------------

test_that("`style_na()` snapshot test", {
  local_colors()

  expect_snapshot({
    style_na("NA")
  })
})


# style_na_if -------------------------------------------------------------------------

test_that("`style_na_if()` snapshot test", {
  local_colors()

  expect_snapshot({
    style_na_if(c("a", "NA", "NA"), c(FALSE, TRUE, TRUE))
    style_na_if(c("a", "b"), c(FALSE, FALSE))
    style_na_if(character(), logical())
  })
})


# pillar_na ---------------------------------------------------------------------------

test_that("`pillar_na()` snapshot test", {
  expect_snapshot({
    pillar_na()
    pillar_na(use_brackets_if_no_color = TRUE)
    local({
      local_colors()
      pillar_na(use_brackets_if_no_color = TRUE)
    })
  })
})


# style_list --------------------------------------------------------------------------

test_that("`style_list()` snapshot test", {
  local_colors()

  expect_snapshot({
    style_list(c("<int [1]>", ""))
  })
})


# has_color ---------------------------------------------------------------------------

test_that("`has_color()` snapshot test", {
  num_colors(forget = TRUE)
  expect_false(has_color())
  local({
    local_colors()
    expect_true(has_color())
  })
  expect_false(has_color())
})


# make_style_fast ---------------------------------------------------------------------

test_that("`make_style_fast()` snapshot test", {
  expect_snapshot({
    style <- make_style_fast("blue")
    style("a", "b")
    local({
      local_colors()
      style("a", "b")
    })
    local({
      local_colors()
      withr::local_options(cli.num_colors = 256L)
      num_colors(forget = TRUE)
      make_style_fast(grDevices::grey(0.6), grey = TRUE)("a")
    })
  })
})


# crayon_underline --------------------------------------------------------------------

test_that("`crayon_underline()` snapshot test", {
  local_colors()

  expect_snapshot({
    crayon_underline("a")
  })
})


# crayon_italic -----------------------------------------------------------------------

test_that("`crayon_italic()` snapshot test", {
  local_colors()

  expect_snapshot({
    crayon_italic("a")
  })
})


# crayon_red --------------------------------------------------------------------------

test_that("`crayon_red()` snapshot test", {
  local_colors()

  expect_snapshot({
    crayon_red("a")
  })
})


# crayon_yellow -----------------------------------------------------------------------

test_that("`crayon_yellow()` snapshot test", {
  local_colors()

  expect_snapshot({
    crayon_yellow("a")
  })
})


# crayon_bold -------------------------------------------------------------------------

test_that("`crayon_bold()` snapshot test", {
  local_colors()

  expect_snapshot({
    crayon_bold("a")
  })
})


# crayon_grey_0.6 ---------------------------------------------------------------------

test_that("`crayon_grey_0.6()` snapshot test", {
  local_colors()

  expect_snapshot({
    crayon_grey_0.6("a")
  })
})


# crayon_grey_0.8 ---------------------------------------------------------------------

test_that("`crayon_grey_0.8()` snapshot test", {
  local_colors()

  expect_snapshot({
    crayon_grey_0.8("a")
  })
})


# assign_crayon_styles ----------------------------------------------------------------

test_that("`assign_crayon_styles()` snapshot test", {
  # Called from `.onLoad()`, it assigns in the namespace, which is locked after loading.
  # Check its effect: the placeholders are replaced with functions that paste their input.
  styles <- list(
    crayon_underline, crayon_italic, crayon_red, crayon_yellow,
    crayon_bold, crayon_grey_0.6, crayon_grey_0.8
  )
  num_colors(forget = TRUE)
  for (style in styles) {
    expect_equal(style("a", "b"), "ab")
  }
})
