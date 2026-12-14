# `strrep_compat()` snapshot test

    Code
      strrep_compat("ab", 0:3)
    Output
      [1] ""       "ab"     "abab"   "ababab"
    Code
      strrep_compat("-", c(2, NA))
    Output
      [1] "--" NA  

