# `scale_x_num()` snapshot test

    Code
      scale <- scale_x_num()
      class(scale)[1:2]
    Output
      [1] "ScaleContinuousPositionNum" "ScaleContinuousPosition"   
    Code
      scale$aesthetics
    Output
       [1] "x"          "xmin"       "xmax"       "xend"       "xintercept"
       [6] "xmin_final" "xmax_final" "xlower"     "xmiddle"    "xupper"    
    Code
      scale$position
    Output
      [1] "bottom"
    Code
      scale_x_num(position = "top")$position
    Output
      [1] "top"

---

    Code
      scale_x_num(rescaler = identity)
    Condition
      Error in `scale_x_num()`:
      ! is.null(rescaler) is not TRUE
    Code
      scale_x_num(super = ggplot2::ScaleContinuous)
    Condition
      Error in `scale_x_num()`:
      ! is.null(super) is not TRUE

# `scale_y_num()` snapshot test

    Code
      scale <- scale_y_num()
      class(scale)[1:2]
    Output
      [1] "ScaleContinuousPositionNum" "ScaleContinuousPosition"   
    Code
      scale$aesthetics
    Output
       [1] "y"          "ymin"       "ymax"       "yend"       "yintercept"
       [6] "ymin_final" "ymax_final" "lower"      "middle"     "upper"     
    Code
      scale$position
    Output
      [1] "left"

---

    Code
      scale_y_num(rescaler = identity)
    Condition
      Error in `scale_y_num()`:
      ! is.null(rescaler) is not TRUE
    Code
      scale_y_num(super = ggplot2::ScaleContinuous)
    Condition
      Error in `scale_y_num()`:
      ! is.null(super) is not TRUE

# `MakeScaleContinuousPositionNum()` snapshot test

    Code
      scale <- scale_x_num()
      scale$train(num(c(0.5, 2), label = "lbl"))
      scale$ptype
    Output
      <pillar_num{lbl}[0]>
    Code
      scale$get_limits()
    Output
      [1] 0.5 2.0
    Code
      scale$make_title("x")
    Output
      [1] "x [lbl]"
    Code
      scale <- scale_y_num()
      scale$train(num(c(1, 2000), notation = "si", fixed_exponent = 3))
      scale$make_title("y")
    Output
      [1] "y [k]"

# `scale_type.pillar_num()` snapshot test

    Code
      ggplot2::scale_type(num(1))
    Output
      [1] "num"        "continuous"

# `rescale.pillar_num()` snapshot test

    Code
      scales::rescale(num(c(1, 2, 5), digits = 2))
    Output
      <pillar_num:.2![3]>
      [1] 0.00 0.25 1.00
    Code
      scales::rescale(num(c(1, 2, 5), digits = 2), to = c(0, 100), from = c(0, 10))
    Output
      <pillar_num:.2![3]>
      [1] 10.00 20.00 50.00

