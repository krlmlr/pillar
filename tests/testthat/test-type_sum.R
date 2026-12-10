# type_sum ----------------------------------------------------------------------------

test_that("`type_sum()` snapshot test", {
  expect_snapshot({
    type_sum(1:3)
    type_sum(c(1.5, 2))
    type_sum("a")
    type_sum(TRUE)
    type_sum(Sys.Date())
    type_sum(list(1))
    type_sum(trees)
  })
})


# type_sum.ordered --------------------------------------------------------------------

test_that("`type_sum.ordered()` snapshot test", {
  expect_snapshot({
    type_sum(ordered(c("a", "b")))
  })
})


# type_sum.factor ---------------------------------------------------------------------

test_that("`type_sum.factor()` snapshot test", {
  expect_snapshot({
    type_sum(factor(c("a", "b")))
  })
})


# type_sum.default --------------------------------------------------------------------

test_that("`type_sum.default()` snapshot test", {
  expect_snapshot({
    type_sum(mean)
    type_sum(sum)
    type_sum(globalenv())
    type_sum(quote(a))
    type_sum(quote(expr = ))
    type_sum(quote(a + b))
    type_sum(NULL)
    type_sum(structure(1, pillar = list(label = "lbl")))
  })
})


# vec_ptype_abbr.pillar_empty_col -----------------------------------------------------

test_that("`vec_ptype_abbr.pillar_empty_col()` snapshot test", {
  expect_snapshot({
    vctrs::vec_ptype_abbr(new_empty_col_sentinel(1:3))
    vctrs::vec_ptype_abbr(new_empty_col_sentinel(trees))
  })
})


# obj_sum -----------------------------------------------------------------------------

test_that("`obj_sum()` snapshot test", {
  expect_snapshot({
    obj_sum(1:3)
    obj_sum(trees)
    obj_sum(list(1, 2))
    obj_sum(mean)
  })
})


# obj_sum.default ---------------------------------------------------------------------

test_that("`obj_sum.default()` snapshot test", {
  expect_snapshot({
    obj_sum(c(1.5, 2))
    obj_sum(matrix(1:6, nrow = 2))
    obj_sum(Titanic)
    obj_sum(NULL)
    obj_sum(quote(a))
  })
})


# obj_sum.AsIs ------------------------------------------------------------------------

test_that("`obj_sum.AsIs()` snapshot test", {
  expect_snapshot({
    obj_sum(I(1:3))
    obj_sum(I(list(1, 2)))
  })
})


# size_sum ----------------------------------------------------------------------------

test_that("`size_sum()` snapshot test", {
  expect_snapshot({
    size_sum(1:3)
    size_sum(trees)
    size_sum(Titanic)
  })
})


# size_sum.default --------------------------------------------------------------------

test_that("`size_sum.default()` snapshot test", {
  expect_snapshot({
    size_sum(matrix(1:6, nrow = 2))
    size_sum(mean)
    size_sum(NULL)
  })
})

# Legacy tests ------------------------------------------------------------------------

test_that("works with glimpse", {
  local_override_type_sum()

  foo <- as_override_type_sum_asis(2011:2013)
  bar <- as_override_type_sum_custom(2011:2013)
  expect_equal(unclass(type_sum(foo)), "AsIs")
  expect_equal(unclass(type_sum(bar)), "VeryLong")

  expect_snapshot({
    glimpse(new_tbl(list(foo = foo, bar = bar)))
  })
})

test_that("can override", {
  local_override_type_sum()

  foo <- as_override_type_sum_asis(2011:2013)
  bar <- as_override_type_sum_custom(2011:2013)

  expect_snapshot({
    new_tbl(list(foo = foo, bar = bar))
    options(width = 13)
    new_tbl(list(foo = foo, bar = bar))
  })
})

test_that("type_sum(), obj_sum() and size_sum() pass extra arguments to methods", {
  local_methods(
    type_sum.pillar_dots = function(x, ..., suffix = "") {
      paste0("dots", suffix)
    },
    obj_sum.pillar_dots = function(x, ..., suffix = "") {
      paste0("obj", suffix)
    },
    size_sum.pillar_dots = function(x, ..., suffix = "") {
      paste0("[size", suffix, "]")
    }
  )

  x <- structure(1:3, class = "pillar_dots")

  expect_equal(type_sum(x), "dots")
  expect_equal(type_sum(x, suffix = "!"), "dots!")
  expect_equal(obj_sum(x), "obj")
  expect_equal(obj_sum(x, suffix = "!"), "obj!")
  expect_equal(size_sum(x), "[size]")
  expect_equal(size_sum(x, suffix = "!"), "[size!]")
})

test_that("built-in methods accept and ignore extra arguments", {
  expect_equal(type_sum(1:3, foo = "bar"), type_sum(1:3))
  expect_equal(type_sum(factor("a"), foo = "bar"), "fct")
  expect_equal(obj_sum(1:3, foo = "bar"), obj_sum(1:3))
  expect_equal(obj_sum(I(1:3), foo = "bar"), obj_sum(I(1:3)))
  expect_equal(size_sum(1:3, foo = "bar"), size_sum(1:3))
})
