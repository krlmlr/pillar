test_that("can format new_pillar_title()", {
  expect_equal(
    format(new_pillar_title(tick_if_needed(c("a", "b c")))),
    format_full_pillar_title(tick_if_needed(c("a", "b c")))
  )
  expect_equal(
    format(new_pillar_title(names(mtcars))),
    format_full_pillar_title(names(mtcars))
  )
})

test_that("titles are left-adjusted", {
  expect_equal(
    get_extent(format(new_pillar_title(c("ab", "c")))),
    c(2, 2)
  )
  expect_equal(
    format(new_pillar_title(c("ab", "c"))),
    style_title(c("ab", "c "))
  )
})

test_that("titles are shortened only if they do not fit", {
  title <- new_pillar_title("`a b c`")
  expect_equal(get_width(title), 7L)
  expect_equal(format(title, width = 7), style_title("`a b c`"))
  expect_equal(format(title, width = Inf), style_title("`a b c`"))
  expect_equal(format(title, width = 6), style_title(paste0("a b c", get_ellipsis())))
})

test_that("titles that fit are converted like those that do not", {
  title <- "caf\xe9"
  Encoding(title) <- "latin1"
  out <- format(new_pillar_title(title))
  expect_equal(Encoding(out), Encoding(paste0(title)))
  expect_equal(out, style_title(paste0(title)))
})

test_that("titles that are not character are formatted as before", {
  expect_equal(format(new_pillar_title(factor("abc"))), style_title("abc"))

  # is.na() warns about symbols when looking for titles to shorten
  title <- suppressWarnings(new_pillar_title(quote(abc)))
  expect_warning(out <- format(title), "is.na")
  expect_equal(out, style_title("abc"))
})

test_that("width of a title does not count escape sequences", {
  expect_equal(get_width(new_pillar_title("\033[31mred\033[39m")), 3L)
})

test_that("width of a title is that of its converted text", {
  # The character is shown as <e9> here
  withr::local_locale(LC_CTYPE = "C")
  title <- "caf\xe9"
  Encoding(title) <- "latin1"
  expect_equal(get_width(new_pillar_title(title)), get_extent(paste0(title)))
})
