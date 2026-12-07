# pillar_shaft.pillar_vctr ------------------------------------------------------------

test_that("`pillar_shaft.pillar_vctr()` snapshot test", {
  expect_snapshot({
    pillar_shaft(vctrs::new_vctr(c(1.5, 10), class = "pillar_vctr"))
    pillar_shaft(vctrs::new_vctr(c("a", "bcd"), class = "pillar_vctr"))
  })
})


# vec_ptype_full.pillar_vctr ----------------------------------------------------------

test_that("`vec_ptype_full.pillar_vctr()` snapshot test", {
  expect_snapshot({
    vctrs::vec_ptype_full(vctrs::new_vctr(1, pillar = attr(num(1, sigfig = 3), "pillar"), class = "pillar_vctr"))
  })
})


# print.pillar_vctr -------------------------------------------------------------------

test_that("`print.pillar_vctr()` snapshot test", {
  expect_snapshot({
    print(num(c(1.5, 10)))
    print(char(letters), max = 3)
    print(num(numeric()))
  })
})


# obj_print_header.pillar_vctr --------------------------------------------------------

test_that("`obj_print_header.pillar_vctr()` snapshot test", {
  expect_snapshot({
    vctrs::obj_print_header(num(c(1.5, 10)), .size = 2)
    vctrs::obj_print_header(num(c(1.5, 10), notation = "sci", fixed_exponent = 3), .size = 5)
    vctrs::obj_print_header(char("a", shorten = "front"), .size = 1)
  })
})


# obj_print_data.pillar_vctr ----------------------------------------------------------

test_that("`obj_print_data.pillar_vctr()` snapshot test", {
  expect_snapshot({
    vctrs::obj_print_data(num(c(1.5, 10)), .size = 2)
    vctrs::obj_print_data(num(c(a = 1.5, b = 10)), .size = 2)
    vctrs::obj_print_data(char(c("a", "bcd")), .size = 2)
    vctrs::obj_print_data(num(numeric()), .size = 0)
  })
})


# obj_print_footer.pillar_vctr --------------------------------------------------------

test_that("`obj_print_footer.pillar_vctr()` snapshot test", {
  expect_snapshot({
    vctrs::obj_print_footer(num(c(1.5, 10)), .size = 2)
    vctrs::obj_print_footer(num(c(1.5, 10)), .size = 5)
  })
})


# print.pillar_vctr_attr --------------------------------------------------------------

test_that("`print.pillar_vctr_attr()` snapshot test", {
  expect_snapshot({
    print(attr(num(1, sigfig = 3), "pillar"))
    print(attr(char("a", min_chars = 5), "pillar"))
  })
})


# vec_proxy_compare.pillar_vctr -------------------------------------------------------

test_that("`vec_proxy_compare.pillar_vctr()` snapshot test", {
  expect_snapshot({
    vctrs::vec_proxy_compare(num(c(3, 1, 2)))
    num(c(3, 1, 2)) < 2
    sort(char(c("b", "c", "a")))
  })
})


# vec_proxy_order.pillar_vctr ---------------------------------------------------------

test_that("`vec_proxy_order.pillar_vctr()` snapshot test", {
  expect_snapshot({
    vctrs::vec_proxy_order(num(c(3, 1, 2)))
    vctrs::vec_order(num(c(3, 1, 2)))
    vctrs::vec_order(char(c("b", "c", "a")))
  })
})


# Legacy tests ------------------------------------------------------------------------

test_that("max argument", {
  expect_snapshot({
    print(num(1:10), max = 5)
    print(char(letters), max = 10)
  })
})

test_that("max.print option", {
  local_options(max.print = 3)

  expect_snapshot({
    num(1:10)
    char(letters)
  })
})
