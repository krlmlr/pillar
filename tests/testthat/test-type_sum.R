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
