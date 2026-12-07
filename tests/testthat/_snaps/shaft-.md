# `new_pillar_shaft()` snapshot test

    Code
      shaft <- new_pillar_shaft(list(1:3), width = 5, class = "my_shaft")
      class(shaft)
    Output
      [1] "my_shaft"     "pillar_shaft"
    Code
      get_width(shaft)
    Output
      [1] 5
    Code
      get_min_width(shaft)
    Output
      [1] 5
    Code
      attributes(new_pillar_shaft(list(), width = 5, min_width = 3, type_sum = "lbl",
      extra = "attr", class = "my_shaft"))
    Output
      $extra
      [1] "attr"
      
      $type
      [[1]]
      [1] "lbl"
      
      attr(,"class")
      [1] "pillar_type"
      attr(,"width")
      [1] 5
      attr(,"min_width")
      [1] 5
      
      $class
      [1] "my_shaft"     "pillar_shaft"
      
      $width
      [1] 5
      
      $min_width
      [1] 3
      

---

    Code
      new_pillar_shaft(list(), width = 5)
    Condition
      Error in `new_pillar_shaft()`:
      ! is.character(class) is not TRUE
    Code
      new_pillar_shaft(list(), width = "a", class = "my_shaft")
    Condition
      Error in `new_pillar_shaft()`:
      ! is_bare_numeric(width, 1) is not TRUE
    Code
      new_pillar_shaft(list(), width = 5, subclass = "my_shaft")
    Condition
      Error:
      ! The `subclass` argument of `new_pillar_shaft()` was deprecated in pillar 1.4.0 and is now defunct.
      i Please use the `class` argument instead.

# `pillar_shaft()` snapshot test

    Code
      pillar_shaft(1:3)
    Output
      <pillar_ornament>
      1
      2
      3
    Code
      pillar_shaft(c("a", "bcd"))
    Output
      <pillar_ornament>
      a  
      bcd

# `pillar_shaft.pillar_empty_col()` snapshot test

    Code
      pillar_shaft(new_empty_col_sentinel(1:3))
    Output
      <pillar_ornament>
      

# `print.pillar_shaft()` snapshot test

    Code
      print(pillar_shaft(c(1.5, 10)))
    Output
      <pillar_ornament>
       1.5
      10  
    Code
      print(pillar_shaft(c("abcdef", "gh")), width = 4)
    Output
      <pillar_ornament>
      abc~
      gh  

# `format.pillar_shaft()` snapshot test

    Code
      format(shaft, width = 5)
    Condition
      Error:
      ! Please implement a format() method for class my_shaft

# `pillar_shaft.logical()` snapshot test

    Code
      pillar_shaft(c(TRUE, FALSE, NA))
    Output
      <pillar_ornament>
      TRUE 
      FALSE
      NA   

# `pillar_shaft.numeric()` snapshot test

    Code
      pillar_shaft(c(1.5, 10, NA))
    Output
      <pillar_ornament>
       1.5
      10  
      NA  
    Code
      pillar_shaft(1:3)
    Output
      <pillar_ornament>
      1
      2
      3
    Code
      pillar_shaft(c(1.2345, 10), sigfig = 5)
    Output
      <pillar_ornament>
       1.2345
      10     
    Code
      pillar_shaft(structure(c(1.5, 10), class = "my_numeric"))
    Output
      <pillar_ornament>
       1.5
      10.0

# `pillar_shaft_number_attr()` snapshot test

    Code
      pillar_shaft_number_attr(c(0.012, 0.5), attr(num(1, label = "%", scale = 100),
      "pillar"))
    Output
      <pillar_ornament>
       1.2
      50  
    Code
      pillar_shaft_number_attr(c(1.2345, 10), attr(num(1, sigfig = 2), "pillar"),
      sigfig = 5)
    Output
      <pillar_ornament>
       1.2345
      10     
    Code
      pillar_shaft_number_attr(c(1.2345, 10), NULL)
    Output
      <pillar_ornament>
       1.23
      10   

# `pillar_shaft_number()` snapshot test

    Code
      pillar_shaft_number(c(1.2345, 123.45))
    Output
      <pillar_ornament>
        1.23
      123.  
    Code
      pillar_shaft_number(c(1.2345, 123.45), sigfig = 2)
    Output
      <pillar_ornament>
        1.2
      123. 
    Code
      pillar_shaft_number(c(1.2345, 123.45), digits = 1)
    Output
      <pillar_ornament>
        1.2
      123.4
    Code
      pillar_shaft_number(c(1.2345, 123.45), notation = "sci")
    Output
      <pillar_ornament>
      1.23e0
      1.23e2
    Code
      pillar_shaft_number(c(1.2345, 12345), notation = "eng")
    Output
      <pillar_ornament>
       1.23e0
      12.3 e3
    Code
      pillar_shaft_number(c(1.2345, 12345), notation = "si")
    Output
      <pillar_ornament>
       1.23 
      12.3 k
    Code
      pillar_shaft_number(c(1.2345, 12345), notation = "sci", fixed_exponent = 3)
    Output
      <pillar_ornament>
       0.00123
      12.3    
    Code
      pillar_shaft_number(c(123.456, 123.457), extra_sigfig = TRUE)
    Output
      <pillar_ornament>
      123.456
      123.457
    Code
      pillar_shaft_number(1e+15, notation = "dec")
    Output
      <pillar_ornament>
      1000000000000000
    Code
      pillar_shaft_number(1e+15)
    Output
      <pillar_ornament>
      1e15

