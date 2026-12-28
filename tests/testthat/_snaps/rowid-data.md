# `style_rowid()` snapshot test

    Code
      style_rowid("1")
    Output
      [1] "1"
    Code
      style_rowid(c("1", "", NA))
    Output
      [1] "1"  ""   "NA"

# `rif_shaft()` snapshot test

    Code
      rif_shaft(3)
    Output
      <pillar_ornament>
      1
      2
      3
    Code
      get_width(rif_shaft(9))
    Output
      [1] 1
    Code
      get_width(rif_shaft(10))
    Output
      [1] 2
    Code
      get_width(rif_shaft(0))
    Output
      [1] 1

# `format.pillar_rif_shaft()` snapshot test

    Code
      format(rif_shaft(3), width = 1)
    Output
      <pillar_ornament>
      1
      2
      3
    Code
      format(rif_shaft(10), width = 4)
    Output
      <pillar_ornament>
         1
         2
         3
         4
         5
         6
         7
         8
         9
        10

