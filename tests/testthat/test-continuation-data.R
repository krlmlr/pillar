# new_continuation_shaft --------------------------------------------------------------

test_that("`new_continuation_shaft()` snapshot test", {
  expect_snapshot({
    shaft <- new_continuation_shaft(pillar_shaft(c(1.5, 10)))
    class(shaft)
    get_width(shaft)
    get_min_width(shaft)
  })
})


# format.pillar_continuation_shaft ----------------------------------------------------

test_that("`format.pillar_continuation_shaft()` snapshot test", {
  expect_snapshot({
    format(new_continuation_shaft(pillar_shaft(c(1.5, 10))), width = 8)
    format(new_continuation_shaft(pillar_shaft(c("abc", "defgh"))), width = 9)
  })
})
