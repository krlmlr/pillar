# .onLoad -----------------------------------------------------------------------------

test_that("`.onLoad()` works", {
  # Not called directly: it changes the namespace, which is locked after loading.
  # Check its effects instead.
  ns <- ns_env("pillar")
  expect_false(env_has(ns, "strrep"))
  expect_identical(strrep, base::strrep)
  skip_if_not_installed("knitr")
  expect_identical(
    getS3method("knit_print", "pillar_squeezed_colonnade", envir = asNamespace("knitr")),
    knit_print.pillar_squeezed_colonnade
  )
  skip_if_not_installed("scales")
  expect_identical(
    getS3method("rescale", "pillar_num", envir = asNamespace("scales")),
    rescale.pillar_num
  )
  skip_if_not_installed("ggplot2")
  expect_identical(
    getS3method("scale_type", "pillar_num", envir = asNamespace("ggplot2")),
    scale_type.pillar_num
  )
})


# activate_debugme --------------------------------------------------------------------

test_that("`activate_debugme()` snapshot test", {
  withr::local_envvar(DEBUGME = "foo")

  expect_snapshot({
    activate_debugme()
    Sys.getenv("DEBUGME")
  })

  withr::local_envvar(DEBUGME = "")

  expect_snapshot({
    activate_debugme(level = 4)
    Sys.getenv("DEBUGME")
  })
})


# deactivate_debugme ------------------------------------------------------------------

test_that("`deactivate_debugme()` snapshot test", {
  withr::local_envvar(DEBUGME = "foo,!!pillar")

  expect_snapshot({
    deactivate_debugme()
    Sys.getenv("DEBUGME")
  })
})


# get_debugme -------------------------------------------------------------------------

test_that("`get_debugme()` snapshot test", {
  withr::local_envvar(DEBUGME = "foo,!!pillar")

  expect_snapshot({
    get_debugme()
  })
})


# set_debugme -------------------------------------------------------------------------

test_that("`set_debugme()` snapshot test", {
  withr::local_envvar(DEBUGME = "")

  expect_snapshot({
    set_debugme("!!pillar")
    Sys.getenv("DEBUGME")
  })
})


# remove_from_logging -----------------------------------------------------------------

test_that("`remove_from_logging()` snapshot test", {
  expect_snapshot({
    remove_from_logging("foo,!!pillar")
    remove_from_logging("foo,pillar,bar")
    remove_from_logging("foo,bar")
    remove_from_logging("")
  })
})


# debug_info --------------------------------------------------------------------------

test_that("`debug_info()` snapshot test", {
  expect_snapshot({
    debug_info()
  })
})


# get_pkgname -------------------------------------------------------------------------

test_that("`get_pkgname()` snapshot test", {
  expect_snapshot({
    get_pkgname()
  })
})
