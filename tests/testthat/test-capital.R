# pillar_capital ----------------------------------------------------------------------

test_that("`pillar_capital()` snapshot test", {
  expect_snapshot({
    pillar_capital(1:3, "title")
    get_width(pillar_capital(1:3, "a_long_title"))
    get_min_width(pillar_capital(1:3, "a_long_title"))
  })
})


# new_pillar_capital ------------------------------------------------------------------

test_that("`new_pillar_capital()` snapshot test", {
  expect_snapshot({
    capital <- new_pillar_capital(new_pillar_title("title"), new_pillar_type("a"))
    class(capital)
    names(capital)
    get_width(capital)
    get_min_width(capital)
  })
})


# format.pillar_capital ---------------------------------------------------------------

test_that("`format.pillar_capital()` snapshot test", {
  expect_snapshot({
    format(pillar_capital(1:3, "title"), width = 5)
    format(pillar_capital(1:3, "a_long_title"), width = 6)
    format(pillar_capital(1:3), width = 5)
  })
})
