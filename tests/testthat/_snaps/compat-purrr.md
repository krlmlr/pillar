# `map()` snapshot test

    Code
      map(1:2, function(x) x + 1)
    Output
      [[1]]
      [1] 2
      
      [[2]]
      [1] 3
      
    Code
      map(c(a = 1, b = 2), `+`, 10)
    Output
      $a
      [1] 11
      
      $b
      [1] 12
      

# `map_mold()` snapshot test

    Code
      map_mold(c(a = 1, b = 2), function(x) x > 1, logical(1))
    Output
          a     b 
      FALSE  TRUE 

---

    Code
      map_mold(1:2, function(x) x > 1, character(1))
    Condition
      Error in `vapply()`:
      ! values must be type 'character',
       but FUN(X[[1]]) result is type 'logical'

# `map_lgl()` snapshot test

    Code
      map_lgl(c(a = 1, b = 2), function(x) x > 1)
    Output
          a     b 
      FALSE  TRUE 

# `map_int()` snapshot test

    Code
      map_int(list(1:3, 1L), length)
    Output
      [1] 3 1

# `map_dbl()` snapshot test

    Code
      map_dbl(1:2, function(x) x / 2)
    Output
      [1] 0.5 1.0

# `map_chr()` snapshot test

    Code
      map_chr(c(a = 1, b = 2), function(x) paste0("<", x, ">"))
    Output
          a     b 
      "<1>" "<2>" 

# `map_cpl()` snapshot test

    Code
      map_cpl(1:2, function(x) complex(real = x, imaginary = 1))
    Output
      [1] 1+1i 2+1i

# `walk()` snapshot test

    Code
      out <- walk(1:2, function(x) cat(x, "\n"))
    Output
      1 
      2 
    Code
      out
    Output
      [1] 1 2

# `pluck()` snapshot test

    Code
      pluck(list(list(a = 1, b = "x"), list(a = 2, b = "y")), "a")
    Output
      [[1]]
      [1] 1
      
      [[2]]
      [1] 2
      

# `pluck_lgl()` snapshot test

    Code
      pluck_lgl(list(list(a = TRUE), list(a = FALSE)), "a")
    Output
      [1]  TRUE FALSE

# `pluck_int()` snapshot test

    Code
      pluck_int(list(list(a = 1L), list(a = 2L)), "a")
    Output
      [1] 1 2

# `pluck_dbl()` snapshot test

    Code
      pluck_dbl(list(list(a = 1.5), list(a = 2)), "a")
    Output
      [1] 1.5 2.0

# `pluck_chr()` snapshot test

    Code
      pluck_chr(list(list(a = 1, b = "x"), list(a = 2, b = "y")), "b")
    Output
      [1] "x" "y"

# `pluck_cpl()` snapshot test

    Code
      pluck_cpl(list(list(a = 0+1i), list(a = 2 + 0+0i)), 1)
    Output
      [1] 0+1i 2+0i

# `map2()` snapshot test

    Code
      map2(c(a = 1, b = 2), 3:4, `+`)
    Output
      $a
      [1] 4
      
      $b
      [1] 6
      
    Code
      map2(1, 3:4, `+`)
    Output
      [[1]]
      [1] 4
      
      [[2]]
      [1] 5
      

# `map2_lgl()` snapshot test

    Code
      map2_lgl(1:2, 2:1, `<`)
    Output
      [1]  TRUE FALSE

# `map2_int()` snapshot test

    Code
      map2_int(1:2, 3:4, `+`)
    Output
      [1] 4 6

# `map2_dbl()` snapshot test

    Code
      map2_dbl(1:2, 3:4, `/`)
    Output
      [1] 0.3333333 0.5000000

# `map2_chr()` snapshot test

    Code
      map2_chr(c("a", "b"), 1:2, paste0)
    Output
      [1] "a1" "b2"

# `map2_cpl()` snapshot test

    Code
      map2_cpl(1:2, 3:4, function(x, y) complex(real = x, imaginary = y))
    Output
      [1] 1+3i 2+4i

# `args_recycle()` snapshot test

    Code
      args_recycle(list(1:3, "a"))
    Output
      [[1]]
      [1] 1 2 3
      
      [[2]]
      [1] "a" "a" "a"
      

---

    Code
      args_recycle(list(1:3, 1:2))
    Condition
      Error in `args_recycle()`:
      ! all(lengths == 1L | lengths == n) is not TRUE

# `pmap()` snapshot test

    Code
      pmap(list(1:2, 3:4, 5), function(x, y, z) x + y + z)
    Output
      [[1]]
      [1] 9
      
      [[2]]
      [1] 11
      
    Code
      pmap(list(a = 1:2, b = c("x", "y")), function(a, b, sep) paste(a, b, sep = sep),
      sep = "-")
    Output
      [[1]]
      [1] "1-x"
      
      [[2]]
      [1] "2-y"
      

# `probe()` snapshot test

    Code
      probe(1:3, function(x) x > 1)
    Output
      [1] FALSE  TRUE  TRUE
    Code
      probe(1:3, c(TRUE, FALSE, TRUE))
    Output
      [1]  TRUE FALSE  TRUE

