# new_pillar_title --------------------------------------------------------------------

test_that("`new_pillar_title()` snapshot test", {
  expect_snapshot({
    new_pillar_title("title")
    new_pillar_title(NULL)
    new_pillar_title("")
    new_pillar_title(NA_character_)
    get_min_width(new_pillar_title("a_very_long_title_for_a_pillar"))
  })
})


# get_min_title_width -----------------------------------------------------------------

test_that("`get_min_title_width()` snapshot test", {
  expect_snapshot({
    get_min_title_width(10)
    get_min_title_width(30)
    withr::with_options(list(pillar.min_title_chars = 5), get_min_title_width(30))
    withr::with_options(list(pillar.min_title_chars = Inf), get_min_title_width(30))
  })
  expect_snapshot(error = TRUE, {
    withr::with_options(list(pillar.min_title_chars = -1), get_min_title_width(30))
  })
})


# format.pillar_title -----------------------------------------------------------------

test_that("`format.pillar_title()` snapshot test", {
  local_utf8(FALSE)

  expect_snapshot({
    format(new_pillar_title("title"))
    format(new_pillar_title("a_long_title"), width = 6)
    format(new_pillar_title("a_long_title"), width = 6, footnote_idx = 2L)
    format(new_pillar_title("a b"))
    format(new_pillar_title(NULL))
  })
})


# Legacy tests ------------------------------------------------------------------------

test_that("with and without title", {
  expect_snapshot({
    pillar(add_special(10^(1:6)))
    pillar(add_special(10^(1:6)), title = "crayon")
    pillar(add_special(10^(1:6)), title = "short")
    pillar(add_special(10^(1:6)), title = "somewhat_wider")
    pillar(add_special(10^(1:6)), title = "exactly_fifteen")
    pillar(add_special(10^(1:6)), title = "absolutely_breaking_all_sensible_boundaries", width = 18)
  })
})

test_that("ellipsis has width 1", {
  expect_equal(get_extent(get_ellipsis()), 1)
})
