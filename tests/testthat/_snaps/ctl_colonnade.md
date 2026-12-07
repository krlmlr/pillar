# `ctl_colonnade()` snapshot test

    Code
      ctl_colonnade(list(a = 1:3, b = c("x", "y", "z")), width = 30)
    Output
      $body
            a b    
        <int> <chr>
      1     1 x    
      2     2 y    
      3     3 z    
      
      $extra_cols
      list()
      
      $abbrev_cols
      character(0)
      
      $abbrev_col_idxs
      numeric(0)
      
    Code
      ctl_colonnade(list(a = 1:3, b = c("x", "y", "z"), c = c(1.5, 2, 3)),
      has_row_id = FALSE, width = 12)
    Output
      $body
          a b    
      <int> <chr>
          1 x    
          2 y    
          3 z    
      
      $extra_cols
      $extra_cols$c
      [1] 1.5 2.0 3.0
      
      
      $abbrev_cols
      character(0)
      
      $abbrev_col_idxs
      numeric(0)
      
    Code
      ctl_colonnade(list(a = 1:3, b = c("x", "y", "z"), c = c(1.5, 2, 3)),
      has_row_id = "*", width = 14, focus = "c")
    Output
      $body
            a     c
      * <int> <dbl>
      1     1   1.5
      2     2   2  
      3     3   3  
      
      $extra_cols
      $extra_cols$b
      [1] "x" "y" "z"
      
      
      $abbrev_cols
      character(0)
      
      $abbrev_col_idxs
      numeric(0)
      
    Code
      ctl_colonnade(list(a = integer(), b = character()), width = 30)
    Output
      $body
      
      $extra_cols
      $extra_cols$a
      integer(0)
      
      $extra_cols$b
      character(0)
      
      
      $abbrev_cols
      character(0)
      
      $abbrev_col_idxs
      numeric(0)
      

---

    Code
      ctl_colonnade(list(a = 1:3), width = 30, focus = "b")
    Condition
      Error in `ctl_colonnade()`:
      ! all(focus %in% names(x)) is not TRUE

# `new_emit_tiers_callbacks()` snapshot test

    Code
      cb <- new_emit_tiers_callbacks(new_tbl(), NULL, 0L, FALSE, identity, toupper,
      tolower, nchar)
      names(cb)
    Output
      [1] "controller"           "rowid"                "rowid_width"         
      [4] "has_star"             "on_tier"              "on_extra_cols"       
      [7] "on_abbrev_col"        "on_get_n_abbrev_cols"
    Code
      cb$controller
    Output
      # A data frame: 0 x 0
    Code
      cb$rowid_width
    Output
      [1] 0
    Code
      cb$has_star
    Output
      [1] FALSE
    Code
      cb$on_extra_cols("a")
    Output
      [1] "A"
    Code
      cb$on_get_n_abbrev_cols("abc")
    Output
      [1] 3

# `do_emit_tiers()` snapshot test

    Code
      do_emit_tiers(x, c(13, 13), 0, cb, NULL)
      tiers
    Output
      [[1]]
      [1] "      a" "  <int>" "1     1" "2     2" "3     3"
      
      [[2]]
      [1] "  a_long_title" "  <chr>       " "1 x           " "2 y           "
      [5] "3 z           "
      
    Code
      extra_cols$cols
    Output
      [[1]]
      [1] "c" "d"
      
    Code
      abbrev_cols
    Output
      character(0)

# `new_emit_pillars_callbacks()` snapshot test

    Code
      cb <- new_emit_pillars_callbacks(new_tbl(), identity, identity, toupper,
      identity, identity, tolower, nchar)
      names(cb)
    Output
      [1] "controller"           "on_start_tier"        "on_end_tier"         
      [4] "on_pillar"            "on_top_level_pillar"  "on_extra_cols"       
      [7] "on_abbrev_col"        "on_get_n_abbrev_cols"
    Code
      cb$controller
    Output
      # A data frame: 0 x 0
    Code
      cb$on_pillar("a")
    Output
      [1] "A"
    Code
      cb$on_abbrev_col("A")
    Output
      [1] "a"
    Code
      cb$on_get_n_abbrev_cols("abc")
    Output
      [1] 3

