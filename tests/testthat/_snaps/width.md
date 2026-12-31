# `get_width()` snapshot test

    Code
      get_width(set_width(1, 5))
    Output
      [1] 5
    Code
      get_width(1)
    Output
      NULL

# `set_width()` snapshot test

    Code
      set_width("a", 5)
    Output
      [1] "a"
      attr(,"width")
      [1] 5
    Code
      set_width("a", 5.7)
    Output
      [1] "a"
      attr(,"width")
      [1] 5
    Code
      set_width("a", Inf)
    Output
      [1] "a"
      attr(,"width")
      [1] NA
    Code
      set_width("a", NULL)
    Output
      [1] "a"

# `get_widths()` snapshot test

    Code
      get_widths(list(set_width("a", 1), set_width("b", 4)))
    Output
      [1] 1 4

# `get_min_width()` snapshot test

    Code
      get_min_width(set_min_width(set_width("a", 5), 2))
    Output
      [1] 2
    Code
      get_min_width(set_width("a", 5))
    Output
      [1] 5
    Code
      get_min_width("a")
    Output
      NULL

# `set_min_width()` snapshot test

    Code
      set_min_width("a", 3)
    Output
      [1] "a"
      attr(,"min_width")
      [1] 3
    Code
      set_min_width("a", NULL)
    Output
      [1] "a"

# `get_min_widths()` snapshot test

    Code
      get_min_widths(list(set_min_width("a", 1), set_width("b", 4)))
    Output
      [1] 1 4

