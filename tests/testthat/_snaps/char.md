# `char()` snapshot test

    Code
      char(c("abc", "defghi"))
    Output
      <pillar_char[2]>
      [1] abc    defghi
    Code
      char(c("abc", "defghi"), min_chars = 5, shorten = "mid")
    Output
      <pillar_char(5)|[2]>
      [1] abc    defghi
    Code
      class(char("a"))
    Output
      [1] "pillar_char" "pillar_vctr" "vctrs_vctr"  "character"  

---

    Code
      char(1)
    Condition
      Error in `char()`:
      ! is.character(x) is not TRUE
    Code
      char("a", shorten = "middle")
    Condition
      Error in `set_char_opts()`:
      ! `shorten` must be one of "back", "front", "mid", or "abbreviate", not "middle".

# `vec_ptype_full.pillar_char()` snapshot test

    Code
      vctrs::vec_ptype_full(char("a"))
    Output
      [1] "pillar_char"
    Code
      vctrs::vec_ptype_full(char("a", min_chars = 5, shorten = "front"))
    Output
      [1] "pillar_char(5)<"

# `vec_ptype_abbr.pillar_char()` snapshot test

    Code
      vctrs::vec_ptype_abbr(char("a"))
    Output
      [1] "char"
    Code
      vctrs::vec_ptype_abbr(char("a", min_chars = 5))
    Output
      [1] "char"

# `format.pillar_char()` snapshot test

    Code
      format(char(c("abc", "defghi", NA)))
    Output
      [1] "abc   " "defghi" "<NA>  "
    Code
      format(char(c("abc", "defghi", NA)), trim = TRUE)
    Output
      [1] "abc"    "defghi" "<NA>"  

# `set_char_opts()` snapshot test

    Code
      attributes(set_char_opts("a", min_chars = 5, shorten = "front"))
    Output
      $pillar
      pillar_char(5)<
      
    Code
      attributes(set_char_opts("a"))
    Output
      $pillar
      pillar_char
      

---

    Code
      set_char_opts("a", shorten = "middle")
    Condition
      Error in `set_char_opts()`:
      ! `shorten` must be one of "back", "front", "mid", or "abbreviate", not "middle".

# `format.pillar_char_attr()` snapshot test

    Code
      format(attr(char("a"), "pillar"))
    Output
      [1] "pillar_char"
    Code
      format(attr(char("a", min_chars = 5), "pillar"))
    Output
      [1] "pillar_char(5)"
    Code
      format(attr(char("a", shorten = "back"), "pillar"))
    Output
      [1] "pillar_char>"
    Code
      format(attr(char("a", shorten = "front"), "pillar"))
    Output
      [1] "pillar_char<"
    Code
      format(attr(char("a", min_chars = 5, shorten = "mid"), "pillar"))
    Output
      [1] "pillar_char(5)|"

# `vec_ptype2.pillar_char.pillar_char()` snapshot test

    Code
      vctrs::vec_ptype2(char("a", min_chars = 5), char("b"))
    Output
      <pillar_char(5)[0]>
    Code
      vctrs::vec_c(char("a", min_chars = 5), char("b"))
    Output
      <pillar_char(5)[2]>
      [1] a b

# `vec_ptype2.pillar_char.character()` snapshot test

    Code
      vctrs::vec_ptype2(char("a", min_chars = 5), "b")
    Output
      <pillar_char(5)[0]>
    Code
      vctrs::vec_c(char("a", min_chars = 5), "b")
    Output
      <pillar_char(5)[2]>
      [1] a b

# `vec_ptype2.character.pillar_char()` snapshot test

    Code
      vctrs::vec_ptype2("a", char("b", min_chars = 5))
    Output
      <pillar_char(5)[0]>
    Code
      vctrs::vec_c("a", char("b", min_chars = 5))
    Output
      <pillar_char(5)[2]>
      [1] a b

# `vec_cast.pillar_char.pillar_char()` snapshot test

    Code
      vctrs::vec_cast(char("a", min_chars = 7), char("b", min_chars = 5))
    Output
      <pillar_char(7)[1]>
      [1] a
    Code
      vctrs::vec_cast(char("a", shorten = "front"), char("b"))
    Output
      <pillar_char[1]>
      [1] a

---

    Code
      vctrs::vec_cast(char("a", shorten = "front"), char("b", shorten = "back"))
    Condition
      Error in `vec_cast.pillar_char.pillar_char()`:
      ! Only `pillar_char` objects with the same shortening setting can be combined.

# `vec_cast.character.pillar_char()` snapshot test

    Code
      vctrs::vec_cast(char(c("a", "b"), min_chars = 5), character())
    Output
      [1] "a" "b"

# `vec_cast.pillar_char.character()` snapshot test

    Code
      vctrs::vec_cast(c("a", "b"), char(character(), min_chars = 5))
    Output
      <pillar_char(5)[2]>
      [1] a b

