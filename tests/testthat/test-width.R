# get_width ---------------------------------------------------------------------------

test_that("`get_width()` snapshot test", {
  expect_snapshot({
    get_width(set_width(1, 5))
    get_width(1)
  })
})


# set_width ---------------------------------------------------------------------------

test_that("`set_width()` snapshot test", {
  expect_snapshot({
    set_width("a", 5)
    set_width("a", 5.7)
    set_width("a", Inf)
    set_width("a", NULL)
  })
})


# get_widths --------------------------------------------------------------------------

test_that("`get_widths()` snapshot test", {
  expect_snapshot({
    get_widths(list(set_width("a", 1), set_width("b", 4)))
  })
})


# get_min_width -----------------------------------------------------------------------

test_that("`get_min_width()` snapshot test", {
  expect_snapshot({
    get_min_width(set_min_width(set_width("a", 5), 2))
    get_min_width(set_width("a", 5))
    get_min_width("a")
  })
})


# set_min_width -----------------------------------------------------------------------

test_that("`set_min_width()` snapshot test", {
  expect_snapshot({
    set_min_width("a", 3)
    set_min_width("a", NULL)
  })
})


# get_min_widths ----------------------------------------------------------------------

test_that("`get_min_widths()` snapshot test", {
  expect_snapshot({
    get_min_widths(list(set_min_width("a", 1), set_width("b", 4)))
  })
})
