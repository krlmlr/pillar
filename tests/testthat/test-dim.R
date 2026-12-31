test_that("dim2() falls back to vec_size()", {
  expect_equal(dim2(1:3), 3)
  expect_equal(dim2(Titanic), dim(Titanic))
})

test_that("Using perceived dimensions (#167)", {
  expect_equal(dim_desc(as.POSIXlt(Sys.time() + 1:10)), "10")
  expect_equal(dim_desc(as.POSIXlt(Sys.time() + 1:17)), "17")
})

test_that("big_mark() works for large numbers", {
  expect_match(big_mark(123), "123")
  expect_match(big_mark(123456), "123.456")
  expect_match(big_mark(123456789), "123.456.789")
})

test_that("big_mark() adds a mark from 1000", {
  local_options(OutDec = ".")
  expect_identical(big_mark(c(0L, 999L)), c("0", "999"))
  expect_identical(big_mark(c(999L, 1000L, NA)), c("999", "1,000", "??"))
  expect_identical(big_mark(NA_integer_), "??")
  expect_identical(big_mark(c(3L, NA)), c("3", "??"))
  expect_identical(big_mark(-1000L), "-1,000")
  expect_identical(big_mark(c(999.9, 1000)), c("999", "1,000"))
  expect_identical(big_mark(integer()), character())
  expect_identical(big_mark(c(a = 1L)), c(a = "1"))
})

test_that("big_mark() respects the OutDec option", {
  local_options(OutDec = ",")
  expect_identical(big_mark(c(999L, 1000L)), c("999", "1.000"))
})

test_that("dim_desc() for one and more dimensions", {
  expect_identical(dim_desc(integer()), "0")
  expect_identical(dim_desc(table(a = c(1, 1, 2))), "2")
  expect_identical(
    dim_desc(matrix(0, 2, 3)),
    paste0("2 ", symbol$times, " 3")
  )
})
