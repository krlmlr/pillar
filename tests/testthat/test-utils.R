# df_head -----------------------------------------------------------------------------

test_that("`df_head()` snapshot test", {
  expect_snapshot({
    df_head(data.frame(a = 1:5, b = letters[1:5]), 2)
    df_head(new_tbl(list(a = 1:3)), 10)
    df_head(matrix(1:6, ncol = 2), 2)
  })
})


# vec_head ----------------------------------------------------------------------------

test_that("`vec_head()` snapshot test", {
  expect_snapshot({
    vec_head(1:5, 2)
    vec_head(1:5, 10)
    vec_head(data.frame(a = 1:3), 1)
  })
})


# cat_line ----------------------------------------------------------------------------

test_that("`cat_line()` snapshot test", {
  expect_snapshot({
    cat_line("a", "b")
    cat_line()
  })
})


# str_trunc ---------------------------------------------------------------------------

test_that("`str_trunc()` snapshot test", {
  expect_snapshot({
    str_trunc(c("abcdef", "abc", NA), 4)
    str_trunc("abcdef", Inf)
    str_trunc("abcdef", 4, "front")
    str_trunc("abcdef", 4, "mid")
    str_trunc("abcdef ghi", 4, "abbreviate")
  })
})


# str_add_ellipsis --------------------------------------------------------------------

test_that("`str_add_ellipsis()` snapshot test", {
  expect_snapshot({
    str_add_ellipsis("abcdef", 6L, 4, NULL)
    str_add_ellipsis("abcdef", 6L, 4, "front")
    str_add_ellipsis("abcdef", 6L, 4, "mid")
    str_add_ellipsis("abcdef", 6L, 5, "mid")
    str_add_ellipsis("abcdef", 6L, 4, "untick")
    str_add_ellipsis(character(), integer(), 4, NULL)
  })
})


# str_locate_escapes ------------------------------------------------------------------

test_that("`str_locate_escapes()` snapshot test", {
  expect_snapshot({
    str_locate_escapes(c("a\\nb", "abc", "\\u00e4\\t"))
    str_locate_escapes(c("abc", NA))
    str_locate_escapes(character())
  })
})


# escape_cut_back ---------------------------------------------------------------------

test_that("`escape_cut_back()` snapshot test", {
  esc <- str_locate_escapes(rep("a\\nb\\u00e4", 4))

  expect_snapshot({
    escape_cut_back(c(1, 2, 3, 6), esc)
    escape_cut_back(c(1, 2, 3, 6), NULL)
  })
})


# escape_cut_front --------------------------------------------------------------------

test_that("`escape_cut_front()` snapshot test", {
  esc <- str_locate_escapes(rep("a\\nb\\u00e4", 4))

  expect_snapshot({
    escape_cut_front(c(2, 3, 4, 6), esc)
    escape_cut_front(c(2, 3, 4, 6), NULL)
  })
})


# str_add_ellipsis_untick -------------------------------------------------------------

test_that("`str_add_ellipsis_untick()` snapshot test", {
  expect_snapshot({
    str_add_ellipsis_untick("abcdef", 6L, 4)
    str_add_ellipsis_untick("`a b c`", 7L, 4)
    str_add_ellipsis_untick("`a b`", 5L, 4)
    str_add_ellipsis_untick("abcdef", 6L, 5)
  })
})

test_that("`str_add_ellipsis_untick()` snapshot test for the footnote mark", {
  skip_if(!l10n_info()$`UTF-8`)

  expect_snapshot({
    str_add_ellipsis_untick("abcdef", 6L, 4, footnote = TRUE)
  })
})


# paste_with_space_if_needed ----------------------------------------------------------

test_that("`paste_with_space_if_needed()` snapshot test", {
  expect_snapshot({
    paste_with_space_if_needed("a", "b")
    paste_with_space_if_needed("a", "")
  })
})


# check_sigfig ------------------------------------------------------------------------

test_that("`check_sigfig()` snapshot test", {
  expect_snapshot({
    check_sigfig(3)
    check_sigfig(15.9)
    check_sigfig(1)
  })
  expect_snapshot(error = TRUE, {
    check_sigfig(0)
    check_sigfig(16)
  })
})


# slice -------------------------------------------------------------------------------

test_that("`slice()` snapshot test", {
  expect_snapshot({
    slice(data.frame(a = 1:3, b = letters[1:3]), 2:3)
    slice(data.frame(a = 1:3), 2)
  })
})


# bind_rows ---------------------------------------------------------------------------

test_that("`bind_rows()` snapshot test", {
  expect_snapshot({
    bind_rows(list(data.frame(a = 1), data.frame(a = 2:3)))
    bind_rows(list())
  })
})


# get_ellipsis ------------------------------------------------------------------------

test_that("`get_ellipsis()` snapshot test", {
  expect_snapshot({
    get_ellipsis()
  })
})


# is_latex_output ---------------------------------------------------------------------

test_that("`is_latex_output()` works", {
  skip_if_not_installed("knitr")
  expect_false(is_latex_output())
})


# remove_as_is_class ------------------------------------------------------------------

test_that("`remove_as_is_class()` snapshot test", {
  expect_snapshot({
    remove_as_is_class(I(1:3))
    class(remove_as_is_class(I(factor("a"))))
  })
})


# v -----------------------------------------------------------------------------------

test_that("`v()` snapshot test", {
  expect_snapshot({
    x <- 1:3
    v(x)
    v(x + 1)
  })
})


# safe_is_na --------------------------------------------------------------------------

test_that("`safe_is_na()` snapshot test", {
  expect_snapshot({
    safe_is_na(c(1, NA))
    safe_is_na(NULL)
  })
})


# safe_any_na -------------------------------------------------------------------------

test_that("`safe_any_na()` snapshot test", {
  expect_snapshot({
    safe_any_na(c(1, NA))
    safe_any_na(1:3)
    safe_any_na(NULL)
  })
})


# vec_lead ----------------------------------------------------------------------------

test_that("`vec_lead()` snapshot test", {
  expect_snapshot({
    vec_lead(1:3)
    vec_lead(1:3, default = 0L)
    vec_lead(integer())
  })
})


# vec_lag -----------------------------------------------------------------------------

test_that("`vec_lag()` snapshot test", {
  expect_snapshot({
    vec_lag(1:3)
    vec_lag(1:3, default = 0L)
    vec_lag(1:3, default = NULL)
    vec_lag(integer())
  })
})


# superdigit --------------------------------------------------------------------------

test_that("`superdigit()` snapshot test", {
  local_utf8(FALSE)

  expect_snapshot({
    superdigit(1)
    superdigit(9)
    superdigit(10)
    superdigit(11)
  })
})


# superdigit_sep_default --------------------------------------------------------------

test_that("`superdigit_sep_default()` snapshot test", {
  local_utf8(FALSE)

  expect_snapshot({
    superdigit_sep_default()
  })
})
