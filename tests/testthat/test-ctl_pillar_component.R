test_that("new_pillar_component() sets integer widths", {
  x <- new_pillar_component(list("a"), width = 3)
  expect_s3_class(x, "pillar_component", exact = TRUE)
  expect_identical(attr(x, "width"), 3L)
  expect_identical(attr(x, "min_width"), 3L)

  x <- new_pillar_component(list("a"), width = 3, min_width = 2)
  expect_identical(attr(x, "min_width"), 2L)
})

test_that("new_pillar_component() keeps other attributes", {
  x <- structure(list(n = "a"), foo = 1)
  expect_identical(
    unclass(new_pillar_component(x, width = 3)),
    structure(list(n = "a"), foo = 1, width = 3L, min_width = 3L)
  )
})

test_that("new_pillar_component() checks its input", {
  expect_error(new_pillar_component("a", width = 1), "is_bare_list(x) is not TRUE", fixed = TRUE)
  expect_error(new_pillar_component(list(1, 2), width = 1), "length(x) == 1 is not TRUE", fixed = TRUE)
  expect_error(new_pillar_component(list(1), width = 1.5), "is_integerish(width) is not TRUE", fixed = TRUE)
  expect_error(new_pillar_component(list(1), width = 1:2), "length(width) == 1L is not TRUE", fixed = TRUE)
  expect_error(
    new_pillar_component(list(1), width = 1, min_width = "a"),
    "is_integerish(min_width) is not TRUE",
    fixed = TRUE
  )
  expect_error(
    new_pillar_component(list(1), width = 1, min_width = 1:2),
    "length(min_width) == 1L is not TRUE",
    fixed = TRUE
  )
  expect_error(new_pillar_component(list(1), width = 1, foo = 2), class = "rlib_error_dots_nonempty")
})
