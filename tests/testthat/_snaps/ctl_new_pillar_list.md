# `ctl_new_pillar_list()` snapshot test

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
      ctl_new_pillar_list(new_tbl(), new_tbl(list(a = 1:3, b = c("x", "y", "z"))),
      width = 20)
    Output
      [[1]]
      <pillar>
          a
      <int>
          1
          2
          3
      
      [[2]]
      <pillar>
      b    
      <chr>
      x    
      y    
      z    
      
      attr(,"extra")
      character(0)
      attr(,"remaining_width")
      [1] 8
      attr(,"simple")
      [1] FALSE

# `ctl_new_pillar_list.tbl()` snapshot test

    Code
      ctl_new_pillar_list(new_tbl(), c(1.5, 10), width = NULL, title = c("a", "b"))
    Output
      [[1]]
      <pillar>
        a$b
      <dbl>
        1.5
       10  
      
      attr(,"simple")
      [1] TRUE
    Code
      ctl_new_pillar_list(new_tbl(), matrix(1:6, nrow = 2), width = 20, title = "m")
    Output
      [[1]]
      <pillar>
      m[,1]
      <int>
          1
          2
      
      [[2]]
      <pillar>
       [,2]
      <int>
          3
          4
      
      [[3]]
      <pillar>
       [,3]
      <int>
          5
          6
      
      attr(,"extra")
      integer(0)
      attr(,"remaining_width")
      [1] 2
      attr(,"simple")
      [1] FALSE
    Code
      ctl_new_pillar_list(new_tbl(), array(1:24, dim = 2:4), width = 20, title = "arr")
    Output
      [[1]]
      <pillar>
              arr
      <int[,3,4]>
            1 ...
            2 ...
      
      attr(,"remaining_width")
      [1] 14
      attr(,"simple")
      [1] TRUE
    Code
      ctl_new_pillar_list(new_tbl(), 1:3, width = 20, title = "a", first_pillar = pillar(
        4:6, "first"))
    Output
      [[1]]
      <pillar>
      first
      <int>
          4
          5
          6
      
      attr(,"remaining_width")
      [1] 14
      attr(,"simple")
      [1] TRUE

# `new_data_frame_pillar_list()` snapshot test

    Code
      x <- new_tbl(list(a = 1:3, `b c` = c("x", "y", "z"), d = c(1.5, 2, 3)))
      new_data_frame_pillar_list(x, new_tbl(), 20, title = NULL)
    Output
      [[1]]
      <pillar>
          a
      <int>
          1
          2
          3
      
      [[2]]
      <pillar>
      `b c`
      <chr>
      x    
      y    
      z    
      
      [[3]]
      <pillar>
          d
      <dbl>
        1.5
        2  
        3  
      
      attr(,"extra")
      character(0)
      attr(,"remaining_width")
      [1] 2
      attr(,"simple")
      [1] FALSE
    Code
      new_data_frame_pillar_list(x, new_tbl(), 12, title = "df")
    Output
      [[1]]
      <pillar>
       df$a
      <int>
          1
          2
          3
      
      [[2]]
      <pillar>
      $`b c`
      <chr> 
      x     
      y     
      z     
      
      attr(,"extra")
      [1] "d"
      attr(,"remaining_width")
      [1] 0
      attr(,"simple")
      [1] FALSE
    Code
      new_data_frame_pillar_list(x, new_tbl(), NULL, title = "df")
    Output
      [[1]]
      <pillar>
       df$a
      <int>
          1
          2
          3
      
    Code
      new_data_frame_pillar_list(x[0], new_tbl(), 20, title = "df")
    Output
      [[1]]
      <pillar>
      df       
      <tbl[,0]>
               
               
               
      
      attr(,"remaining_width")
      [1] 14
      attr(,"simple")
      [1] TRUE
    Code
      new_data_frame_pillar_list(x, new_tbl(), 20, title = NULL, first_pillar = pillar(
        4:6, "first"))
    Output
      [[1]]
      <pillar>
      first
      <int>
          4
          5
          6
      
      [[2]]
      <pillar>
      `b c`
      <chr>
      x    
      y    
      z    
      
      [[3]]
      <pillar>
          d
      <dbl>
        1.5
        2  
        3  
      
      attr(,"extra")
      character(0)
      attr(,"remaining_width")
      [1] 2
      attr(,"simple")
      [1] FALSE

