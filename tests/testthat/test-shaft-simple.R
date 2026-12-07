# new_pillar_shaft_simple -------------------------------------------------------------

test_that("`new_pillar_shaft_simple()` snapshot test", {
  expect_snapshot({
    new_pillar_shaft_simple(c("abc", "de", NA))
    new_pillar_shaft_simple(c("abc", "de", NA), align = "right", na = "<missing>", na_indent = 2)
    shaft <- new_pillar_shaft_simple(c("abcdef", "gh"), short_formatted = c("a.f", "gh"))
    get_width(shaft)
    get_min_width(shaft)
    get_min_width(new_pillar_shaft_simple(c("abcdef", "gh"), min_width = 4))
    attr(new_pillar_shaft_simple("a", shorten = "mid"), "shorten")
  })
  expect_snapshot(error = TRUE, {
    new_pillar_shaft_simple("a", shorten = "middle")
  })
})


# format.pillar_shaft_simple ----------------------------------------------------------

test_that("`format.pillar_shaft_simple()` snapshot test", {
  expect_snapshot({
    format(new_pillar_shaft_simple(c("abcdef", "gh", NA)), width = 6)
    format(new_pillar_shaft_simple(c("abcdef", "gh", NA)), width = 4)
    format(new_pillar_shaft_simple(c("abcdef", "gh", NA), shorten = "front"), width = 4)
    format(new_pillar_shaft_simple(c("abcdef", "gh"), short_formatted = c("a.f", "gh")), width = 4)
    format(new_pillar_shaft_simple(c("abcdef", NA), align = "right", na_indent = 1), width = 8)
  })
})
