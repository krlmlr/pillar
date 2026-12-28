# `pillar_capital()` snapshot test

    Code
      pillar_capital(1:3, "title")
    Output
      $title
      [[1]]
      [1] "title"
      
      attr(,"class")
      [1] "pillar_title"
      attr(,"width")
      [1] 5
      attr(,"min_width")
      [1] 5
      
      $type
      [[1]]
      [1] "int"
      
      attr(,"class")
      [1] "pillar_type"
      attr(,"width")
      [1] 5
      attr(,"min_width")
      [1] 5
      
      attr(,"class")
      [1] "pillar_capital"
      attr(,"width")
      [1] 5
      attr(,"min_width")
      [1] 5
    Code
      get_width(pillar_capital(1:3, "a_long_title"))
    Output
      [1] 12
    Code
      get_min_width(pillar_capital(1:3, "a_long_title"))
    Output
      [1] 12

# `new_pillar_capital()` snapshot test

    Code
      capital <- new_pillar_capital(new_pillar_title("title"), new_pillar_type("a"))
      class(capital)
    Output
      [1] "pillar_capital"
    Code
      names(capital)
    Output
      [1] "title" "type" 
    Code
      get_width(capital)
    Output
      [1] 5
    Code
      get_min_width(capital)
    Output
      [1] 5

# `format.pillar_capital()` snapshot test

    Code
      format(pillar_capital(1:3, "title"), width = 5)
    Output
      [1] "title" "<int>"
    Code
      format(pillar_capital(1:3, "a_long_title"), width = 6)
    Output
      [1] "a_lon~" "<int>" 
    Code
      format(pillar_capital(1:3), width = 5)
    Output
      [1] "<int>"

