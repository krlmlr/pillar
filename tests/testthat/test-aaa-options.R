# make_option_impl --------------------------------------------------------------------

test_that("`make_option_impl()` snapshot test", {
  env <- new_environment(parent = ns_env("pillar"))
  opt <- make_option_impl(getOption("pillar.test_make_option_impl", default = 3L), env = env)
  expect_setequal(
    env_names(env),
    paste0(c("get", "set", "local"), "_pillar_option_test_make_option_impl")
  )
  expect_equal(opt(), 3L)
  local({
    expect_null(opt(5L, local = TRUE))
    expect_equal(opt(), 5L)
    expect_equal(env$get_pillar_option_test_make_option_impl(), 5L)
  })
  expect_equal(opt(), 3L)
  expect_snapshot(error = TRUE, {
    opt(local = TRUE)
  })
})
