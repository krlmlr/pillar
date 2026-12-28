# `ctl_new_pillar()` snapshot test

    Code
      ctl_new_pillar(new_tbl(), 1:3, width = 20)
    Output
      <pillar>
      <int>
          1
          2
          3
    Code
      ctl_new_pillar(new_tbl(), c("a", "bcd"), width = NULL, title = "chr")
    Output
      <pillar>
      chr  
      <chr>
      a    
      bcd  

# `ctl_new_pillar.tbl()` snapshot test

    Code
      ctl_new_pillar(new_tbl(), c(1.5, 10), width = c(20, 30), title = "a_long_title")
    Output
      <pillar>
      a_long_title
             <dbl>
               1.5
              10  
    Code
      ctl_new_pillar(new_tbl(), c(1.5, 10), width = 8, title = "a_long_title")
    Output
      NULL
    Code
      ctl_new_pillar(new_tbl(), c(1.5, 10), width = integer(), title = "a")
    Output
      NULL

# `ctl_new_rowid_pillar()` snapshot test

    Code
      ctl_new_rowid_pillar(new_tbl(), new_tbl(list(a = 1:3)), width = 20)
    Output
      <pillar>
       
       
      1
      2
      3
    Code
      ctl_new_rowid_pillar(new_tbl(), new_tbl(list(a = 1:3)), width = integer())
    Output
      NULL

# `ctl_new_rowid_pillar.tbl()` snapshot test

    Code
      ctl_new_rowid_pillar(new_tbl(), new_tbl(list(a = 1:12)), width = 20, title = "a",
      type = "*")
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
    Code
      names(ctl_new_rowid_pillar(new_tbl(), new_tbl(list(a = 1:12)), width = 20))
    Output
      [1] "title" "type"  "data" 
    Code
      get_width(ctl_new_rowid_pillar(new_tbl(), new_tbl(list(a = 1:12)), width = 20))
    Output
      [1] 2
    Code
      ctl_new_rowid_pillar(new_tbl(), new_tbl(list(a = 1:3)), width = 20, title = "a_long_title")
    Output
      <pillar>
       
       
      1
      2
      3

# `max0()` snapshot test

    Code
      max0(c(1, 3, 2))
    Output
      [1] 3
    Code
      max0(integer())
    Output
      [1] 0

# ctl_new_pillar()

    Code
      ctl_new_pillar(new_tbl(), 1:3, width = 20, title = "a")
    Output
      <pillar>
          a
      <int>
          1
          2
          3

# ctl_new_pillar_list()

    Code
      ctl_new_pillar_list(new_tbl(), 1:3, width = 20, title = "a")
    Output
      [[1]]
      <pillar>
          a
      <int>
          1
          2
          3
      
      attr(,"remaining_width")
      [1] 14
      attr(,"simple")
      [1] TRUE
    Code
      ctl_new_pillar_list(new_tbl(), trees[1:3, ], width = 8, title = "a")
    Output
      [[1]]
      <pillar>
      a$Girth
        <dbl>
          8.3
          8.6
          8.8
      
      attr(,"extra")
      [1] "Height" "Volume"
      attr(,"remaining_width")
      [1] 0
      attr(,"simple")
      [1] FALSE
    Code
      ctl_new_pillar_list(new_tbl(), trees[1:3, ], width = 20, title = "a")
    Output
      [[1]]
      <pillar>
      a$Girth
        <dbl>
          8.3
          8.6
          8.8
      
      [[2]]
      <pillar>
      $Height
        <dbl>
           70
           65
           63
      
      attr(,"extra")
      [1] "Volume"
      attr(,"remaining_width")
      [1] 4
      attr(,"simple")
      [1] FALSE
    Code
      ctl_new_pillar_list(new_tbl(), as.matrix(trees[1:3, ]), width = 8, title = "a")
    Output
      list()
      attr(,"extra")
      [1] 1 2 3
      attr(,"remaining_width")
      [1] 8
      attr(,"simple")
      [1] FALSE
    Code
      ctl_new_pillar_list(new_tbl(), as.matrix(trees[1:3, ]), width = 20, title = "a")
    Output
      [[1]]
      <pillar>
      a[,"Girth"]
            <dbl>
              8.3
              8.6
              8.8
      
      attr(,"extra")
      [1] 2 3
      attr(,"remaining_width")
      [1] 8
      attr(,"simple")
      [1] FALSE
    Code
      ctl_new_pillar_list(new_tbl(), matrix(1:6, ncol = 2), width = 8, title = "a")
    Output
      [[1]]
      <pillar>
      a[,1]
      <int>
          1
          2
          3
      
      attr(,"extra")
      [1] 2
      attr(,"remaining_width")
      [1] 2
      attr(,"simple")
      [1] FALSE
    Code
      ctl_new_pillar_list(new_tbl(), matrix(1:6, ncol = 2), width = 20, title = "a")
    Output
      [[1]]
      <pillar>
      a[,1]
      <int>
          1
          2
          3
      
      [[2]]
      <pillar>
       [,2]
      <int>
          4
          5
          6
      
      attr(,"extra")
      integer(0)
      attr(,"remaining_width")
      [1] 8
      attr(,"simple")
      [1] FALSE
    Code
      ctl_new_pillar_list(new_tbl(), matrix(1:6, ncol = 3), width = 10, title = "a")
    Output
      [[1]]
      <pillar>
      a[,1]
      <int>
          1
          2
      
      attr(,"extra")
      [1] 2 3
      attr(,"remaining_width")
      [1] 4
      attr(,"simple")
      [1] FALSE

# ctl_new_pillar_list() for tables

    Code
      ctl_new_pillar_list(new_tbl(), Titanic, width = 20, title = "a")
    Output
      [[1]]
      <pillar>
                    a
      <table[,2,2,2]>
                0 ...
                0 ...
               35 ...
                0 ...
      
      attr(,"remaining_width")
      [1] 13
      attr(,"simple")
      [1] TRUE

