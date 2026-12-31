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

test_that("single titles are converted", {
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

test_that("width of several titles is that of the padded text", {
  withr::local_locale(LC_CTYPE = "C")
  title <- "caf\xe9"
  Encoding(title) <- "latin1"
  title <- new_pillar_title(c(title, "abcdefghij"))
  expect_equal(get_width(title), get_max_extent(format(title)))
})

test_that("titles changed in a ctl_new_pillar() method are shortened", {
  local_methods(
    ctl_new_pillar.foo = function(controller, x, width, ..., title = NULL) {
      out <- NextMethod()
      out$title[[1]][[1]] <- "a longer title"
      out
    }
  )

  x <- new_tbl(list(a = 1:2, b = 3:4), class = "foo")
  short <- paste0(get_ellipsis(), superdigit(1))
  expect_equal(
    as.character(tbl_format_setup(x, width = 30)$body),
    c(paste0("     ", short, "    ", short), "  <int> <int>", "1     1     3", "2     2     4")
  )
})

test_that("titles changed in a ctl_new_pillar() method fit in focus columns", {
  local_methods(
    ctl_new_pillar.foo = function(controller, x, width, ..., title = NULL) {
      out <- NextMethod()
      out$title[[1]][[1]] <- "changed_long_title"
      out
    }
  )

  x <- new_tbl(list(abc = 1:2, defg = c("aa", "bb"), h = c(1.5, 2)), class = "foo")
  expect_equal(
    as.character(tbl_format_setup(x, width = 12, focus = "h")$body),
    c(paste0("     ", get_ellipsis(), superdigit(1)), "  <dbl>", "1   1.5", "2   2  ")
  )
})

test_that("titles changed after creation are measured again", {
  x <- new_pillar_title("a")
  x[[1]] <- "a longer title"
  expect_equal(format(x, width = 5), style_title(paste0("a lo", get_ellipsis())))
})
