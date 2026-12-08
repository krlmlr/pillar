# char --------------------------------------------------------------------------------

test_that("`char()` snapshot test", {
  expect_snapshot({
    char(c("abc", "defghi"))
    char(c("abc", "defghi"), min_chars = 5, shorten = "mid")
    class(char("a"))
  })
  expect_error(char(1))
  expect_snapshot(error = TRUE, {
    char("a", shorten = "middle")
  })
})


# vec_ptype_full.pillar_char ----------------------------------------------------------

test_that("`vec_ptype_full.pillar_char()` snapshot test", {
  expect_snapshot({
    vctrs::vec_ptype_full(char("a"))
    vctrs::vec_ptype_full(char("a", min_chars = 5, shorten = "front"))
  })
})


# vec_ptype_abbr.pillar_char ----------------------------------------------------------

test_that("`vec_ptype_abbr.pillar_char()` snapshot test", {
  expect_snapshot({
    vctrs::vec_ptype_abbr(char("a"))
    vctrs::vec_ptype_abbr(char("a", min_chars = 5))
  })
})


# format.pillar_char ------------------------------------------------------------------

test_that("`format.pillar_char()` snapshot test", {
  expect_snapshot({
    format(char(c("abc", "defghi", NA)))
    format(char(c("abc", "defghi", NA)), trim = TRUE)
  })
})


# set_char_opts -----------------------------------------------------------------------

test_that("`set_char_opts()` snapshot test", {
  expect_snapshot({
    attributes(set_char_opts("a", min_chars = 5, shorten = "front"))
    attributes(set_char_opts("a"))
  })
  expect_snapshot(error = TRUE, {
    set_char_opts("a", shorten = "middle")
  })
})


# format.pillar_char_attr -------------------------------------------------------------

test_that("`format.pillar_char_attr()` snapshot test", {
  expect_snapshot({
    format(attr(char("a"), "pillar"))
    format(attr(char("a", min_chars = 5), "pillar"))
    format(attr(char("a", shorten = "back"), "pillar"))
    format(attr(char("a", shorten = "front"), "pillar"))
    format(attr(char("a", min_chars = 5, shorten = "mid"), "pillar"))
  })
})


# vec_ptype2.pillar_char.pillar_char --------------------------------------------------

test_that("`vec_ptype2.pillar_char.pillar_char()` snapshot test", {
  expect_snapshot({
    vctrs::vec_ptype2(char("a", min_chars = 5), char("b"))
    vctrs::vec_c(char("a", min_chars = 5), char("b"))
  })
})


# vec_ptype2.pillar_char.character ----------------------------------------------------

test_that("`vec_ptype2.pillar_char.character()` snapshot test", {
  expect_snapshot({
    vctrs::vec_ptype2(char("a", min_chars = 5), "b")
    vctrs::vec_c(char("a", min_chars = 5), "b")
  })
})


# vec_ptype2.character.pillar_char ----------------------------------------------------

test_that("`vec_ptype2.character.pillar_char()` snapshot test", {
  expect_snapshot({
    vctrs::vec_ptype2("a", char("b", min_chars = 5))
    vctrs::vec_c("a", char("b", min_chars = 5))
  })
})


# vec_cast.pillar_char.pillar_char ----------------------------------------------------

test_that("`vec_cast.pillar_char.pillar_char()` snapshot test", {
  expect_snapshot({
    vctrs::vec_cast(char("a", min_chars = 7), char("b", min_chars = 5))
    vctrs::vec_cast(char("a", shorten = "front"), char("b"))
  })
  expect_snapshot(error = TRUE, {
    vctrs::vec_cast(char("a", shorten = "front"), char("b", shorten = "back"))
  })
})


# vec_cast.character.pillar_char ------------------------------------------------------

test_that("`vec_cast.character.pillar_char()` snapshot test", {
  expect_snapshot({
    vctrs::vec_cast(char(c("a", "b"), min_chars = 5), character())
  })
})


# vec_cast.pillar_char.character ------------------------------------------------------

test_that("`vec_cast.pillar_char.character()` snapshot test", {
  expect_snapshot({
    vctrs::vec_cast(c("a", "b"), char(character(), min_chars = 5))
  })
})
