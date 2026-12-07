# pillar_shaft.vctrs_unspecified ------------------------------------------------------

test_that("`pillar_shaft.vctrs_unspecified()` snapshot test", {
  expect_snapshot({
    pillar_shaft(vctrs::unspecified(3))
  })
})


# pillar_shaft.vctrs_vctr -------------------------------------------------------------

test_that("`pillar_shaft.vctrs_vctr()` snapshot test", {
  expect_snapshot({
    pillar_shaft(vctrs::new_vctr(c(1.5, 10)))
    pillar_shaft(vctrs::new_vctr(c("a", "bcd")))
  })
})


# type_sum.vctrs_vctr -----------------------------------------------------------------

test_that("`type_sum.vctrs_vctr()` snapshot test", {
  expect_snapshot({
    type_sum(vctrs::new_vctr(1:3))
    type_sum(vctrs::new_vctr(1:3, class = "my_cls"))
    type_sum(vctrs::new_vctr(1:3, pillar = list(label = "lbl")))
  })
})


# pillar_shaft.vctrs_list_of ----------------------------------------------------------

test_that("`pillar_shaft.vctrs_list_of()` snapshot test", {
  expect_snapshot({
    pillar_shaft(vctrs::list_of(1:3, 4L, integer()))
  })
})
