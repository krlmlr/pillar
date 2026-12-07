# new_pillar_component ----------------------------------------------------------------

test_that("`new_pillar_component()` snapshot test", {
  expect_snapshot({
    new_pillar_component(list("a"), width = 1)
    new_pillar_component(list("abc"), width = 3, min_width = 2)
  })
  expect_snapshot(error = TRUE, {
    new_pillar_component("a", width = 1)
    new_pillar_component(list("a", "b"), width = 1)
    new_pillar_component(list("a"), width = 1.5)
  })
})


# pillar_component --------------------------------------------------------------------

test_that("`pillar_component()` snapshot test", {
  expect_snapshot({
    pillar_component(new_pillar_title("title"))
    pillar_component(new_pillar_shaft_simple("abcdef", min_width = 3))
  })
})


# pillar_get_width --------------------------------------------------------------------

test_that("`pillar_get_width()` snapshot test", {
  expect_snapshot({
    pillar_get_width(pillar(1:3, "a_long_title"))
    pillar_get_width(pillar(c("abc", "defghijklmnopqrstuvwxyz")))
  })
})


# pillar_get_min_width ----------------------------------------------------------------

test_that("`pillar_get_min_width()` snapshot test", {
  expect_snapshot({
    pillar_get_min_width(pillar(1:3, "a_long_title"))
    pillar_get_min_width(pillar(c("abc", "defghijklmnopqrstuvwxyz")))
  })
})


# pillar_format_parts_2 ---------------------------------------------------------------

test_that("`pillar_format_parts_2()` snapshot test", {
  local_utf8(FALSE)

  expect_snapshot({
    pillar_format_parts_2(pillar(1:3, "a"), 5)
    pillar_format_parts_2(pillar(c("abcdef", "gh"), "a_long_title"), 4)
    pillar_format_parts_2(pillar(c("abcdef", "gh"), "a_long_title"), 8, footnote_idx = 3L)
    local({
      local_colors()
      pillar_format_parts_2(pillar(1:3, "a"), 5, is_focus = TRUE)
    })
  })
})
