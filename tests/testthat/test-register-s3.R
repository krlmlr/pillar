# s3_register -------------------------------------------------------------------------

test_that("`s3_register()` snapshot test", {
  method <- function(x) "registered"
  expect_null(s3_register("pillar::type_sum", "pillar_test_s3_register", method))
  expect_equal(type_sum(structure(1, class = "pillar_test_s3_register")), "registered")
  expect_snapshot(error = TRUE, {
    s3_register("type_sum", "pillar_test_s3_register", method)
    s3_register("pillar::type_sum", c("a", "b"), method)
  })
})


# .rlang_s3_register_compat -----------------------------------------------------------

test_that("`.rlang_s3_register_compat()` snapshot test", {
  expect_true(.rlang_s3_register_compat("is_installed")("pillar"))
  expect_identical(.rlang_s3_register_compat("is_interactive"), rlang::is_interactive)
  expect_identical(.rlang_s3_register_compat("abort"), rlang::abort)
  expect_identical(.rlang_s3_register_compat("warn"), rlang::warn)
  expect_identical(.rlang_s3_register_compat("inform"), rlang::inform)

  local_options(rlang_interactive = TRUE)
  expect_true(.rlang_s3_register_compat("is_interactive", try_rlang = FALSE)())
  expect_snapshot({
    .rlang_s3_register_compat("inform", try_rlang = FALSE)(c("a", "b"))
    .rlang_s3_register_compat("warn", try_rlang = FALSE)(c("a", "b"))
  })
  expect_snapshot(error = TRUE, {
    .rlang_s3_register_compat("abort", try_rlang = FALSE)(c("a", "b"))
    .rlang_s3_register_compat("unknown")
  })
})
