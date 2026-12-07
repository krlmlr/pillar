# scoped_lifecycle_silence ------------------------------------------------------------

test_that("`scoped_lifecycle_silence()` snapshot test", {
  local({
    scoped_lifecycle_silence()
    expect_equal(getOption("lifecycle_verbosity"), "quiet")
  })
})


# with_lifecycle_silence --------------------------------------------------------------

test_that("`with_lifecycle_silence()` snapshot test", {
  expect_equal(with_lifecycle_silence(getOption("lifecycle_verbosity")), "quiet")
})


# scoped_lifecycle_warnings -----------------------------------------------------------

test_that("`scoped_lifecycle_warnings()` snapshot test", {
  local({
    scoped_lifecycle_warnings()
    expect_equal(getOption("lifecycle_verbosity"), "warning")
  })
})


# with_lifecycle_warnings -------------------------------------------------------------

test_that("`with_lifecycle_warnings()` snapshot test", {
  expect_equal(with_lifecycle_warnings(getOption("lifecycle_verbosity")), "warning")
})


# scoped_lifecycle_errors -------------------------------------------------------------

test_that("`scoped_lifecycle_errors()` snapshot test", {
  local({
    scoped_lifecycle_errors()
    expect_equal(getOption("lifecycle_verbosity"), "error")
  })
})


# with_lifecycle_errors ---------------------------------------------------------------

test_that("`with_lifecycle_errors()` snapshot test", {
  expect_equal(with_lifecycle_errors(getOption("lifecycle_verbosity")), "error")
})


# signal_superseded -------------------------------------------------------------------

test_that("`signal_superseded()` snapshot test", {
  expect_snapshot({
    signal_superseded()
    signal_superseded("1.0.0", "foo()")
  })
})


# foreign_caller_env ------------------------------------------------------------------

test_that("`foreign_caller_env()` snapshot test", {
  my_env <- new_environment(parent = ns_env("pillar"))
  inner <- function(env) foreign_caller_env(env)
  mid <- function(env) inner(env)
  environment(inner) <- my_env
  environment(mid) <- my_env
  env_bind(my_env, inner = inner)
  outer <- function() {
    list(current_env(), mid(my_env))
  }
  out <- outer()
  expect_identical(out[[2]], out[[1]])
})