# `emit_pillars()` snapshot test

    Code
      x <- new_tbl(list(a = 1:2, b = c("x", "y"), c = c(1.5, 2)))
      cb <- new_test_emit_pillars_callbacks()
      emit_pillars(x, 20, cb$cb, NULL)
      cb$events()
    Output
      [1] "start_tier"                  "pillar: a | <int> | 1 | 2"  
      [3] "top_level_pillar"            "pillar: b | <chr> | x | y"  
      [5] "top_level_pillar"            "pillar: c | <dbl> | 1.5 | 2"
      [7] "top_level_pillar"            "end_tier"                   
    Code
      cb <- new_test_emit_pillars_callbacks()
      emit_pillars(x, c(8, 8), cb$cb, "c")
      cb$events()
    Output
      [1] "start_tier"                  "pillar: a | <int> | 1 | 2"  
      [3] "top_level_pillar"            "extra_cols: b"              
      [5] "end_tier"                    "start_tier"                 
      [7] "pillar: c | <dbl> | 1.5 | 2" "end_tier"                   

# `do_emit_focus_pillars()` snapshot test

    Code
      x <- new_tbl(list(a = 1:2, b = c("x", "y"), c = c(1.5, 2)))
      cb <- new_test_emit_pillars_callbacks()
      do_emit_focus_pillars(x, 12, cb$cb, "c")
      cb$events()
    Output
      [1] "pillar: a | <int> | 1 | 2"   "top_level_pillar"           
      [3] "extra_cols: b"               "pillar: c | <dbl> | 1.5 | 2"
    Code
      cb <- new_test_emit_pillars_callbacks()
      do_emit_focus_pillars(x, 12, cb$cb, NULL)
    Output
      NULL
    Code
      cb$events()
    Output
      [1] "pillar: a | <int> | 1 | 2" "top_level_pillar"         
      [3] "pillar: b | <chr> | x | y" "top_level_pillar"         
      [5] "extra_cols: c"            

---

    Code
      do_emit_focus_pillars(as.list(x), 12, cb$cb, NULL)
    Condition
      Error in `do_emit_focus_pillars()`:
      ! is.data.frame(x) is not TRUE

# `advance_emit_pillars()` snapshot test

    Code
      x <- new_tbl(list(a = 1:2, b = c("x", "y")))
      cb <- new_test_emit_pillars_callbacks()
      advance_emit_pillars(0L, 1L, x, 20, cb$cb)
    Output
      $x_pos
      [1] 11
      
      $tier_pos
      [1] 1
      
    Code
      cb$events()
    Output
      [1] "pillar: a | <int> | 1 | 2" "top_level_pillar"         
      [3] "pillar: b | <chr> | x | y" "top_level_pillar"         
    Code
      cb <- new_test_emit_pillars_callbacks()
      advance_emit_pillars(6L, 1L, x, c(3, 20), cb$cb)
    Output
      $x_pos
      [1] 11
      
      $tier_pos
      [1] 2
      
    Code
      cb$events()
    Output
      [1] "end_tier"                  "start_tier"               
      [3] "pillar: a | <int> | 1 | 2" "top_level_pillar"         
      [5] "pillar: b | <chr> | x | y" "top_level_pillar"         

# `do_emit_pillars()` snapshot test

    Code
      x <- new_tbl(list(a = 1:2, b = c("x", "y"), c = c(1.5, 2)))
      cb <- new_test_emit_pillars_callbacks()
      do_emit_pillars(x, 20, cb$cb)
    Output
      $tiers
      [1] 0
      
      $width
      [1] 17
      
    Code
      cb$events()
    Output
      [1] "pillar: a | <int> | 1 | 2"   "top_level_pillar"           
      [3] "pillar: b | <chr> | x | y"   "top_level_pillar"           
      [5] "pillar: c | <dbl> | 1.5 | 2" "top_level_pillar"           
    Code
      cb <- new_test_emit_pillars_callbacks()
      do_emit_pillars(x, c(11, 11), cb$cb)
    Output
      $tiers
      [1] 1
      
      $width
      [1] 5
      
    Code
      cb$events()
    Output
      [1] "pillar: a | <int> | 1 | 2"   "top_level_pillar"           
      [3] "pillar: b | <chr> | x | y"   "top_level_pillar"           
      [5] "end_tier"                    "start_tier"                 
      [7] "pillar: c | <dbl> | 1.5 | 2" "top_level_pillar"           
    Code
      cb <- new_test_emit_pillars_callbacks()
      do_emit_pillars(x, 12, cb$cb)
    Output
      $tiers
      [1] 0
      
      $width
      [1] 11
      
    Code
      cb$events()
    Output
      [1] "pillar: a | <int> | 1 | 2" "top_level_pillar"         
      [3] "pillar: b | <chr> | x | y" "top_level_pillar"         
      [5] "extra_cols: c"            
    Code
      cb <- new_test_emit_pillars_callbacks()
      do_emit_pillars(new_tbl(list(df = x)), 12, cb$cb)
    Output
      $tiers
      [1] 0
      
      $width
      [1] 11
      
    Code
      cb$events()
    Output
      [1] "pillar: df$a | <int> | 1 | 2" "pillar: $b | <chr> | x | y"  
      [3] "extra_cols: df$c"             "top_level_pillar"            

