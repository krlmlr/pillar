# `dim_desc()` snapshot test

    Code
      dim_desc(1:10)
    Output
      [1] "10"
    Code
      dim_desc(trees)
    Output
      [1] "31 x 3"
    Code
      dim_desc(Titanic)
    Output
      [1] "4 x 2 x 2 x 2"
    Code
      dim_desc(matrix(0, 1000, 10000))
    Output
      [1] "1,000 x 10,000"

# `dim2()` snapshot test

    Code
      dim2(1:3)
    Output
      [1] 3
    Code
      dim2(trees)
    Output
      [1] 31  3
    Code
      dim2(Titanic)
    Output
      [1] 4 2 2 2

# `mult_sign()` snapshot test

    Code
      mult_sign()
    Output
      [1] "x"

# `spaces_around()` snapshot test

    Code
      spaces_around("x")
    Output
      [1] " x "
    Code
      spaces_around(c("a", ""))
    Output
      [1] " a " "  " 

# `big_mark()` snapshot test

    Code
      big_mark(c(1, 1234, 1234567, NA))
    Output
      [1] "1"         "1,234"     "1,234,567" "??"       
    Code
      withr::with_options(list(OutDec = ","), big_mark(1234567))
    Output
      [1] "1.234.567"

