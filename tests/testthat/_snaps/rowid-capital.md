# `rif_capital()` snapshot test

    Code
      format(rif_capital(has_title_row = FALSE, has_star = FALSE), width = 1)
    Output
      [1] ""
    Code
      format(rif_capital(has_title_row = TRUE, has_star = TRUE), width = 1)
    Output
      [1] ""  "*"
    Code
      get_width(rif_capital(has_title_row = TRUE, has_star = TRUE))
    Output
      [1] 1

