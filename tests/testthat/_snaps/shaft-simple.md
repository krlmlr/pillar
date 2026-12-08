# `new_pillar_shaft_simple()` snapshot test

    Code
      new_pillar_shaft_simple(c("abc", "de", NA))
    Output
      <pillar_ornament>
      abc
      de 
      NA 
    Code
      new_pillar_shaft_simple(c("abc", "de", NA), align = "right", na = "<missing>",
      na_indent = 2)
    Output
      <pillar_ornament>
              abc
               de
        <missing>
    Code
      shaft <- new_pillar_shaft_simple(c("abcdef", "gh"), short_formatted = c("a.f",
        "gh"))
      get_width(shaft)
    Output
      [1] 6
    Code
      get_min_width(shaft)
    Output
      [1] 3
    Code
      get_min_width(new_pillar_shaft_simple(c("abcdef", "gh"), min_width = 4))
    Output
      [1] 4
    Code
      attr(new_pillar_shaft_simple("a", shorten = "mid"), "shorten")
    Output
      [1] "mid"

---

    Code
      new_pillar_shaft_simple("a", shorten = "middle")
    Condition
      Error in `new_pillar_shaft_simple()`:
      ! `shorten` must be one of "back", "front", "mid", or "abbreviate", not "middle".

# `format.pillar_shaft_simple()` snapshot test

    Code
      format(new_pillar_shaft_simple(c("abcdef", "gh", NA)), width = 6)
    Output
      <pillar_ornament>
      abcdef
      gh    
      NA    
    Code
      format(new_pillar_shaft_simple(c("abcdef", "gh", NA)), width = 4)
    Output
      <pillar_ornament>
      abc~
      gh  
      NA  
    Code
      format(new_pillar_shaft_simple(c("abcdef", "gh", NA), shorten = "front"),
      width = 4)
    Output
      <pillar_ornament>
      ~def
      gh  
      NA  
    Code
      format(new_pillar_shaft_simple(c("abcdef", "gh"), short_formatted = c("a.f",
        "gh")), width = 4)
    Output
      <pillar_ornament>
      a.f 
      gh  
    Code
      format(new_pillar_shaft_simple(c("abcdef", NA), align = "right", na_indent = 1),
      width = 8)
    Output
      <pillar_ornament>
        abcdef
            NA

