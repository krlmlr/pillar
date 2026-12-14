# `style_type()` snapshot test

    Code
      style_type("<int>")
    Output
      [1] "<int>"
    Code
      local({
        local_colors()
        style_type("<int>")
      })
    Output
      [1] "\033[3m\033[90m<int>\033[39m\033[23m"

# `new_pillar_type()` snapshot test

    Code
      new_pillar_type(1:3)
    Output
      [[1]]
      [1] "int"
      
      attr(,"class")
      [1] "pillar_type"
      attr(,"width")
      [1] 5
      attr(,"min_width")
      [1] 5
    Code
      new_pillar_type(ordered("a"))
    Output
      [[1]]
      [1] "ord"
      
      attr(,"class")
      [1] "pillar_type"
      attr(,"width")
      [1] 5
      attr(,"min_width")
      [1] 5
    Code
      get_width(new_pillar_type(structure(1, class = "a_long_class_name")))
    Output
      [1] 10
    Code
      get_min_width(new_pillar_type(structure(1, class = "a_long_class_name")))
    Output
      [1] 5

# `new_pillar_type_obj()` snapshot test

    Code
      new_pillar_type_obj("int")
    Output
      [[1]]
      [1] "int"
      
      attr(,"class")
      [1] "pillar_type"
      attr(,"width")
      [1] 5
      attr(,"min_width")
      [1] 5
    Code
      new_pillar_type_obj(I("label"))
    Output
      [[1]]
      [1] "label"
      
      attr(,"class")
      [1] "pillar_type"
      attr(,"width")
      [1] 5
      attr(,"min_width")
      [1] 5

# `get_pillar_type()` snapshot test

    Code
      get_pillar_type(1:3)
    Output
      [1] "int"
    Code
      get_pillar_type(structure(1, pillar = list(label = "lbl")))
    Output
      [1] "lbl"
    Code
      get_pillar_type(trees)
    Output
      [1] "df[,3]"

# `format.pillar_type()` snapshot test

    Code
      format(new_pillar_type(1:3))
    Output
      [1] "<int>"
    Code
      format(new_pillar_type(ordered("a")), width = 5)
    Output
      [1] "<ord>"
    Code
      format(new_pillar_type(1:3), width = 4)
    Output
      [1] "<in>"
    Code
      local({
        local_colors()
        format(new_pillar_type(1:3), is_focus = TRUE)
      })
    Output
      [1] "\033[4m\033[3m\033[90m<int>\033[39m\033[23m\033[24m"

# `format_full_pillar_type()` snapshot test

    Code
      format_full_pillar_type(1:3)
    Output
      [1] "<int>"
    Code
      format_full_pillar_type(ordered("a"))
    Output
      [1] "<ord>"
    Code
      format_full_pillar_type(structure(1, pillar = list(label = "lbl")))
    Output
      [1] "lbl"

# `format_type_sum()` snapshot test

    Code
      format_type_sum("int", NULL)
    Output
      [1] "<int>"
    Code
      format_type_sum(I("int"), NULL)
    Output
      [1] "int"

# `type_sum.accel()` from the examples of `format_type_sum()`

    Code
      type_sum(structure(9.81, class = "accel"))
    Output
      [1] "kg m/s^2"
    Code
      pillar(structure(9.81, class = "accel"))
    Output
      <pillar>
      kg m/s^2
      9.81    

# `format_type_sum.default()` snapshot test

    Code
      format_type_sum("ord", 5)
    Output
      [1] "<ord>"
    Code
      format_type_sum("a_long_type", 6)
    Output
      [1] "<a_lo>"
    Code
      format_type_sum("int", 1)
    Output
      [1] "<>"

# `format_type_sum.AsIs()` snapshot test

    Code
      format_type_sum(I("lbl"), 5)
    Output
      [1] "lbl"
    Code
      format_type_sum(I("a_long_label"), 6)
    Output
      [1] "a_long"

