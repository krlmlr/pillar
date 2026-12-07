# pillar ------------------------------------------------------------------------------

test_that("`pillar()` snapshot test", {
  expect_snapshot({
    pillar(1:3)
    pillar(c("a", "bcd"), title = "chr")
    pillar(c(1.5, 10), title = "a_long_title", width = 8)
    pillar(1:3, title = "a_long_title", width = 2)
  })
})


# pillar_from_shaft -------------------------------------------------------------------

test_that("`pillar_from_shaft()` snapshot test", {
  expect_snapshot({
    pillar_from_shaft(new_pillar_title("a"), new_pillar_type(1:3), pillar_shaft(1:3), NULL)
    names(pillar_from_shaft(new_pillar_title("a"), new_pillar_type(1:3), pillar_shaft(1:3), 5))
    pillar_from_shaft(new_pillar_title("a"), new_pillar_type(1:3), pillar_shaft(1:3), 2)
    pillar_from_shaft(new_pillar_title("a"), new_pillar_type(1:3), pillar_shaft(123456789), 5)
    pillar_from_shaft(new_pillar_title(NULL), new_pillar_type(1), pillar_shaft(num(1e6 * 1:2, notation = "sci", fixed_exponent = 3)), NULL)
  })
})


# new_pillar --------------------------------------------------------------------------

test_that("`new_pillar()` snapshot test", {
  expect_snapshot({
    x <- new_pillar(list(data = pillar_component(new_pillar_shaft_simple(c("a", "bcd")))))
    x
    class(new_pillar(list(), class = "my_pillar"))
    get_width(new_pillar(list(), width = 7))
  })
  expect_snapshot(error = TRUE, {
    new_pillar(list(pillar_component(new_pillar_shaft_simple("a"))))
  })
})


# format.pillar -----------------------------------------------------------------------

test_that("`format.pillar()` snapshot test", {
  expect_snapshot({
    format(pillar(1:3, "a"))
    format(pillar(1:3, "a"), width = 7)
    format(pillar(1:3, "a", width = 6))
    format(pillar(c("abcdef", "gh"), "a"), width = 5)
  })
})


# print.pillar ------------------------------------------------------------------------

test_that("`print.pillar()` snapshot test", {
  expect_snapshot({
    print(pillar(c(1.5, NA, 10), "dbl"))
    print(pillar(1:3, "a"), width = 7)
  })
})
