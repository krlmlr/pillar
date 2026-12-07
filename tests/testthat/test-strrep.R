# strrep_compat -----------------------------------------------------------------------

test_that("`strrep_compat()` snapshot test", {
  expect_snapshot({
    strrep_compat("ab", 0:3)
    strrep_compat("-", c(2, NA))
  })
})
