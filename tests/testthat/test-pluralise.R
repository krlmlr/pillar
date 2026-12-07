# pluralise ---------------------------------------------------------------------------

test_that("`pluralise()` snapshot test", {
  expect_snapshot({
    pluralise("Column(s) [is](are) missing.", "x")
    pluralise("Column(s) [is](are) missing.", c("x", "y"))
    pluralise("Column(s) [is](are) missing.", character())
  })
})


# pluralise_n -------------------------------------------------------------------------

test_that("`pluralise_n()` snapshot test", {
  expect_snapshot({
    pluralise_n("Row(s) [is](are) missing.", 1)
    pluralise_n("Row(s) [is](are) missing.", 2)
    pluralise_n("Row(s) [is](are) missing.", 0)
    pluralise_n("keeps (this text) and [that text]", 1)
  })
  expect_snapshot(error = TRUE, {
    pluralise_n("row(s)", -1)
  })
})
