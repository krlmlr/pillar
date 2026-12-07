# expect_known_display ----------------------------------------------------------------

test_that("`expect_known_display()` snapshot test", {
  expect_snapshot(error = TRUE, {
    expect_known_display(pillar(1:3), "file.txt")
  })
})
