# `df_head()` snapshot test

    Code
      df_head(data.frame(a = 1:5, b = letters[1:5]), 2)
    Output
        a b
      1 1 a
      2 2 b
    Code
      df_head(new_tbl(list(a = 1:3)), 10)
    Output
        a
      1 1
      2 2
      3 3
    Code
      df_head(matrix(1:6, ncol = 2), 2)
    Output
        V1 V2
      1  1  4
      2  2  5

# `vec_head()` snapshot test

    Code
      vec_head(1:5, 2)
    Output
      [1] 1 2
    Code
      vec_head(1:5, 10)
    Output
      [1] 1 2 3 4 5
    Code
      vec_head(data.frame(a = 1:3), 1)
    Output
        a
      1 1

# `cat_line()` snapshot test

    Code
      cat_line("a", "b")
    Output
      ab
    Code
      cat_line()
    Output
      

# `str_trunc()` snapshot test

    Code
      str_trunc(c("abcdef", "abc", NA), 4)
    Output
      [1] "abc~" "abc"  NA    
    Code
      str_trunc("abcdef", Inf)
    Output
      [1] "abcdef"
    Code
      str_trunc("abcdef", 4, "front")
    Output
      [1] "~def"
    Code
      str_trunc("abcdef", 4, "mid")
    Output
      [1] "a~ef"
    Code
      str_trunc("abcdef ghi", 4, "abbreviate")
    Output
      [1] "abcg"

# `str_add_ellipsis()` snapshot test

    Code
      str_add_ellipsis("abcdef", 6L, 4, NULL)
    Output
      [1] "abc~"
    Code
      str_add_ellipsis("abcdef", 6L, 4, "front")
    Output
      [1] "~def"
    Code
      str_add_ellipsis("abcdef", 6L, 4, "mid")
    Output
      [1] "a~ef"
    Code
      str_add_ellipsis("abcdef", 6L, 5, "mid")
    Output
      [1] "ab~ef"
    Code
      str_add_ellipsis("abcdef", 6L, 4, "untick")
    Output
      [1] "abc~"
    Code
      str_add_ellipsis(character(), integer(), 4, NULL)
    Output
      character(0)

# `str_locate_escapes()` snapshot test

    Code
      str_locate_escapes(c("a\\nb", "abc", "\\u00e4\\t"))
    Output
      $ascii
      [1] 1 3
      
      $idx
      [1] 1 3 3
      
      $start
      [1] 2 1 7
      
      $end
      [1] 3 6 8
      
    Code
      str_locate_escapes(c("abc", NA))
    Output
      NULL
    Code
      str_locate_escapes(character())
    Output
      NULL

# `escape_cut_back()` snapshot test

    Code
      escape_cut_back(c(1, 2, 3, 6), esc)
    Output
      [1] 1 1 3 4
    Code
      escape_cut_back(c(1, 2, 3, 6), NULL)
    Output
      [1] 1 2 3 6

# `escape_cut_front()` snapshot test

    Code
      escape_cut_front(c(2, 3, 4, 6), esc)
    Output
      [1]  2  4  4 11
    Code
      escape_cut_front(c(2, 3, 4, 6), NULL)
    Output
      [1] 2 3 4 6

# `str_add_ellipsis_untick()` snapshot test

    Code
      str_add_ellipsis_untick("abcdef", 6L, 4)
    Output
      [1] "abc~"
    Code
      str_add_ellipsis_untick("`a b c`", 7L, 4)
    Output
      [1] "a b~"
    Code
      str_add_ellipsis_untick("`a b`", 5L, 4)
    Output
      [1] "a b~"
    Code
      str_add_ellipsis_untick("abcdef", 6L, 5)
    Output
      [1] "abcd~"

# `str_add_ellipsis_untick()` snapshot test for the footnote mark

    Code
      str_add_ellipsis_untick("abcdef", 6L, 4, footnote = TRUE)
    Output
      [1] "ab~˟"

# `paste_with_space_if_needed()` snapshot test

    Code
      paste_with_space_if_needed("a", "b")
    Output
      [1] "a b"
    Code
      paste_with_space_if_needed("a", "")
    Output
      [1] "a"

# `check_sigfig()` snapshot test

    Code
      check_sigfig(3)
    Output
      [1] 3
    Code
      check_sigfig(15.9)
    Output
      [1] 15
    Code
      check_sigfig(1)
    Output
      [1] 1

---

    Code
      check_sigfig(0)
    Condition
      Error in `check_sigfig()`:
      ! Must show at least one significant figure
    Code
      check_sigfig(16)
    Condition
      Error in `check_sigfig()`:
      ! `sigfig` cannot be larger than 15.

# `slice()` snapshot test

    Code
      slice(data.frame(a = 1:3, b = letters[1:3]), 2:3)
    Output
        a b
      2 2 b
      3 3 c
    Code
      slice(data.frame(a = 1:3), 2)
    Output
        a
      2 2

# `bind_rows()` snapshot test

    Code
      bind_rows(list(data.frame(a = 1), data.frame(a = 2:3)))
    Output
        a
      1 1
      2 2
      3 3
    Code
      bind_rows(list())
    Output
      data frame with 0 columns and 0 rows

# `get_ellipsis()` snapshot test

    Code
      get_ellipsis()
    Output
      [1] "~"

# `remove_as_is_class()` snapshot test

    Code
      remove_as_is_class(I(1:3))
    Output
      [1] 1 2 3
    Code
      class(remove_as_is_class(I(factor("a"))))
    Output
      [1] "factor"

# `v()` snapshot test

    Code
      x <- 1:3
      v(x)
    Output
      [1] "x = <int: 1L, 2L, 3L>"
    Code
      v(x + 1)
    Output
      [1] "x + 1 = <dbl: 2, 3, 4>"

# `safe_is_na()` snapshot test

    Code
      safe_is_na(c(1, NA))
    Output
      [1] FALSE  TRUE
    Code
      safe_is_na(NULL)
    Output
      logical(0)

# `safe_any_na()` snapshot test

    Code
      safe_any_na(c(1, NA))
    Output
      [1] TRUE
    Code
      safe_any_na(1:3)
    Output
      [1] FALSE
    Code
      safe_any_na(NULL)
    Output
      [1] FALSE

# `vec_lead()` snapshot test

    Code
      vec_lead(1:3)
    Output
      [1]  2  3 NA
    Code
      vec_lead(1:3, default = 0L)
    Output
      [1] 2 3 0
    Code
      vec_lead(integer())
    Output
      integer(0)

# `vec_lag()` snapshot test

    Code
      vec_lag(1:3)
    Output
      [1] NA  1  2
    Code
      vec_lag(1:3, default = 0L)
    Output
      [1] 0 1 2
    Code
      vec_lag(1:3, default = NULL)
    Output
      [1] NA  1  2
    Code
      vec_lag(integer())
    Output
      integer(0)

# `superdigit()` snapshot test

    Code
      superdigit(1)
    Output
      [1] "1"
    Code
      superdigit(9)
    Output
      [1] "9"
    Code
      superdigit(10)
    Output
      [1] "*"
    Code
      superdigit(11)
    Output
      [1] "*"

# `superdigit_sep_default()` snapshot test

    Code
      superdigit_sep_default()
    Output
      [1] ": "