---

    Code
      pillar_shaft_number(1, digits = "a")
    Condition
      Error in `pillar_shaft_number()`:
      ! `digits` must be a number.
    Code
      pillar_shaft_number(1, notation = "foo")
    Condition
      Error in `pillar_shaft_number()`:
      ! Internal error: `notation = "foo".

# `pillar_shaft.integer64()` snapshot test

    Code
      pillar_shaft(bit64::as.integer64(c(1, 1e+10, NA)))
    Output
      <pillar_ornament>
                1
      10000000000
               NA
    Code
      pillar_shaft(bit64::as.integer64(123456), sigfig = 2)
    Output
      <pillar_ornament>
      123456

# `pillar_shaft.Surv()` snapshot test

    Code
      pillar_shaft(survival::Surv(c(1, 5, 10), c(1, 0, 1)))
    Output
      <pillar_ornament>
       1 
       5+
      10 

# `pillar_shaft.Surv2()` snapshot test

    Code
      pillar_shaft(survival::Surv2(c(1, 5, 10), c(1, 0, 1)))
    Output
      <pillar_ornament>
       1 
       5+
      10 

# `type_sum.Surv()` snapshot test

    Code
      type_sum(survival::Surv(c(1, 5, 10), c(1, 0, 1)))
    Output
      [1] "Surv"

# `type_sum.Surv2()` snapshot test

    Code
      type_sum(survival::Surv2(c(1, 5, 10), c(1, 0, 1)))
    Output
      [1] "Surv2"

# `pillar_shaft.Date()` snapshot test

    Code
      pillar_shaft(as.Date("2020-02-29") + c(0:1, NA))
    Output
      <pillar_ornament>
      2020-02-29
      2020-03-01
      NA        

# `pillar_shaft.POSIXt()` snapshot test

    Code
      pillar_shaft(as.POSIXct("2020-02-29 12:34:56", tz = "UTC") + c(0, 3600, NA))
    Output
      <pillar_ornament>
      2020-02-29 12:34:56
      2020-02-29 13:34:56
      NA                 
    Code
      pillar_shaft(as.POSIXlt("2020-02-29 12:34:56", tz = "UTC"))
    Output
      <pillar_ornament>
      2020-02-29 12:34:56
    Code
      withr::with_options(list(digits.secs = 3), pillar_shaft(as.POSIXct(
        "2020-02-29 12:34:56.789", tz = "UTC")))
    Output
      <pillar_ornament>
      2020-02-29 12:34:56.789

# `pillar_shaft.character()` snapshot test

    Code
      pillar_shaft(c("a", "bcd", NA))
    Output
      <pillar_ornament>
      a  
      bcd
      <NA>
    Code
      pillar_shaft(c("a", " b", NA))
    Output
      <pillar_ornament>
      "a" 
      " b"
      <NA>
    Code
      pillar_shaft(c("a", "b\"c"))
    Output
      <pillar_ornament>
      "a"   
      "b\"c"
    Code
      get_min_width(pillar_shaft(c("a", "bcdefghijklmnopqrstuvwxyz")))
    Output
      [1] 3
    Code
      get_min_width(pillar_shaft(c("a", "bcdefghijklmnopqrstuvwxyz"), min_width = 7))
    Output
      [1] 7

# `pillar_shaft.glue()` snapshot test

    Code
      pillar_shaft(as_glue(c("a", "bcd", NA)))
    Output
      <pillar_ornament>
      a  
      bcd
      <NA>
    Code
      get_min_width(pillar_shaft(as_glue("abcdefghij"), min_width = 5))
    Output
      [1] 5
    Code
      get_min_width(pillar_shaft(as_glue("abcdefghij")))
    Output
      [1] 3
    Code
      format(pillar_shaft(as_glue("abcdefghij"), shorten = "front"), width = 5)
    Output
      <pillar_ornament>
      ~ghij

# `pillar_shaft.list()` snapshot test

    Code
      pillar_shaft(list(1:3, "a", NULL, trees, matrix(1:6, nrow = 2)))
    Output
      <pillar_ornament>
      <int [3]>    
      <chr [1]>    
      <NULL>       
      <df [31 x 3]>
      <int [2 x 3]>
    Code
      format(pillar_shaft(list(1:3, matrix(1:6, nrow = 2))), width = 10)
    Output
      <pillar_ornament>
      <int [3]> 
      <int[...]>

# `pillar_shaft.factor()` snapshot test

    Code
      pillar_shaft(factor(c("a", "bcd", NA)))
    Output
      <pillar_ornament>
      a  
      bcd
      <NA>

# `pillar_shaft.AsIs()` snapshot test

    Code
      pillar_shaft(I(c(1.5, 10)))
    Output
      <pillar_ornament>
       1.5
      10  
    Code
      pillar_shaft(I(c("a", "bcd")))
    Output
      <pillar_ornament>
      a  
      bcd

# `pillar_shaft.default()` snapshot test

    Code
      pillar_shaft(as.difftime(c(1, 10), units = "mins"))
    Output
      <pillar_ornament>
       1 mins
      10 mins
    Code
      pillar_shaft(complex(real = 1:2, imaginary = 1))
    Output
      <pillar_ornament>
      1+1i
      2+1i

# S4 character class (tidyverse/tibble#1367)

    Code
      pillar(DBI::SQL("x"))
    Output
      <pillar>
      <SQL>
      x    

# Infinite times (#645)

    Code
      pillar(.POSIXct(Inf))
    Output
      <pillar>
      <dttm>
      Inf   