# `compute_used_width()` snapshot test

    Code
      compute_used_width(c(10, 20), 5)
    Output
      $tiers
      [1] 0
      
      $width
      [1] 5
      
    Code
      compute_used_width(c(10, 20), 15)
    Output
      $tiers
      [1] 1
      
      $width
      [1] 15
      
    Code
      compute_used_width(c(10, 20), 25)
    Output
      $tiers
      [1] 1
      
      $width
      [1] 20
      

# `compute_sub_tier_widths()` snapshot test

    Code
      compute_sub_tier_widths(c(20, 20), 0L, 1L, 10, 1)
    Output
      [1] 10
    Code
      compute_sub_tier_widths(c(20, 20), 5L, 1L, 10, 1)
    Output
      [1] 4
    Code
      compute_sub_tier_widths(c(20, 20, 20), 5L, 1L, 10, 3)
    Output
      [1] 14 20 10
    Code
      compute_sub_tier_widths(c(20, 20), 0L, 2L, 10, 2)
    Output
      [1] 10

---

    Code
      compute_sub_tier_widths(c(20, 20), 0L, 2L, 10, 1)
    Condition
      Error in `compute_sub_tier_widths()`:
      ! tier_pos <= tier_target is not TRUE

# `advance_pos()` snapshot test

    Code
      advance_pos(0L, 1L, list(tiers = 0L, width = 5L))
    Output
      $x_pos
      [1] 5
      
      $tier_pos
      [1] 1
      
    Code
      advance_pos(5L, 1L, list(tiers = 0L, width = 5L))
    Output
      $x_pos
      [1] 11
      
      $tier_pos
      [1] 1
      
    Code
      advance_pos(5L, 1L, list(tiers = 1L, width = 7L))
    Output
      $x_pos
      [1] 7
      
      $tier_pos
      [1] 2
      
    Code
      advance_pos(5L, 1L, NULL)
    Output
      $x_pos
      [1] 5
      
      $tier_pos
      [1] 1
      

# `emit_extra_cols()` snapshot test

    Code
      x <- new_tbl(list(a = 1:2, `b c` = c("x", "y")))
      cb <- new_test_emit_pillars_callbacks()
      emit_extra_cols(NULL, x, NULL, cb$cb)
    Output
      NULL
    Code
      emit_extra_cols("b c", x, NULL, cb$cb)
      emit_extra_cols(c("a", "b c"), x, "df", cb$cb)
      emit_extra_cols(3, matrix(1:6, nrow = 2), "m", cb$cb)
      emit_extra_cols(2:3, matrix(1:6, nrow = 2), c("df", "m"), cb$cb)
      cb$events()
    Output
      [1] "extra_cols: `b c`"      "extra_cols: df$a$`b c`" "extra_cols: m$[3]"     
      [4] "extra_cols: df$m$[2:3]"

# `format_colonnade_tier_2()` snapshot test

    Code
      format_colonnade_tier_2(list(c("a", "1", "2"), c("b", "x", "y")))
    Output
      [1] "a b" "1 x" "2 y"
    Code
      format_colonnade_tier_2(list(c("a", "1", "2")))
    Output
      [1] "a" "1" "2"
    Code
      format_colonnade_tier_2(list())
    Output
      character(0)