---

    Code
      probe(1:3, TRUE)
    Condition
      Error in `probe()`:
      ! length(.p) == length(.x) is not TRUE

# `keep()` snapshot test

    Code
      keep(1:5, function(x) x > 3)
    Output
      [1] 4 5
    Code
      keep(list(a = 1, b = "x"), is.character)
    Output
      $b
      [1] "x"
      

# `discard()` snapshot test

    Code
      discard(1:5, function(x) x > 3)
    Output
      [1] 1 2 3
    Code
      discard(1:3, c(TRUE, NA, FALSE))
    Output
      [1] 2 3

# `map_if()` snapshot test

    Code
      map_if(list(1, "a", 3), is.numeric, function(x) x * 2)
    Output
      [[1]]
      [1] 2
      
      [[2]]
      [1] "a"
      
      [[3]]
      [1] 6
      

# `compact()` snapshot test

    Code
      compact(list(a = 1, b = NULL, c = integer(), d = "x"))
    Output
      $a
      [1] 1
      
      $d
      [1] "x"
      

# `transpose()` snapshot test

    Code
      transpose(list(list(a = 1, b = "x"), list(a = 2, b = "y")))
    Output
      $a
      $a[[1]]
      [1] 1
      
      $a[[2]]
      [1] 2
      
      
      $b
      $b[[1]]
      [1] "x"
      
      $b[[2]]
      [1] "y"
      
      
    Code
      transpose(list(list(1, "x"), list(2, "y")))
    Output
      [[1]]
      [[1]][[1]]
      [1] 1
      
      [[1]][[2]]
      [1] 2
      
      
      [[2]]
      [[2]][[1]]
      [1] "x"
      
      [[2]][[2]]
      [1] "y"
      
      

# `every()` snapshot test

    Code
      every(1:3, function(x) x > 0)
    Output
      [1] TRUE
    Code
      every(1:3, function(x) x > 1)
    Output
      [1] FALSE
    Code
      every(list(), function(x) FALSE)
    Output
      [1] TRUE

# `some()` snapshot test

    Code
      some(1:3, function(x) x > 2)
    Output
      [1] TRUE
    Code
      some(1:3, function(x) x > 3)
    Output
      [1] FALSE
    Code
      some(list(), function(x) TRUE)
    Output
      [1] FALSE

# `negate()` snapshot test

    Code
      is_not_null <- negate(is.null)
      is_not_null(1)
    Output
      [1] TRUE
    Code
      is_not_null(NULL)
    Output
      [1] FALSE

# `reduce()` snapshot test

    Code
      reduce(1:4, `+`)
    Output
      [1] 10
    Code
      reduce(1:4, function(x, y) paste0(x, y), .init = "")
    Output
      [1] "1234"

# `reduce_right()` snapshot test

    Code
      reduce_right(1:4, function(x, y) paste0(x, y))
    Output
      [1] "4321"
    Code
      reduce_right(1:4, function(x, y) paste0(x, y), .init = "")
    Output
      [1] "4321"

# `accumulate()` snapshot test

    Code
      accumulate(1:4, `+`)
    Output
      [1]  1  3  6 10
    Code
      accumulate(1:4, function(x, y) paste0(x, y), .init = "")
    Output
      [1] ""     "1"    "12"   "123"  "1234"

# `accumulate_right()` snapshot test

    Code
      accumulate_right(1:4, `+`)
    Output
      [1] 10  9  7  4
    Code
      accumulate_right(1:4, function(x, y) paste0(x, y))
    Output
      [1] "4321" "432"  "43"   "4"   

# `detect()` snapshot test

    Code
      detect(1:5, function(x) x > 2)
    Output
      [1] 3
    Code
      detect(1:5, function(x) x > 2, .right = TRUE)
    Output
      [1] 5
    Code
      detect(1:5, function(x) x > 5)
    Output
      NULL

# `detect_index()` snapshot test

    Code
      detect_index(c(10, 20, 30), function(x) x > 15)
    Output
      [1] 2
    Code
      detect_index(c(10, 20, 30), function(x) x > 15, .right = TRUE)
    Output
      [1] 3
    Code
      detect_index(c(10, 20, 30), function(x) x > 30)
    Output
      [1] 0

# `index()` snapshot test

    Code
      index(c("a", "b", "c"))
    Output
      [1] 1 2 3
    Code
      index(c("a", "b", "c"), right = TRUE)
    Output
      [1] 3 2 1
    Code
      index(NULL)
    Output
      integer(0)

# `imap()` snapshot test

    Code
      imap(c(a = 1, b = 2), function(x, name) paste0(name, "=", x))
    Output
      $a
      [1] "a=1"
      
      $b
      [1] "b=2"
      
    Code
      imap(c(10, 20), function(x, i) x + i)
    Output
      [[1]]
      [1] 11
      
      [[2]]
      [1] 22
      

# `vec_index()` snapshot test

    Code
      vec_index(c(a = 1, b = 2))
    Output
      [1] "a" "b"
    Code
      vec_index(c(10, 20))
    Output
      [1] 1 2

