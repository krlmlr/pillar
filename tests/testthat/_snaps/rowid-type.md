# `style_star()` snapshot test

    Code
      style_star("*")
    Output
      [1] "*"
    Code
      style_star("")
    Output
      [1] ""

# `rif_type()` snapshot test

    Code
      rif_type(TRUE)
    Output
      $star
      [1] "*"
      
      attr(,"class")
      [1] "pillar_rif_type"
      attr(,"width")
      [1] 1
    Code
      rif_type(FALSE)
    Output
      $star
      [1] ""
      
      attr(,"class")
      [1] "pillar_rif_type"
      attr(,"width")
      [1] 1

# `format.pillar_rif_type()` snapshot test

    Code
      format(rif_type(TRUE))
    Output
      [1] "*"
    Code
      format(rif_type(FALSE), width = 1)
    Output
      [1] ""