# `new_colonnade_body()` snapshot test

    Code
      new_colonnade_body(list(c("a", "1"), c("b", "x")), extra_cols = list(c = 1:3),
      abbrev_cols = "a_long_title")
    Output
      $body
      a
      1
      b
      x
      
      $extra_cols
      $extra_cols$c
      [1] 1 2 3
      
      
      $abbrev_cols
      [1] "a_long_title"
      
      $abbrev_col_idxs
      numeric(0)
      
    Code
      new_colonnade_body(list(), extra_cols = new_tbl(list(c = 1:3)), abbrev_cols = character(),
      abbrev_col_idxs = 1)
    Output
      $body
      
      $extra_cols
      $extra_cols$c
      [1] 1 2 3
      
      
      $abbrev_cols
      character(0)
      
      $abbrev_col_idxs
      [1] 1
      

# output test

    Code
      ctl_colonnade(rep(list(paste(letters, collapse = " ")), 4), width = Inf)
    Output
      $body
        ``                                                 
        <chr>                                              
      1 a b c d e f g h i j k l m n o p q r s t u v w x y z
        ``                                                 
        <chr>                                              
      1 a b c d e f g h i j k l m n o p q r s t u v w x y z
        ``                                                 
        <chr>                                              
      1 a b c d e f g h i j k l m n o p q r s t u v w x y z
        ``                                                 
        <chr>                                              
      1 a b c d e f g h i j k l m n o p q r s t u v w x y z
      
      $extra_cols
      list()
      
      $abbrev_cols
      character(0)
      
      $abbrev_col_idxs
      numeric(0)
      

