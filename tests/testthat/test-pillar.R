# rowidformat -------------------------------------------------------------------------

test_that("`rowidformat()` snapshot test", {
  expect_snapshot({
    rowidformat(3)
    rowidformat(12, has_title_row = TRUE, has_star = TRUE)
  })
})


# new_pillar_1e -----------------------------------------------------------------------

test_that("`new_pillar_1e()` snapshot test", {
  expect_snapshot({
    x <- new_pillar_1e(pillar_capital(1:3, "a"), pillar_shaft(1:3))
    class(x)
    names(x)
    get_width(x)
    get_width(new_pillar_1e(pillar_capital(1:3, "a"), pillar_shaft(1:3), width = 7))
  })
})


# format.pillar_1e --------------------------------------------------------------------

test_that("`format.pillar_1e()` snapshot test", {
  expect_snapshot({
    format(new_pillar_1e(pillar_capital(1:3, "a"), pillar_shaft(1:3)))
    format(new_pillar_1e(pillar_capital(1:3, "a"), pillar_shaft(1:3)), width = 8)
  })
})


# print.pillar_1e ---------------------------------------------------------------------

test_that("`print.pillar_1e()` snapshot test", {
  expect_snapshot({
    print(new_pillar_1e(pillar_capital(c("a", "bc"), "chr"), pillar_shaft(c("a", "bc"))))
  })
})


# pillar_get_width_1e -----------------------------------------------------------------

test_that("`pillar_get_width_1e()` snapshot test", {
  expect_snapshot({
    x <- new_pillar_1e(pillar_capital(1:3, "title"), pillar_shaft(1:3))
    pillar_get_width_1e(x, NULL)
    pillar_get_width_1e(x, 10)
    pillar_get_width_1e(x, 1)
    pillar_get_width_1e(set_width(x, 8), NULL)
  })
})


# pillar_format_parts -----------------------------------------------------------------

test_that("`pillar_format_parts()` snapshot test", {
  expect_snapshot({
    x <- new_pillar_1e(pillar_capital(1:3, "a"), pillar_shaft(1:3))
    pillar_format_parts(x, 6)
  })
})


# format_abbrev -----------------------------------------------------------------------

test_that("`format_abbrev()` snapshot test", {
  expect_snapshot({
    format_abbrev(1:3)
    format_abbrev(1:3, title = "a")
    format_abbrev("x", title = "a b", space = "_")
  })
})

test_that("`format_abbrev()` snapshot test for a non-breaking space", {
  skip_if(!l10n_info()$`UTF-8`)

  expect_snapshot({
    format_abbrev("x", title = "a b", space = "\u00a0")
  })
})


# format_full_pillar_title ------------------------------------------------------------

test_that("`format_full_pillar_title()` snapshot test", {
  expect_snapshot({
    format_full_pillar_title("a")
    format_full_pillar_title("a b")
  })
})
