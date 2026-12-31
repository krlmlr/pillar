test_that("tbl_format_footer() results", {
  local_colors()

  expect_snapshot({
    tbl_format_footer(tbl_format_setup(new_tbl(as.list(set_names(letters))), width = 80))

    tbl_format_footer(tbl_format_setup(new_tbl(as.list(set_names(letters))), width = 30))
  })
})

test_that("wrapping column names with spaces in the footer", {
  expect_snapshot({
    tbl_format_footer(tbl_format_setup(
      new_tbl(list2(!!!set_names(letters), !!paste(letters, collapse = " ") := 2)),
      width = 70
    ))
  })
})

test_that("overflow", {
  expect_snapshot({
    tbl_format_footer(tbl_format_setup(
      new_tbl(list2(!!!set_names(rep(letters, 6)))),
      width = 70
    ))
  })
})

test_that("max_footer_lines option", {
  new_footer_tbl <- function(prefix) {
    names <- outer(letters[1:2], letters, paste0)
    x <- setNames(as.list(seq_along(names)), paste0(prefix, names))
    new_tbl(x)
  }

  expect_identical(
    local({
      local_pillar_option_max_footer_lines(3)
      tbl_format_footer(tbl_format_setup(new_footer_tbl("")))
    }),
    tbl_format_footer(
      tbl_format_setup(new_footer_tbl(""), max_footer_lines = 3)
    )
  )

  expect_snapshot({
    tbl_format_footer(
      tbl_format_setup(new_footer_tbl(""))
    )
    tbl_format_footer(
      tbl_format_setup(new_footer_tbl("prefix_"))
    )
    tbl_format_footer(
      tbl_format_setup(new_footer_tbl("a_very_long_prefix_"))
    )

    tbl_format_footer(
      tbl_format_setup(new_footer_tbl(""), max_footer_lines = 3)
    )
    tbl_format_footer(
      tbl_format_setup(new_footer_tbl("prefix_"), max_footer_lines = 3)
    )
    tbl_format_footer(
      tbl_format_setup(new_footer_tbl("a_very_long_prefix_"), max_footer_lines = 3)
    )

    tbl_format_footer(
      tbl_format_setup(new_footer_tbl(""), max_footer_lines = Inf)
    )
    tbl_format_footer(
      tbl_format_setup(new_footer_tbl("prefix_"), max_footer_lines = Inf)
    )
    tbl_format_footer(
      tbl_format_setup(new_footer_tbl("a_very_long_prefix_"), max_footer_lines = Inf)
    )
  })
})

test_that("pillar.advice option (#575)", {
  local_options(pillar.advice = TRUE)
  expect_snapshot({
    tbl_format_footer(tbl_format_setup(new_tbl(as.list(set_names(letters))), width = 80))
  })
})

test_that("colnames() hint (#622)", {
  local_options(pillar.advice = TRUE)
  letters2 <- do.call(paste0, expand.grid(letters, letters))
  expect_snapshot({
    tbl_format_footer(tbl_format_setup(new_tbl(as.list(set_names(letters2))), width = 80))
  })
})

test_that("advice when interactive (#575)", {
  local_interactive()
  expect_snapshot({
    tbl_format_footer(tbl_format_setup(new_tbl(as.list(set_names(letters))), width = 80))
    tbl_format_footer(tbl_format_setup(new_tbl(list(a = 1:30)), width = 80))
  })
})

test_that("wrap_footer_bullet() fills lines and truncates", {
  wrap <- function(footer, width, lines, ...) {
    unname(wrap_footer_bullet(list(footer), list(width = width), lines, bullet = "i", ...))
  }

  # The last line leaves space for the ellipsis
  expect_equal(wrap(c("aaa", "bbb", "ccc"), 16, 2), "# i aaa bbb ccc")
  expect_equal(wrap(c("aaaa", "bbbb", "cccc"), 16, 2, ellipsis = FALSE), c("# i aaaa bbbb", "#   cccc"))
  expect_equal(
    wrap(c("aaaa", "bbbb", "cccc"), 16, 1),
    paste("# i aaaa", symbol$ellipsis)
  )
  # Too wide for a line of its own
  expect_equal(wrap("aaaaaaaaaaaaaaaaaaaa", 16, 1, ellipsis = FALSE), "# i aaaaaaaaaaaaaaaaaaaa")
})

test_that("wrap_footer_bullet() shows the bullet with a negative scipen option", {
  withr::local_options(scipen = -5)
  out <- wrap_footer_bullet(list("a"), list(width = 16), 1, bullet = "i")
  expect_equal(unname(out), "# i a")
})

test_that("wrap_footer_bullet() names the lines", {
  out <- wrap_footer_bullet(list(c("aaaa", "bbbb", "cccc")), list(width = 16), 2, bullet = "i", ellipsis = FALSE)
  expect_named(out, c("1", "2"))
})

test_that("wrap_footer_bullet() shows text that is too wide next to the ellipsis", {
  expect_equal(
    unname(wrap_footer_bullet(list(strrep("a", 20)), list(width = 16), 1, bullet = "i")),
    paste("# i", strrep("a", 20))
  )
})