# tests from tibble

    Code
      ctl_colonnade(mtcars[1:8, ], has_row_id = "*", width = 30)
    Output
      $body
          mpg   cyl  disp    hp
      * <dbl> <dbl> <dbl> <dbl>
      1  21       6  160    110
      2  21       6  160    110
      3  22.8     4  108     93
      4  21.4     6  258    110
      5  18.7     8  360    175
      6  18.1     6  225    105
      7  14.3     8  360    245
      8  24.4     4  147.    62
      
      $extra_cols
      $extra_cols$drat
      [1] 3.90 3.90 3.85 3.08 3.15 2.76 3.21 3.69
      
      $extra_cols$wt
      [1] 2.620 2.875 2.320 3.215 3.440 3.460 3.570 3.190
      
      $extra_cols$qsec
      [1] 16.46 17.02 18.61 19.44 17.02 20.22 15.84 20.00
      
      $extra_cols$vs
      [1] 0 0 1 1 0 1 0 1
      
      $extra_cols$am
      [1] 1 1 1 0 0 0 0 0
      
      $extra_cols$gear
      [1] 4 4 4 3 3 3 3 4
      
      $extra_cols$carb
      [1] 4 4 1 1 2 1 4 2
      
      
      $abbrev_cols
      character(0)
      
      $abbrev_col_idxs
      numeric(0)
      
    Code
      ctl_colonnade(trees[1:5, ], width = 20)
    Output
      $body
        Girth Height
        <dbl>  <dbl>
      1   8.3     70
      2   8.6     65
      3   8.8     63
      4  10.5     72
      5  10.7     81
      
      $extra_cols
      $extra_cols$Volume
      [1] 10.3 10.3 10.2 16.4 18.8
      
      
      $abbrev_cols
      character(0)
      
      $abbrev_col_idxs
      numeric(0)
      
    Code
      ctl_colonnade(trees[1:5, ], width = 10)
    Output
      $body
        Girth
        <dbl>
      1   8.3
      2   8.6
      3   8.8
      4  10.5
      5  10.7
      
      $extra_cols
      $extra_cols$Height
      [1] 70 65 63 72 81
      
      $extra_cols$Volume
      [1] 10.3 10.3 10.2 16.4 18.8
      
      
      $abbrev_cols
      character(0)
      
      $abbrev_col_idxs
      numeric(0)
      
    Code
      ctl_colonnade(trees[1:3, ], width = 10)
    Output
      $body
        Girth
        <dbl>
      1   8.3
      2   8.6
      3   8.8
      
      $extra_cols
      $extra_cols$Height
      [1] 70 65 63
      
      $extra_cols$Volume
      [1] 10.3 10.3 10.2
      
      
      $abbrev_cols
      character(0)
      
      $abbrev_col_idxs
      numeric(0)
      
    Code
      ctl_colonnade(df_all, width = 30)
    Output
      $body
            a     b c     d    
        <dbl> <int> <lgl> <chr>
      1   1       1 TRUE  a    
      2   2.5     2 FALSE b    
      3  NA      NA NA    <NA> 
      
      $extra_cols
      $extra_cols$e
      [1] a    b    <NA>
      Levels: a b
      
      $extra_cols$f
      [1] "2015-12-10" "2015-12-11" NA          
      
      $extra_cols$g
      [1] "2015-12-09 10:51:35 UTC" "2015-12-09 10:51:36 UTC"
      [3] NA                       
      
      $extra_cols$h
      $extra_cols$h[[1]]
      [1] 1
      
      $extra_cols$h[[2]]
      [1] 2
      
      $extra_cols$h[[3]]
      [1] NA
      
      
      $extra_cols$i
      $extra_cols$i[[1]]
      $extra_cols$i[[1]][[1]]
      [1] 1
      
      $extra_cols$i[[1]][[2]]
      [1] 2 3
      
      
      $extra_cols$i[[2]]
      $extra_cols$i[[2]][[1]]
      [1] 4 5 6
      
      
      $extra_cols$i[[3]]
      $extra_cols$i[[3]][[1]]
      [1] NA
      
      
      
      
      $abbrev_cols
      character(0)
      
      $abbrev_col_idxs
      numeric(0)
      
    Code
      ctl_colonnade(df_all, width = 300)
    Output
      $body
            a     b c     d     e     f          g                   h        
        <dbl> <int> <lgl> <chr> <fct> <date>     <dttm>              <list>   
      1   1       1 TRUE  a     a     2015-12-10 2015-12-09 10:51:35 <int [1]>
      2   2.5     2 FALSE b     b     2015-12-11 2015-12-09 10:51:36 <int [1]>
      3  NA      NA NA    <NA>  <NA>  NA         NA                  <int [1]>
        i         
        <list>    
      1 <list [2]>
      2 <list [1]>
      3 <list [1]>
      
      $extra_cols
      list()
      
      $abbrev_cols
      character(0)
      
      $abbrev_col_idxs
      numeric(0)
      
    Code
      options(width = 70)
      ctl_colonnade(df_all, width = 300)
    Output
      $body
            a     b c     d     e     f          g                  
        <dbl> <int> <lgl> <chr> <fct> <date>     <dttm>             
      1   1       1 TRUE  a     a     2015-12-10 2015-12-09 10:51:35
      2   2.5     2 FALSE b     b     2015-12-11 2015-12-09 10:51:36
      3  NA      NA NA    <NA>  <NA>  NA         NA                 
        h         i         
        <list>    <list>    
      1 <int [1]> <list [2]>
      2 <int [1]> <list [1]>
      3 <int [1]> <list [1]>
      
      $extra_cols
      list()
      
      $abbrev_cols
      character(0)
      
      $abbrev_col_idxs
      numeric(0)
      
    Code
      options(width = 60)
      ctl_colonnade(df_all, width = 300)
    Output
      $body
            a     b c     d     e     f         
        <dbl> <int> <lgl> <chr> <fct> <date>    
      1   1       1 TRUE  a     a     2015-12-10
      2   2.5     2 FALSE b     b     2015-12-11
      3  NA      NA NA    <NA>  <NA>  NA        
        g                   h         i         
        <dttm>              <list>    <list>    
      1 2015-12-09 10:51:35 <int [1]> <list [2]>
      2 2015-12-09 10:51:36 <int [1]> <list [1]>
      3 NA                  <int [1]> <list [1]>
      
      $extra_cols
      list()
      
      $abbrev_cols
      character(0)
      
      $abbrev_col_idxs
      numeric(0)
      
    Code
      options(width = 50)
      ctl_colonnade(df_all, width = 300)
    Output
      $body
            a     b c     d     e     f         
        <dbl> <int> <lgl> <chr> <fct> <date>    
      1   1       1 TRUE  a     a     2015-12-10
      2   2.5     2 FALSE b     b     2015-12-11
      3  NA      NA NA    <NA>  <NA>  NA        
        g                   h         i         
        <dttm>              <list>    <list>    
      1 2015-12-09 10:51:35 <int [1]> <list [2]>
      2 2015-12-09 10:51:36 <int [1]> <list [1]>
      3 NA                  <int [1]> <list [1]>
      
      $extra_cols
      list()
      
      $abbrev_cols
      character(0)
      
      $abbrev_col_idxs
      numeric(0)
      
    Code
      options(width = 40)
      ctl_colonnade(df_all, width = 300)
    Output
      $body
            a     b c     d     e    
        <dbl> <int> <lgl> <chr> <fct>
      1   1       1 TRUE  a     a    
      2   2.5     2 FALSE b     b    
      3  NA      NA NA    <NA>  <NA> 
        f          g                  
        <date>     <dttm>             
      1 2015-12-10 2015-12-09 10:51:35
      2 2015-12-11 2015-12-09 10:51:36
      3 NA         NA                 
        h         i         
        <list>    <list>    
      1 <int [1]> <list [2]>
      2 <int [1]> <list [1]>
      3 <int [1]> <list [1]>
      
      $extra_cols
      list()
      
      $abbrev_cols
      character(0)
      
      $abbrev_col_idxs
      numeric(0)
      
    Code
      options(width = 30)
      ctl_colonnade(df_all, width = 300)
    Output
      $body
            a     b c     d    
        <dbl> <int> <lgl> <chr>
      1   1       1 TRUE  a    
      2   2.5     2 FALSE b    
      3  NA      NA NA    <NA> 
        e     f         
        <fct> <date>    
      1 a     2015-12-10
      2 b     2015-12-11
      3 <NA>  NA        
        g                  
        <dttm>             
      1 2015-12-09 10:51:35
      2 2015-12-09 10:51:36
      3 NA                 
        h         i         
        <list>    <list>    
      1 <int [1]> <list [2]>
      2 <int [1]> <list [1]>
      3 <int [1]> <list [1]>
      
      $extra_cols
      list()
      
      $abbrev_cols
      character(0)
      
      $abbrev_col_idxs
      numeric(0)
      
    Code
      options(width = 20)
      ctl_colonnade(df_all, width = 300)
    Output
      $body
            a     b c    
        <dbl> <int> <lgl>
      1   1       1 TRUE 
      2   2.5     2 FALSE
      3  NA      NA NA   
        d     e    
        <chr> <fct>
      1 a     a    
      2 b     b    
      3 <NA>  <NA> 
        f         
        <date>    
      1 2015-12-10
      2 2015-12-11
      3 NA        
      
      $extra_cols
      $extra_cols$g
      [1] "2015-12-09 10:51:35 UTC"
      [2] "2015-12-09 10:51:36 UTC"
      [3] NA                       
      
      $extra_cols$h
      $extra_cols$h[[1]]
      [1] 1
      
      $extra_cols$h[[2]]
      [1] 2
      
      $extra_cols$h[[3]]
      [1] NA
      
      
      $extra_cols$i
      $extra_cols$i[[1]]
      $extra_cols$i[[1]][[1]]
      [1] 1
      
      $extra_cols$i[[1]][[2]]
      [1] 2 3
      
      
      $extra_cols$i[[2]]
      $extra_cols$i[[2]][[1]]
      [1] 4 5 6
      
      
      $extra_cols$i[[3]]
      $extra_cols$i[[3]][[1]]
      [1] NA
      
      
      
      
      $abbrev_cols
      character(0)
      
      $abbrev_col_idxs
      numeric(0)
      
    Code
      list_with_ctl <- list(c("\n", "\""), factor(c("\n", "\n")))
      names(list_with_ctl) <- c("\n", "\r")
      ctl_colonnade(list_with_ctl, width = 30)
    Output
      $body
        `\n`  `\r` 
        <chr> <fct>
      1 "\n"  "\n" 
      2 "\""  "\n" 
      
      $extra_cols
      list()
      
      $abbrev_cols
      character(0)
      
      $abbrev_col_idxs
      numeric(0)
      
    Code
      ctl_colonnade(list(a = c("", " ", "a ", " a")), width = 30)
    Output
      $body
        a    
        <chr>
      1 ""   
      2 " "  
      3 "a " 
      4 " a" 
      
      $extra_cols
      list()
      
      $abbrev_cols
      character(0)
      
      $abbrev_col_idxs
      numeric(0)
      
    Code
      ctl_colonnade(list(`mean(x)` = 5, `var(x)` = 3), width = 30)
    Output
      $body
        `mean(x)` `var(x)`
            <dbl>    <dbl>
      1         5        3
      
      $extra_cols
      list()
      
      $abbrev_cols
      character(0)
      
      $abbrev_col_idxs
      numeric(0)
      

