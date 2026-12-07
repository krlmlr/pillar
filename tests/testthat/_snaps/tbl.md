# `new_tbl()` snapshot test

    Code
      new_tbl()
    Output
      # A data frame: 0 x 0
    Code
      new_tbl(list(a = 1:3))
    Output
      # A data frame: 3 x 1
            a
        <int>
      1     1
      2     2
      3     3
    Code
      class(new_tbl(list(a = 1:3), class = "foo"))
    Output
      [1] "foo"        "tbl"        "data.frame"
    Code
      nrow(new_tbl(n = 5L))
    Output
      [1] 5

# `as_tbl()` snapshot test

    Code
      class(as_tbl(data.frame(a = 1)))
    Output
      [1] "tbl"        "data.frame"

---

    Code
      as_tbl(1)
    Condition
      Error in `UseMethod()`:
      ! no applicable method for 'as_tbl' applied to an object of class "c('double', 'numeric')"

# `as_tbl.data.frame()` snapshot test

    Code
      class(as_tbl.data.frame(data.frame(a = 1)))
    Output
      [1] "tbl"        "data.frame"
    Code
      class(as_tbl.data.frame(new_tbl(list(a = 1), class = "foo")))
    Output
      [1] "tbl"        "data.frame"

