# new_tbl -----------------------------------------------------------------------------

test_that("`new_tbl()` snapshot test", {
  expect_snapshot({
    new_tbl()
    new_tbl(list(a = 1:3))
    class(new_tbl(list(a = 1:3), class = "foo"))
    nrow(new_tbl(n = 5L))
  })
})


# as_tbl ------------------------------------------------------------------------------

test_that("`as_tbl()` snapshot test", {
  expect_snapshot({
    class(as_tbl(data.frame(a = 1)))
  })
  expect_snapshot(error = TRUE, {
    as_tbl(1)
  })
})


# as_tbl.data.frame -------------------------------------------------------------------

test_that("`as_tbl.data.frame()` snapshot test", {
  expect_snapshot({
    class(as_tbl.data.frame(data.frame(a = 1)))
    class(as_tbl.data.frame(new_tbl(list(a = 1), class = "foo")))
  })
})
