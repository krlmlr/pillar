# obj_sum ----------------------------------------------------------------

test_that("forwards to vec_ptype_abbr() for S4", {
  x <- methods::setClass("A")
  expect_equal(obj_sum(x), vec_ptype_abbr(x))
})

test_that("forwards to vec_ptype_abbr() for S3", {
  x <- structure(list(), class = c("a", "b", "c"))
  expect_equal(obj_sum(x), vec_ptype_abbr(x))
})

test_that("NULL handled specially", {
  expect_equal(obj_sum(NULL), "NULL")
})

test_that("data frames and common data vectors have size summary", {
  local_override_size_sum()

  expect_obj_sum_is_ptype <- function(x) {
    obj_sum <- obj_sum(x)
    attr(obj_sum, "short") <- NULL

    ptype <- vec_ptype_abbr(x, suffix_shape = FALSE)

    expect_equal(obj_sum, !!paste_with_space_if_needed(ptype, size_sum(x)))
  }

  expect_obj_sum_is_ptype(mtcars)
  expect_obj_sum_is_ptype(factor(1:3))
  expect_obj_sum_is_ptype(ordered(1:3))
  expect_obj_sum_is_ptype(Sys.Date() + 1:3)
  expect_obj_sum_is_ptype(Sys.time() + 1:3)
  expect_obj_sum_is_ptype(Sys.time() - Sys.time() + 1:3)
  expect_obj_sum_is_ptype(as.POSIXlt(Sys.time() + 1:3))
  expect_obj_sum_is_ptype(list(1, 2:3))
  expect_obj_sum_is_ptype(matrix(1:10, ncol = 2))
  expect_obj_sum_is_ptype(Titanic)
  expect_obj_sum_is_ptype(as_override_size_sum(1:3))
})

test_that("object summary has short version", {
  local_override_size_sum()

  expect_obj_sum_short_is_ptype <- function(x, suffix = "") {
    obj_sum <- attr(obj_sum(x), "short")

    ptype <- vec_ptype_abbr(x, suffix_shape = FALSE)

    expect_equal(obj_sum, !!paste0(ptype, suffix))
  }

  expect_obj_sum_short_is_ptype(mtcars)
  expect_obj_sum_short_is_ptype(factor(1:3))
  expect_obj_sum_short_is_ptype(ordered(1:3))
  expect_obj_sum_short_is_ptype(Sys.Date() + 1:3)
  expect_obj_sum_short_is_ptype(Sys.time() + 1:3)
  expect_obj_sum_short_is_ptype(Sys.time() - Sys.time() + 1:3)
  expect_obj_sum_short_is_ptype(as.POSIXlt(Sys.time() + 1:3))
  expect_obj_sum_short_is_ptype(list(1, 2:3))
  expect_obj_sum_short_is_ptype(matrix(1:10, ncol = 2), paste0("[", symbol$ellipsis, "]"))
  expect_obj_sum_short_is_ptype(Titanic, paste0("[", symbol$ellipsis, "]"))
  expect_obj_sum_short_is_ptype(as_override_size_sum(1:3))
})


# type_sum ----------------------------------------------------------------

test_that("less common objects get abbreviations", {
  expect_equal(type_sum(environment()), "env")
  expect_equal(type_sum(environment), "fn")
  expect_equal(type_sum(list), "fn")
  expect_equal(type_sum(quote(foo)), "sym")
  expect_equal(type_sum(expr()), "missing")
})

test_that("abbreviations of vectors without a class agree with vctrs", {
  xs <- list(
    logical(), NA, 1L, 1, 1i, "a", raw(1), list(), list(1),
    c(a = 1), list(a = 1), structure(list(1), names = ""),
    structure(1:3, foo = "bar"),
    array(1:2, 2), matrix(1:4, 2), array(1:8, c(2, 2, 2)),
    matrix(list(1), dimnames = list("a", "b"))
  )
  for (x in xs) {
    expect_identical(type_sum(!!x), vec_ptype_abbr(x))
    expect_identical(
      attr(obj_sum(!!x), "short"),
      paste0(
        vec_ptype_abbr(x, suffix_shape = FALSE),
        if (is.array(x)) paste0("[", symbol$ellipsis, "]")
      )
    )
  }
})

test_that("vec_ptype_abbr() methods for implicit classes are respected", {
  local_bindings(
    vec_ptype_abbr.integer = function(x, ...) "my_int",
    vec_ptype_abbr.numeric = function(x, ...) "my_num",
    vec_ptype_abbr.list = function(x, ...) "my_lst",
    .env = globalenv()
  )
  expect_identical(type_sum(1L), "my_int")
  # The implicit class, not the type
  expect_identical(type_sum(1), "my_num")
  expect_identical(type_sum("a"), "chr")
  expect_identical(type_sum(list(a = 1)), "named my_lst")
  expect_identical(as.vector(obj_sum(1:3)), "my_int [3]")
})

test_that("a vec_ptype_abbr() default method in the global environment is respected", {
  local_bindings(vec_ptype_abbr.default = function(x, ...) "my_dflt", .env = globalenv())
  expect_identical(type_sum(1L), "my_dflt")
})

test_that("registered vec_ptype_abbr() methods for implicit classes are respected", {
  # local_methods() only assigns in the global environment
  vctrs <- asNamespace("vctrs")
  withr::defer(rm("vec_ptype_abbr.character", envir = vctrs[[".__S3MethodsTable__."]]))
  registerS3method("vec_ptype_abbr", "character", function(x, ...) "my_chr", vctrs)
  expect_identical(type_sum("a"), "my_chr")
})
