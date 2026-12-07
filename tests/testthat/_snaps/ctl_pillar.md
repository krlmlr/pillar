# `pillar()` snapshot test

    Code
      pillar(1:3)
    Output
      <pillar>
      <int>
          1
          2
          3
    Code
      pillar(c("a", "bcd"), title = "chr")
    Output
      <pillar>
      chr  
      <chr>
      a    
      bcd  
    Code
      pillar(c(1.5, 10), title = "a_long_title", width = 8)
    Output
      NULL
    Code
      pillar(1:3, title = "a_long_title", width = 2)
    Output
      NULL

# `pillar_from_shaft()` snapshot test

    Code
      pillar_from_shaft(new_pillar_title("a"), new_pillar_type(1:3), pillar_shaft(1:3),
      NULL)
    Output
      <pillar>
          a
      <int>
          1
          2
          3
    Code
      names(pillar_from_shaft(new_pillar_title("a"), new_pillar_type(1:3),
      pillar_shaft(1:3), 5))
    Output
      [1] "title" "type"  "data" 
    Code
      pillar_from_shaft(new_pillar_title("a"), new_pillar_type(1:3), pillar_shaft(1:3),
      2)
    Output
      NULL
    Code
      pillar_from_shaft(new_pillar_title("a"), new_pillar_type(1:3), pillar_shaft(
        123456789), 5)
    Output
      NULL
    Code
      pillar_from_shaft(new_pillar_title(NULL), new_pillar_type(1), pillar_shaft(num(
        1e+06 * 1:2, notation = "sci", fixed_exponent = 3)), NULL)
    Output
      <pillar>
      [e3]
      1000
      2000

# `new_pillar()` snapshot test

    Code
      x <- new_pillar(list(data = pillar_component(new_pillar_shaft_simple(c("a",
        "bcd")))))
      x
    Output
      <pillar>
      a  
      bcd
    Code
      class(new_pillar(list(), class = "my_pillar"))
    Output
      [1] "my_pillar" "pillar"   
    Code
      get_width(new_pillar(list(), width = 7))
    Output
      [1] 7

---

    Code
      new_pillar(list(pillar_component(new_pillar_shaft_simple("a"))))
    Condition
      Error in `new_pillar()`:
      ! All components must have names.

# `format.pillar()` snapshot test

    Code
      format(pillar(1:3, "a"))
    Output
          a
      <int>
          1
          2
          3
    Code
      format(pillar(1:3, "a"), width = 7)
    Output
          a
      <int>
          1
          2
          3
    Code
      format(pillar(1:3, "a", width = 6))
    Output
          a
      <int>
          1
          2
          3
    Code
      format(pillar(c("abcdef", "gh"), "a"), width = 5)
    Output
      a    
      <chr>
      abcd~
      gh   

# `print.pillar()` snapshot test

    Code
      print(pillar(c(1.5, NA, 10), "dbl"))
    Output
      <pillar>
        dbl
      <dbl>
        1.5
       NA  
       10  
    Code
      print(pillar(1:3, "a"), width = 7)
    Output
      <pillar>
          a
      <int>
          1
          2
          3