# `new_matrix_pillar_list()` snapshot test

    Code
      x <- matrix(1:6, nrow = 2)
      new_matrix_pillar_list(x, new_tbl(), 20, title = NULL)
    Output
      [[1]]
      <pillar>
       [,1]
      <int>
          1
          2
      
      [[2]]
      <pillar>
       [,2]
      <int>
          3
          4
      
      [[3]]
      <pillar>
       [,3]
      <int>
          5
          6
      
      attr(,"extra")
      integer(0)
      attr(,"remaining_width")
      [1] 2
      attr(,"simple")
      [1] FALSE
    Code
      new_matrix_pillar_list(x, new_tbl(), 12, title = "m")
    Output
      [[1]]
      <pillar>
      m[,1]
      <int>
          1
          2
      
      [[2]]
      <pillar>
       [,2]
      <int>
          3
          4
      
      attr(,"extra")
      [1] 3
      attr(,"remaining_width")
      [1] 0
      attr(,"simple")
      [1] FALSE
    Code
      new_matrix_pillar_list(x, new_tbl(), NULL, title = "m")
    Output
      [[1]]
      <pillar>
      m[,1]
      <int>
          1
          2
      
    Code
      new_matrix_pillar_list(matrix(1:4, nrow = 2, dimnames = list(NULL, c("a", "b"))),
      new_tbl(), 30, title = "m")
    Output
      [[1]]
      <pillar>
      m[,"a"]
        <int>
            1
            2
      
      [[2]]
      <pillar>
      [,"b"]
       <int>
           3
           4
      
      attr(,"extra")
      integer(0)
      attr(,"remaining_width")
      [1] 15
      attr(,"simple")
      [1] FALSE
    Code
      new_matrix_pillar_list(x[, 0], new_tbl(), 20, title = "m")
    Output
      [[1]]
      <pillar>
      m        
      <int[,0]>
               
               
      
      attr(,"remaining_width")
      [1] 14
      attr(,"simple")
      [1] TRUE

# `new_array_pillar_list()` snapshot test

    Code
      new_array_pillar_list(array(1:24, dim = 2:4), new_tbl(), 20, title = "arr")
    Output
      [[1]]
      <pillar>
              arr
      <int[,3,4]>
            1 ...
            2 ...
      
      attr(,"remaining_width")
      [1] 14
      attr(,"simple")
      [1] TRUE
    Code
      new_array_pillar_list(array(1:24, dim = 2:4), new_tbl(), NULL, title = "arr")
    Output
      [[1]]
      <pillar>
              arr
      <int[,3,4]>
            1 ...
            2 ...
      
      attr(,"simple")
      [1] TRUE
    Code
      new_array_pillar_list(array(1:24, dim = 2:4), new_tbl(), 20, title = "arr",
      first_pillar = pillar(4:5, "first"))
    Output
      [[1]]
      <pillar>
      first
      <int>
          4
          5
      

# `deduct_width()` snapshot test

    Code
      deduct_width(20, 5)
    Output
      [1] 14
    Code
      deduct_width(c(20, 30), c(5, 6))
    Output
      [1]  7 30
    Code
      deduct_width(c(3, 30), 5)
    Output
      [1] 24
    Code
      deduct_width(c(5, 30), 5)
    Output
      [1]  0 30
    Code
      deduct_width(3, 5)
    Output
      NULL
    Code
      deduct_width(20, integer())
    Output
      [1] 20

# `new_single_pillar_list()` snapshot test

    Code
      new_single_pillar_list(pillar(1:3, "a"), 20)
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
      new_single_pillar_list(pillar(1:3, "a"), NULL)
    Output
      [[1]]
      <pillar>
          a
      <int>
          1
          2
          3
      
      attr(,"simple")
      [1] TRUE
    Code
      new_single_pillar_list(pillar(1:3, "a"), 5)
    Output
      [[1]]
      <pillar>
          a
      <int>
          1
          2
          3
      
      attr(,"remaining_width")
      [1] 0
      attr(,"simple")
      [1] TRUE

# `new_pillar_list()` snapshot test

    Code
      new_pillar_list(list(pillar(1:3, "a")), extra = "b", remaining_width = 10)
    Output
      [[1]]
      <pillar>
          a
      <int>
          1
          2
          3
      
      attr(,"extra")
      [1] "b"
      attr(,"remaining_width")
      [1] 10
      attr(,"simple")
      [1] FALSE
    Code
      new_pillar_list(list(), extra = NULL, remaining_width = 20, simple = TRUE)
    Output
      list()
      attr(,"remaining_width")
      [1] 20
      attr(,"simple")
      [1] TRUE

# `prepare_title()` snapshot test

    Code
      prepare_title(NULL)
    Output
      NULL
    Code
      prepare_title("a")
    Output
      [1] "a"
    Code
      prepare_title(c("a", "b", "c"))
    Output
      [1] "a$b$c"
    Code
      prepare_title(c("a", "b", "[,1]"))
    Output
      [1] "a$b[,1]"
    Code
      prepare_title("[,1]")
    Output
      [1] "[,1]"

