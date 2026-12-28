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

# Legacy tests ------------------------------------------------------------------------

test_that("title ticks without width restriction", {
  expect_equal(tick_if_needed("proper_title"), "proper_title")
  expect_equal(tick_if_needed("needs ticks"), "`needs ticks`")
  expect_equal(tick_if_needed("'ticks'"), "`'ticks'`")
  expect_equal(tick_if_needed("embedded\nnewline"), "`embedded\\nnewline`")
})

test_that("title ticks and width with footnote", {
  skip_if(!cli::is_utf8_output())

  expect_snapshot({
    format_title("proper_title", 15)
    format_title("proper_title", 12)
    format_title("proper_title", 10)
    format_title("`a b`", 6)
    format_title("`a b`", 5)
    format_title("`a b`", 4)
    format_title("`a b`", 3)
  })
})

test_that("title ticks and width", {
  expect_snapshot({
    format_title("proper_title", 15, footnote = FALSE)
    format_title("proper_title", 12, footnote = FALSE)
    format_title("proper_title", 10, footnote = FALSE)
    format_title("`a b`", 6, footnote = FALSE)
    format_title("`a b`", 5, footnote = FALSE)
    format_title("`a b`", 4, footnote = FALSE)
    format_title("`a b`", 3, footnote = FALSE)
    format_title("`a b`", 3, footnote = FALSE)
  })
})
