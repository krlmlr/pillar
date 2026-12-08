# format_title ------------------------------------------------------------------------

test_that("`format_title()` snapshot test", {
  expect_snapshot({
    format_title("abc", Inf)
    format_title("abcdef", 4, footnote = FALSE)
    format_title("`a b c d`", 5, footnote = FALSE)
    format_title(c("a", "abc"), Inf)
  })
})

test_that("`format_title()` snapshot test for the footnote mark", {
  skip_if(!l10n_info()$`UTF-8`)

  expect_snapshot({
    format_title("abcdef", 4)
  })
})


# tick_names_if_needed ----------------------------------------------------------------

test_that("`tick_names_if_needed()` snapshot test", {
  expect_snapshot({
    tick_names_if_needed(c(a = 1, `a b` = 2, `1` = 3))
    tick_names_if_needed(1:2)
  })
})


# tick_if_needed ----------------------------------------------------------------------

test_that("`tick_if_needed()` snapshot test", {
  expect_snapshot({
    tick_if_needed(c("a", "a b", "1", "if", NA))
    tick_if_needed(NULL)
  })
})


# is_syntactic ------------------------------------------------------------------------

test_that("`is_syntactic()` snapshot test", {
  expect_snapshot({
    is_syntactic(c("a", "a b", "1", "if", ".a", NA))
    is_syntactic(NULL)
  })
})


# is_ambiguous_string -----------------------------------------------------------------

test_that("`is_ambiguous_string()` snapshot test", {
  expect_snapshot({
    is_ambiguous_string(c("a", "", " a", "a ", "a\\b", "a\"b", NA))
  })
})


# tick --------------------------------------------------------------------------------

test_that("`tick()` snapshot test", {
  expect_snapshot({
    tick(c("a", "a b", "a`b", NA))
  })
})
