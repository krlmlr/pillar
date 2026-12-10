# style_empty -------------------------------------------------------------------------

test_that("`style_empty()` snapshot test", {
  expect_snapshot({
    style_empty(1)
    style_empty(3)
  })
})


# new_empty_shaft ---------------------------------------------------------------------

test_that("`new_empty_shaft()` snapshot test", {
  expect_snapshot({
    new_empty_shaft()
    new_empty_shaft(3)
    get_width(new_empty_shaft())
  })
})
