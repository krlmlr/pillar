# `new_ornament()` snapshot test

    Code
      new_ornament(c("abc", "de"))
    Output
      <pillar_ornament>
      abc
      de 
    Code
      new_ornament(c("abc", "de"), align = "right")
    Output
      <pillar_ornament>
      abc
       de
    Code
      get_width(new_ornament(c("abc", "de")))
    Output
      [1] 3
    Code
      get_width(new_ornament(c("abc", "de"), width = 5))
    Output
      [1] 5

# `print.pillar_ornament()` snapshot test

    Code
      print(new_ornament(c("abc", "de"), width = 5, align = "right"))
    Output
      <pillar_ornament>
        abc
         de

# `format.pillar_ornament()` snapshot test

    Code
      format(new_ornament(c("abc", "de"), align = "left"))
    Output
      [1] "abc" "de "
    Code
      format(new_ornament(c("abc", "de"), align = "right"))
    Output
      [1] "abc" " de"
    Code
      format(new_ornament(c("abc", "de"), align = "right"), width = 5)
    Output
      [1] "  abc" "   de"

# ornament

    Code
      new_ornament(c("abc", "de"))
    Output
      <pillar_ornament>
      abc
      de 
    Code
      new_ornament(c("abc", "de"), align = "right")
    Output
      <pillar_ornament>
      abc
       de
    Code
      new_ornament(c("abc", "de"), width = 5, align = "right")
    Output
      <pillar_ornament>
        abc
         de
    Code
      format(new_ornament(c("abc", "de")))
    Output
      [1] "abc" "de "
    Code
      format(new_ornament(c("abc", "de")), width = 5)
    Output
      [1] "abc  " "de   "

# vertical

    Code
      as_glue(c("abc", "de"))
    Output
      abc
      de

