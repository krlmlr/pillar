# `new_continuation_shaft()` snapshot test

    Code
      shaft <- new_continuation_shaft(pillar_shaft(c(1.5, 10)))
      class(shaft)
    Output
      [1] "pillar_continuation_shaft" "pillar_shaft"             
    Code
      get_width(shaft)
    Output
      [1] 8
    Code
      get_min_width(shaft)
    Output
      [1] 8

# `format.pillar_continuation_shaft()` snapshot test

    Code
      format(new_continuation_shaft(pillar_shaft(c(1.5, 10))), width = 8)
    Output
      <pillar_ornament>
       1.5 ...
      10   ...
    Code
      format(new_continuation_shaft(pillar_shaft(c("abc", "defgh"))), width = 9)
    Output
      <pillar_ornament>
      abc ...  
      defgh ...

