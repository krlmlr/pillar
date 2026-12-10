# `format_title()` snapshot test

    Code
      format_title("abc", Inf)
    Output
      [1] "abc"
    Code
      format_title("abcdef", 4, footnote = FALSE)
    Output
      [1] "abc~"
    Code
      format_title("`a b c d`", 5, footnote = FALSE)
    Output
      [1] "a b ~"
    Code
      format_title(c("a", "abc"), Inf)
    Output
      [1] "a  " "abc"

# `format_title()` snapshot test for the footnote mark

    Code
      format_title("abcdef", 4)
    Output
      [1] "ab~˟"

# `tick_names_if_needed()` snapshot test

    Code
      tick_names_if_needed(c(a = 1, `a b` = 2, `1` = 3))
    Output
          a `a b`   `1` 
          1     2     3 
    Code
      tick_names_if_needed(1:2)
    Output
      [1] 1 2

# `tick_if_needed()` snapshot test

    Code
      tick_if_needed(c("a", "a b", "1", "if", NA))
    Output
      [1] "a"     "`a b`" "`1`"   "`if`"  "NA"   
    Code
      tick_if_needed(NULL)
    Output
      NULL

# `is_syntactic()` snapshot test

    Code
      is_syntactic(c("a", "a b", "1", "if", ".a", NA))
    Output
      [1]  TRUE FALSE FALSE FALSE  TRUE FALSE
    Code
      is_syntactic(NULL)
    Output
      logical(0)

# `is_ambiguous_string()` snapshot test

    Code
      is_ambiguous_string(c("a", "", " a", "a ", "a\\b", "a\"b", NA))
    Output
      [1] FALSE  TRUE  TRUE  TRUE  TRUE  TRUE FALSE

# `tick()` snapshot test

    Code
      tick(c("a", "a b", "a`b", NA))
    Output
      [1] "`a`"     "`a b`"   "`a\\`b`" "NA"     

# title ticks and width

    Code
      format_title("proper_title", 15, footnote = FALSE)
    Output
      [1] "proper_title"
    Code
      format_title("proper_title", 12, footnote = FALSE)
    Output
      [1] "proper_title"
    Code
      format_title("proper_title", 10, footnote = FALSE)
    Output
      [1] "proper_ti~"
    Code
      format_title("`a b`", 6, footnote = FALSE)
    Output
      [1] "`a b`"
    Code
      format_title("`a b`", 5, footnote = FALSE)
    Output
      [1] "`a b`"
    Code
      format_title("`a b`", 4, footnote = FALSE)
    Output
      [1] "a b~"
    Code
      format_title("`a b`", 3, footnote = FALSE)
    Output
      [1] "a ~"
    Code
      format_title("`a b`", 3, footnote = FALSE)
    Output
      [1] "a ~"

