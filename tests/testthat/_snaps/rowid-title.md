# `rif_title()` snapshot test

    Code
      rif_title(TRUE)
    Output
      $has_title
      [1] TRUE
      
      attr(,"class")
      [1] "pillar_rif_title"
      attr(,"width")
      [1] 0
    Code
      get_width(rif_title(FALSE))
    Output
      [1] 0

# `format.pillar_rif_title()` snapshot test

    Code
      format(rif_title(TRUE), width = 1)
    Output
      [1] ""
    Code
      format(rif_title(FALSE), width = 1)
    Output
      character(0)

