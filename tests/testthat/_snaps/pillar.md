# `rowidformat()` snapshot test

    Code
      rowidformat(3)
    Output
      <pillar>
       
      1
      2
      3
    Code
      rowidformat(12, has_title_row = TRUE, has_star = TRUE)
    Output
      <pillar>
        
       *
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
      11
      12

# `new_pillar_1e()` snapshot test

    Code
      x <- new_pillar_1e(pillar_capital(1:3, "a"), pillar_shaft(1:3))
      class(x)
    Output
      [1] "pillar_1e"
    Code
      names(x)
    Output
      [1] "capital" "shaft"  
    Code
      get_width(x)
    Output
      NULL
    Code
      get_width(new_pillar_1e(pillar_capital(1:3, "a"), pillar_shaft(1:3), width = 7))
    Output
      [1] 7

# `format.pillar_1e()` snapshot test

    Code
      format(new_pillar_1e(pillar_capital(1:3, "a"), pillar_shaft(1:3)))
    Output
          a
      <int>
          1
          2
          3
    Code
      format(new_pillar_1e(pillar_capital(1:3, "a"), pillar_shaft(1:3)), width = 8)
    Output
             a
         <int>
             1
             2
             3

# `print.pillar_1e()` snapshot test

    Code
      print(new_pillar_1e(pillar_capital(c("a", "bc"), "chr"), pillar_shaft(c("a",
        "bc"))))
    Output
      <pillar>
      chr  
      <chr>
      a    
      bc   

# `pillar_get_width_1e()` snapshot test

    Code
      x <- new_pillar_1e(pillar_capital(1:3, "title"), pillar_shaft(1:3))
      pillar_get_width_1e(x, NULL)
    Output
      [1] 5
    Code
      pillar_get_width_1e(x, 10)
    Output
      [1] 10
    Code
      pillar_get_width_1e(x, 1)
    Output
      [1] 5
    Code
      pillar_get_width_1e(set_width(x, 8), NULL)
    Output
      [1] 8

# `pillar_format_parts()` snapshot test

    Code
      x <- new_pillar_1e(pillar_capital(1:3, "a"), pillar_shaft(1:3))
      pillar_format_parts(x, 6)
    Output
      $capital_format
      [1] "     a" " <int>"
      
      $shaft_format
      [1] "     1" "     2" "     3"
      

# `format_abbrev()` snapshot test

    Code
      format_abbrev(1:3)
    Output
      [1] "<int>"
    Code
      format_abbrev(1:3, title = "a")
    Output
      [1] "a <int>"
    Code
      format_abbrev("x", title = "a b", space = "_")
    Output
      [1] "a b_<chr>"

# `format_abbrev()` snapshot test for a non-breaking space

    Code
      format_abbrev("x", title = "a b", space = " ")
    Output
      [1] "a b <chr>"

# `format_full_pillar_title()` snapshot test

    Code
      format_full_pillar_title("a")
    Output
      [1] "a"
    Code
      format_full_pillar_title("a b")
    Output
      [1] "a b"

