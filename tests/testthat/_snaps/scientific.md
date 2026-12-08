# `format_exp()` snapshot test

    Code
      format_exp(c(3L, 6L, NA), si = TRUE)
    Output
      [1] "k" "M" " "
    Code
      format_exp(c(3L, -6L, NA), si = FALSE)
    Output
      [1] "e+3" "e-6" "   "

# `format_exp()` snapshot test for the micro prefix

    Code
      format_exp(c(3L, -6L, NA), si = TRUE)
    Output
      [1] "k" "µ" " "

# `si()` snapshot test

    Code
      si(c(-24L, -3L, 0L, 3L, 24L))
    Output
      [1] "y" "m" " " "k" "Y"
    Code
      si(c(0L, 0L))
    Output
      [1] "" ""
    Code
      si(NA_integer_)
    Output
      [1] ""
    Code
      si(c(6L, NA))
    Output
      [1] "M" " "

# `supernum()` snapshot test

    Code
      supernum(c(1L, 10L, 100L))
    Output
      [1] "e  1" "e 10" "e100"
    Code
      supernum(c(-1L, 10L, NA))
    Output
      [1] "e- 1" "e+10" "    "
    Code
      supernum(NA_integer_)
    Output
      [1] ""

---

    Code
      supernum(1)
    Condition
      Error in `supernum()`:
      ! is.integer(x) is not TRUE

