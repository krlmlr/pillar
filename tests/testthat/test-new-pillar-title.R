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

test_that("titles that fit are formatted without their attributes", {
  expect_identical(format(new_pillar_title(c(x = "abc")), width = 3), style_title("abc"))
  expect_identical(format(new_pillar_title(factor("abc")), width = 3), style_title("abc"))
})

test_that("width of a title does not count escape sequences", {
  expect_equal(get_width(new_pillar_title("\033[31mred\033[39m")), 3L)
})

test_that("width of a title is that of its converted text", {
  title <- "caf\xe9"
  Encoding(title) <- "latin1"
  expect_equal(get_width(new_pillar_title(title)), get_extent(paste0(title)))
})
