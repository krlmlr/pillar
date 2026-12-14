# `new_pillar_title()` snapshot test

    Code
      new_pillar_title("title")
    Output
      [[1]]
      [1] "title"
      
      attr(,"class")
      [1] "pillar_title"
      attr(,"width")
      [1] 5
      attr(,"min_width")
      [1] 5
    Code
      new_pillar_title(NULL)
    Output
      [[1]]
      NULL
      
      attr(,"class")
      [1] "pillar_title"
      attr(,"width")
      [1] 0
      attr(,"min_width")
      [1] 0
    Code
      new_pillar_title("")
    Output
      [[1]]
      NULL
      
      attr(,"class")
      [1] "pillar_title"
      attr(,"width")
      [1] 0
      attr(,"min_width")
      [1] 0
    Code
      new_pillar_title(NA_character_)
    Output
      [[1]]
      NULL
      
      attr(,"class")
      [1] "pillar_title"
      attr(,"width")
      [1] 0
      attr(,"min_width")
      [1] 0
    Code
      get_min_width(new_pillar_title("a_very_long_title_for_a_pillar"))
    Output
      [1] 22

# `get_min_title_width()` snapshot test

    Code
      get_min_title_width(10)
    Output
      [1] 10
    Code
      get_min_title_width(30)
    Output
      [1] 22
    Code
      withr::with_options(list(pillar.min_title_chars = 5), get_min_title_width(30))
    Output
      [1] 7
    Code
      withr::with_options(list(pillar.min_title_chars = Inf), get_min_title_width(30))
    Output
      [1] 30

---

    Code
      withr::with_options(list(pillar.min_title_chars = -1), get_min_title_width(30))
    Condition
      Error:
      ! Option pillar.min_title_chars must be a nonnegative number

# `format.pillar_title()` snapshot test

    Code
      format(new_pillar_title("title"))
    Output
      [1] "title"
    Code
      format(new_pillar_title("a_long_title"), width = 6)
    Output
      [1] "a_lon~"
    Code
      format(new_pillar_title("a_long_title"), width = 6, footnote_idx = 2L)
    Output
      [1] "a_lo~2"
    Code
      format(new_pillar_title("a b"))
    Output
      [1] "a b"
    Code
      format(new_pillar_title(NULL))
    Output
      character(0)

# with and without title

    Code
      pillar(add_special(10^(1:6)))
    Output
      <pillar>
        <dbl>
           10
          100
         1000
        10000
       100000
      1000000
           NA
         -Inf
          Inf
    Code
      pillar(add_special(10^(1:6)), title = "crayon")
    Output
      <pillar>
       crayon
        <dbl>
           10
          100
         1000
        10000
       100000
      1000000
           NA
         -Inf
          Inf
    Code
      pillar(add_special(10^(1:6)), title = "short")
    Output
      <pillar>
        short
        <dbl>
           10
          100
         1000
        10000
       100000
      1000000
           NA
         -Inf
          Inf
    Code
      pillar(add_special(10^(1:6)), title = "somewhat_wider")
    Output
      <pillar>
      somewhat_wider
               <dbl>
                  10
                 100
                1000
               10000
              100000
             1000000
                  NA
                -Inf
                 Inf
    Code
      pillar(add_special(10^(1:6)), title = "exactly_fifteen")
    Output
      <pillar>
      exactly_fifteen
                <dbl>
                   10
                  100
                 1000
                10000
               100000
              1000000
                   NA
                 -Inf
                  Inf
    Code
      pillar(add_special(10^(1:6)), title = "absolutely_breaking_all_sensible_boundaries",
      width = 18)
    Output
      NULL

