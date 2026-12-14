# `tbl_sum()` snapshot test

    Code
      tbl_sum(new_tbl(trees))
    Output
      A data frame 
          "31 x 3" 
    Code
      tbl_sum(trees)
    Output
        Description 
      "df [31 x 3]" 
    Code
      tbl_sum(1:3)
    Output
      Description 
        "int [3]" 

# `tbl_sum.default()` snapshot test

    Code
      tbl_sum(trees)
    Output
        Description 
      "df [31 x 3]" 
    Code
      tbl_sum(matrix(1:6, nrow = 2))
    Output
        Description 
      "int [2 x 3]" 
    Code
      tbl_sum(mean)
    Output
      Description 
             "fn" 

# `tbl_sum.tbl()` snapshot test

    Code
      tbl_sum(new_tbl(list(a = 1:3)))
    Output
      A data frame 
           "3 x 1" 
    Code
      tbl_sum(new_tbl())
    Output
      A data frame 
           "0 x 0" 