# NA names

    Code
      x <- list(`NA` = 1:3, set_to_NA = 4:6)
      names(x)[[2]] <- NA_character_
      ctl_colonnade(x, width = 30)
    Output
      $body
         `NA`    ``
        <int> <int>
      1     1     4
      2     2     5
      3     3     6
      
      $extra_cols
      list()
      
      $abbrev_cols
      character(0)
      
      $abbrev_col_idxs
      numeric(0)
      

# sep argument

    Code
      ctl_colonnade(x, width = 30)
    Output
      $body
          sep
        <int>
      1     1
      2     2
      3     3
      
      $extra_cols
      list()
      
      $abbrev_cols
      character(0)
      
      $abbrev_col_idxs
      numeric(0)
      
    Code
      # dummy

# tibble columns

    Code
      ctl_colonnade(x, width = 30)
    Output
      $body
            a   b$c    $d
        <int> <int> <int>
      1     1     4     7
      2     2     5     8
      3     3     6     9
      
      $extra_cols
      list()
      
      $abbrev_cols
      character(0)
      
      $abbrev_col_idxs
      numeric(0)
      

# tibble columns (nested)

    Code
      ctl_colonnade(x, width = 40)
    Output
      $body
            a   b$c    $d $e$f$g  $$$h
        <int> <int> <int>  <int> <int>
      1     1     4     7     10    13
      2     2     5     8     11    14
      3     3     6     9     12    15
      
      $extra_cols
      list()
      
      $abbrev_cols
      character(0)
      
      $abbrev_col_idxs
      numeric(0)
      

