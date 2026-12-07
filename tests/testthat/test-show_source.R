# set_show_source_hooks ---------------------------------------------------------------

test_that("`set_show_source_hooks()` snapshot test", {
  skip_if_not_installed("knitr")
  old_opts_hooks <- knitr::opts_hooks$get()
  old_knit_hooks <- knitr::knit_hooks$get()
  withr::defer({
    knitr::opts_hooks$restore(old_opts_hooks)
    knitr::knit_hooks$restore(old_knit_hooks)
  })

  set_show_source_hooks()
  expect_true(is.function(knitr::opts_hooks$get("show_source")))
  expect_false(identical(knitr::knit_hooks$get("source"), old_knit_hooks$source))
})


# set_show_source_opts_hook -----------------------------------------------------------

test_that("`set_show_source_opts_hook()` snapshot test", {
  skip_if_not_installed("knitr")
  old_opts_hooks <- knitr::opts_hooks$get()
  withr::defer(knitr::opts_hooks$restore(old_opts_hooks))

  set_show_source_opts_hook(40)
  hook <- knitr::opts_hooks$get("show_source")
  out <- hook(list(code = "pillar:::style_empty", eval = TRUE))
  expect_match(out$code, "^style_empty <- function ?\\(n\\)")
  expect_false(out$eval)
  expect_equal(out$show_source, "pillar:::style_empty")
})


# set_show_source_source_hook ---------------------------------------------------------

test_that("`set_show_source_source_hook()` snapshot test", {
  skip_if_not_installed("knitr")
  old_knit_hooks <- knitr::knit_hooks$get()
  withr::defer(knitr::knit_hooks$restore(old_knit_hooks))

  knitr::knit_hooks$set(source = function(x, options) paste0("<", x, ">"))
  set_show_source_source_hook()
  hook <- knitr::knit_hooks$get("source")
  expect_equal(hook("code", list()), "<code>")
  expect_equal(
    hook("code", list(show_source = "pillar:::style_empty")),
    "<details><summary>Source code of <code>pillar:::style_empty()</code></summary><code></details>\n"
  )
})
