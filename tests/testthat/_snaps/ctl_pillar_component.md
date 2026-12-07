# `new_pillar_component()` snapshot test

    Code
      new_pillar_component(list("a"), width = 1)
    Output
      [[1]]
      [1] "a"
      
      attr(,"width")
      [1] 1
      attr(,"min_width")
      [1] 1
      attr(,"class")
      [1] "pillar_component"
    Code
      new_pillar_component(list("abc"), width = 3, min_width = 2)
    Output
      [[1]]
      [1] "abc"
      
      attr(,"width")
      [1] 3
      attr(,"min_width")
      [1] 2
      attr(,"class")
      [1] "pillar_component"

---

    Code
      new_pillar_component("a", width = 1)
    Condition
      Error in `new_pillar_component()`:
      ! rlang::is_bare_list(x) is not TRUE
    Code
      new_pillar_component(list("a", "b"), width = 1)
    Condition
      Error in `new_pillar_component()`:
      ! length(x) == 1 is not TRUE
    Code
      new_pillar_component(list("a"), width = 1.5)
    Condition
      Error in `new_pillar_component()`:
      ! is_integerish(width) is not TRUE

# `pillar_component()` snapshot test

    Code
      pillar_component(new_pillar_title("title"))
    Output
      [[1]]
      [[1]]
      [1] "title"
      
      attr(,"class")
      [1] "pillar_title"
      attr(,"width")
      [1] 5
      attr(,"min_width")
      [1] 5
      
      attr(,"width")
      [1] 5
      attr(,"min_width")
      [1] 5
      attr(,"class")
      [1] "pillar_component"
    Code
      pillar_component(new_pillar_shaft_simple("abcdef", min_width = 3))
    Output
      [[1]]
      <pillar_ornament>
      abcdef
      
      attr(,"width")
      [1] 6
      attr(,"min_width")
      [1] 3
      attr(,"class")
      [1] "pillar_component"

# `pillar_get_width()` snapshot test

    Code
      pillar_get_width(pillar(1:3, "a_long_title"))
    Output
      [1] 12
    Code
      pillar_get_width(pillar(c("abc", "defghijklmnopqrstuvwxyz")))
    Output
      [1] 23

# `pillar_get_min_width()` snapshot test

    Code
      pillar_get_min_width(pillar(1:3, "a_long_title"))
    Output
      [1] 12
    Code
      pillar_get_min_width(pillar(c("abc", "defghijklmnopqrstuvwxyz")))
    Output
      [1] 5

# `pillar_format_parts_2()` snapshot test

    Code
      pillar_format_parts_2(pillar(1:3, "a"), 5)
    Output
      $max_extent
      [1] 5
      
      $aligned
      [1] "    a" "<int>" "    1" "    2" "    3"
      
      $components
      [1] "title" "type"  "data" 
      
    Code
      pillar_format_parts_2(pillar(c("abcdef", "gh"), "a_long_title"), 4)
    Output
      $max_extent
      [1] 4
      
      $aligned
      [1] "a_~1" "<ch>" "abc~" "gh  "
      
      $components
      [1] "title" "type"  "data" 
      
    Code
      pillar_format_parts_2(pillar(c("abcdef", "gh"), "a_long_title"), 8,
      footnote_idx = 3L)
    Output
      $max_extent
      [1] 8
      
      $aligned
      [1] "a_long~3" "<chr>   " "abcdef  " "gh      "
      
      $components
      [1] "title" "type"  "data" 
      
    Code
      local({
        local_colors()
        pillar_format_parts_2(pillar(1:3, "a"), 5, is_focus = TRUE)
      })
    Output
      $max_extent
      [1] 5
      
      $aligned
      [1] "    a"                                              
      [2] "\033[4m\033[3m\033[90m<int>\033[39m\033[23m\033[24m"
      [3] "    1"                                              
      [4] "    2"                                              
      [5] "    3"                                              
      
      $components
      [1] "title" "type"  "data" 
      