# tibble columns (empty)

    Code
      ctl_colonnade(x, width = 40)
    Output
      $body
            a   b$c    $d $e           c
        <int> <int> <int> <df[,0]> <int>
      1     1     4     7             10
      2     2     5     8             11
      3     3     6     9             12
      
      $extra_cols
      list()
      
      $abbrev_cols
      character(0)
      
      $abbrev_col_idxs
      numeric(0)
      

# matrix columns (unnamed)

    Code
      ctl_colonnade(x, width = 30)
    Output
      $body
            a b[,1]  [,2]
        <int> <int> <int>
      1     1     4     7
      2     2     5     8
      3     3     6     9
      
      $extra_cols
      list()
      
      $abbrev_cols
      character(0)
      
      $abbrev_col_idxs
      numeric(0)
      

# matrix columns (named)

    Code
      ctl_colonnade(x, width = 30)
    Output
      $body
            a b[,"c"] [,"d"]
        <int>   <int>  <int>
      1     1       4      7
      2     2       5      8
      3     3       6      9
      
      $extra_cols
      list()
      
      $abbrev_cols
      character(0)
      
      $abbrev_col_idxs
      numeric(0)
      

# matrix columns (empty)

    Code
      ctl_colonnade(list(a = 1:3, b = matrix(4:6, ncol = 1)[, 0], c = 4:6), width = 30)
    Output
      $body
            a b             c
        <int> <int[,0]> <int>
      1     1               4
      2     2               5
      3     3               6
      
      $extra_cols
      list()
      
      $abbrev_cols
      character(0)
      
      $abbrev_col_idxs
      numeric(0)
      

# filling unused width (#331)

    Code
      data
    Output
      # A data frame: 1 x 3
        month   sentences                                           blah              
        <chr>   <foo>                                               <chr>             
      1 January a b c d e f g h i j k l m n o p q r s t u v w x y z A B C D E F G H I~
    Code
      options(width = 60)
      print(data)
    Output
      # A data frame: 1 x 3
        month   sentences blah                                    
        <chr>   <foo>     <chr>                                   
      1 January a b c d~  A B C D E F G H I J K L M N O P Q R S T~

