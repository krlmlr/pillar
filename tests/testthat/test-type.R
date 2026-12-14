# style_type --------------------------------------------------------------------------

test_that("`style_type()` snapshot test", {
  expect_snapshot({
    style_type("<int>")
    local({
      local_colors()
      style_type("<int>")
    })
  })
})


# new_pillar_type ---------------------------------------------------------------------

test_that("`new_pillar_type()` snapshot test", {
  expect_snapshot({
    new_pillar_type(1:3)
    new_pillar_type(ordered("a"))
    get_width(new_pillar_type(structure(1, class = "a_long_class_name")))
    get_min_width(new_pillar_type(structure(1, class = "a_long_class_name")))
  })
})


# new_pillar_type_obj -----------------------------------------------------------------

test_that("`new_pillar_type_obj()` snapshot test", {
  expect_snapshot({
    new_pillar_type_obj("int")
    new_pillar_type_obj(I("label"))
  })
})


# get_pillar_type ---------------------------------------------------------------------

test_that("`get_pillar_type()` snapshot test", {
  expect_snapshot({
    get_pillar_type(1:3)
    get_pillar_type(structure(1, pillar = list(label = "lbl")))
    get_pillar_type(trees)
  })
})


# format.pillar_type ------------------------------------------------------------------

test_that("`format.pillar_type()` snapshot test", {
  expect_snapshot({
    format(new_pillar_type(1:3))
    format(new_pillar_type(ordered("a")), width = 5)
    format(new_pillar_type(1:3), width = 4)
    local({
      local_colors()
      format(new_pillar_type(1:3), is_focus = TRUE)
    })
  })
})


# format_full_pillar_type -------------------------------------------------------------

test_that("`format_full_pillar_type()` snapshot test", {
  expect_snapshot({
    format_full_pillar_type(1:3)
    format_full_pillar_type(ordered("a"))
    format_full_pillar_type(structure(1, pillar = list(label = "lbl")))
  })
})


# format_type_sum ---------------------------------------------------------------------

test_that("`format_type_sum()` snapshot test", {
  expect_snapshot({
    format_type_sum("int", NULL)
    format_type_sum(I("int"), NULL)
  })
})


# type_sum.accel ----------------------------------------------------------------------

test_that("`type_sum.accel()` from the examples of `format_type_sum()`", {
  # Not a function in pillar: the examples of `format_type_sum()` define it
  # to show a type without angle brackets.
  local_methods(
    type_sum.accel = function(x) {
      I("kg m/s^2")
    }
  )

  expect_snapshot({
    type_sum(structure(9.81, class = "accel"))
    pillar(structure(9.81, class = "accel"))
  })
})


# format_type_sum.default -------------------------------------------------------------

test_that("`format_type_sum.default()` snapshot test", {
  expect_snapshot({
    format_type_sum("ord", 5)
    format_type_sum("a_long_type", 6)
    format_type_sum("int", 1)
  })
})


# format_type_sum.AsIs ----------------------------------------------------------------

test_that("`format_type_sum.AsIs()` snapshot test", {
  expect_snapshot({
    format_type_sum(I("lbl"), 5)
    format_type_sum(I("a_long_label"), 6)
  })
})
