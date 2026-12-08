# expect_known_display ----------------------------------------------------------------

test_that("expect_known_display() is defunct", {
  expect_error(
    expect_known_display(1, tempfile()),
    class = "lifecycle_error_deprecated"
  )
})
