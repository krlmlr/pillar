# get_extent --------------------------------------------------------------------------

test_that("`get_extent()` snapshot test", {
  expect_snapshot({
    get_extent(c("a", "abc", ""))
    get_extent(style_bold("abc"))
    get_extent(NA_character_)
  })
})

test_that("`get_extent()` snapshot test for wide characters", {
  skip_if(!l10n_info()$`UTF-8`)

  expect_snapshot({
    get_extent("\u6210\u4ea4")
  })
})


# get_max_extent ----------------------------------------------------------------------

test_that("`get_max_extent()` snapshot test", {
  expect_snapshot({
    get_max_extent(c("a", "abc", ""))
    get_max_extent(character())
    get_max_extent(c("ab", NA))
  })
})


# align -------------------------------------------------------------------------------

test_that("`align()` snapshot test", {
  expect_snapshot({
    align(c("a", "abc"))
    align(c("a", "abc"), align = "right")
    align(c("a", "abc"), width = 5, space = ".")
    align(c("a", "abcdef"), width = 3)
  })
})


# align_impl --------------------------------------------------------------------------

test_that("`align_impl()` snapshot test", {
  expect_snapshot({
    align_impl(c("a", "abc"), 4, "left", " ", c(1L, 3L))
    align_impl(c("a", "abc"), 4, "right", "_", c(1L, 3L))
  })
})
