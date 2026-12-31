# `type_sum()` snapshot test

    Code
      type_sum(1:3)
    Output
      [1] "int"
    Code
      type_sum(c(1.5, 2))
    Output
      [1] "dbl"
    Code
      type_sum("a")
    Output
      [1] "chr"
    Code
      type_sum(TRUE)
    Output
      [1] "lgl"
    Code
      type_sum(Sys.Date())
    Output
      [1] "date"
    Code
      type_sum(list(1))
    Output
      [1] "list"
    Code
      type_sum(trees)
    Output
      [1] "df[,3]"

# `type_sum.ordered()` snapshot test

    Code
      type_sum(ordered(c("a", "b")))
    Output
      [1] "ord"

# `type_sum.factor()` snapshot test

    Code
      type_sum(factor(c("a", "b")))
    Output
      [1] "fct"

# `type_sum.default()` snapshot test

    Code
      type_sum(mean)
    Output
      [1] "fn"
    Code
      type_sum(sum)
    Output
      [1] "fn"
    Code
      type_sum(globalenv())
    Output
      [1] "env"
    Code
      type_sum(quote(a))
    Output
      [1] "sym"
    Code
      type_sum(quote(expr = ))
    Output
      [1] "missing"
    Code
      type_sum(quote(a + b))
    Output
      [1] "language"
    Code
      type_sum(NULL)
    Output
      [1] "NULL"
    Code
      type_sum(structure(1, pillar = list(label = "lbl")))
    Output
      [1] "lbl"

# `vec_ptype_abbr.pillar_empty_col()` snapshot test

    Code
      vctrs::vec_ptype_abbr(new_empty_col_sentinel(1:3))
    Output
      [1] "int"
    Code
      vctrs::vec_ptype_abbr(new_empty_col_sentinel(trees))
    Output
      [1] "df[,3]"

# `obj_sum()` snapshot test

    Code
      obj_sum(1:3)
    Output
      [1] "int [3]"
      attr(,"short")
      [1] "int"
    Code
      obj_sum(trees)
    Output
      [1] "df [31 x 3]"
      attr(,"short")
      [1] "df"
    Code
      obj_sum(list(1, 2))
    Output
      [1] "list [2]"
      attr(,"short")
      [1] "list"
    Code
      obj_sum(mean)
    Output
      [1] "fn"

# `obj_sum.default()` snapshot test

    Code
      obj_sum(c(1.5, 2))
    Output
      [1] "dbl [2]"
      attr(,"short")
      [1] "dbl"
    Code
      obj_sum(matrix(1:6, nrow = 2))
    Output
      [1] "int [2 x 3]"
      attr(,"short")
      [1] "int[...]"
    Code
      obj_sum(Titanic)
    Output
      [1] "table [4 x 2 x 2 x 2]"
      attr(,"short")
      [1] "table[...]"
    Code
      obj_sum(NULL)
    Output
      [1] "NULL"
    Code
      obj_sum(quote(a))
    Output
      [1] "sym"

# `obj_sum.AsIs()` snapshot test

    Code
      obj_sum(I(1:3))
    Output
      [1] "I(int [3])"
    Code
      obj_sum(I(list(1, 2)))
    Output
      [1] "I(list [2])"

# `size_sum()` snapshot test

    Code
      size_sum(1:3)
    Output
      [1] "[3]"
    Code
      size_sum(trees)
    Output
      [1] "[31 x 3]"
    Code
      size_sum(Titanic)
    Output
      [1] "[4 x 2 x 2 x 2]"

# `size_sum.default()` snapshot test

    Code
      size_sum(matrix(1:6, nrow = 2))
    Output
      [1] "[2 x 3]"
    Code
      size_sum(mean)
    Output
      [1] ""
    Code
      size_sum(NULL)
    Output
      [1] ""

# works with glimpse

    Code
      glimpse(new_tbl(list(foo = foo, bar = bar)))
    Output
      Rows: 3
      Columns: 2
      $ foo AsIs 2011, 2012, 2013
      $ bar VeryLong 2011, 2012, 2013

# can override

    Code
      new_tbl(list(foo = foo, bar = bar))
    Output
      # A data frame: 3 x 2
        foo  bar     
        AsIs VeryLong
      1 2011 2011    
      2 2012 2012    
      3 2013 2013    
    Code
      options(width = 13)
      new_tbl(list(foo = foo, bar = bar))
    Output
      # A data
      #   frame: 3
      #   x 2
        foo  bar   
        AsIs VeryL~
      1 2011 2011  
      2 2012 2012  
      3 2013 2013  

