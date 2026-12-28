# is_vector_s3 ------------------------------------------------------------------------

test_that("`is_vector_s3()` snapshot test", {
  expect_snapshot(error = TRUE, {
    is_vector_s3(1)
  })
})
