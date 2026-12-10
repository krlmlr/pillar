# `get_extent()` snapshot test

    Code
      get_extent(c("a", "abc", ""))
    Output
      [1] 1 3 0
    Code
      get_extent(style_bold("abc"))
    Output
      [1] 3
    Code
      get_extent(NA_character_)
    Output
      [1] 2

# `get_extent()` snapshot test for wide characters

    Code
      get_extent("成交")
    Output
      [1] 4

# `get_max_extent()` snapshot test

    Code
      get_max_extent(c("a", "abc", ""))
    Output
      [1] 3
    Code
      get_max_extent(character())
    Output
      [1] 0
    Code
      get_max_extent(c("ab", NA))
    Output
      [1] 2

# `align()` snapshot test

    Code
      align(c("a", "abc"))
    Output
      [1] "a  " "abc"
    Code
      align(c("a", "abc"), align = "right")
    Output
      [1] "  a" "abc"
    Code
      align(c("a", "abc"), width = 5, space = ".")
    Output
      [1] "a...." "abc.."
    Code
      align(c("a", "abcdef"), width = 3)
    Output
      [1] "a  "    "abcdef"

# `align_impl()` snapshot test

    Code
      align_impl(c("a", "abc"), 4, "left", " ", c(1L, 3L))
    Output
      [1] "a   " "abc "
    Code
      align_impl(c("a", "abc"), 4, "right", "_", c(1L, 3L))
    Output
      [1] "___a" "_abc"

