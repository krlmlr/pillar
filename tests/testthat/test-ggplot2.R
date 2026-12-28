# scale_x_num -------------------------------------------------------------------------

test_that("`scale_x_num()` snapshot test", {
  skip_if_not_installed("ggplot2")
  skip_if_not_installed("scales")

  expect_snapshot({
    scale <- scale_x_num()
    class(scale)[1:2]
    !identical(scale$train, ggplot2::ScaleContinuousPosition$train)
    scale$position
    scale_x_num(position = "top")$position
  })
  expect_error(scale_x_num(rescaler = identity))
  expect_error(scale_x_num(super = ggplot2::ScaleContinuous))
})


# scale_y_num -------------------------------------------------------------------------

test_that("`scale_y_num()` snapshot test", {
  skip_if_not_installed("ggplot2")
  skip_if_not_installed("scales")

  expect_snapshot({
    scale <- scale_y_num()
    class(scale)[1:2]
    !identical(scale$train, ggplot2::ScaleContinuousPosition$train)
    scale$position
  })
  expect_error(scale_y_num(rescaler = identity))
  expect_error(scale_y_num(super = ggplot2::ScaleContinuous))
})


# MakeScaleContinuousPositionNum ------------------------------------------------------

test_that("`MakeScaleContinuousPositionNum()` snapshot test", {
  skip_if_not_installed("ggplot2")
  skip_if_not_installed("scales")

  expect_snapshot({
    scale <- scale_x_num()
    scale$train(num(c(0.5, 2), label = "lbl"))
    scale$ptype
    scale$get_limits()
    scale$make_title("x")
    scale <- scale_y_num()
    scale$train(num(c(1, 2000), notation = "si", fixed_exponent = 3))
    scale$make_title("y")
  })
})


# scale_type.pillar_num ---------------------------------------------------------------

test_that("`scale_type.pillar_num()` snapshot test", {
  skip_if_not_installed("ggplot2")

  expect_snapshot({
    ggplot2::scale_type(num(1))
  })
})


# rescale.pillar_num ------------------------------------------------------------------

test_that("`rescale.pillar_num()` snapshot test", {
  skip_if_not_installed("scales")

  expect_snapshot({
    scales::rescale(num(c(1, 2, 5), digits = 2))
    scales::rescale(
      num(c(1, 2, 5), digits = 2),
      to = c(0, 100),
      from = c(0, 10)
    )
  })
})


# Legacy tests ------------------------------------------------------------------------

test_that("ggplot2 snapshot tests", {
  skip_if_not_installed("ggplot2", "3.5.2.9000")
  skip_if_not_installed("vdiffr")
  skip_if_not_installed("tibble")

  data <- tibble::tibble(
    x = num((1:10) / 100, fixed_exponent = -3, notation = "eng"),
    y = num((1:10) / 100, scale = 100, label = "%"),
    z = num(10^(-5:4), notation = "si")
  )

  basic <-
    ggplot2::ggplot(data, ggplot2::aes(x, y)) +
    ggplot2::geom_point() +
    ggplot2::theme_minimal(36)

  vdiffr::expect_doppelganger("basic", basic)

  log_scale <-
    ggplot2::ggplot(data, ggplot2::aes(x, z)) +
    ggplot2::geom_point() +
    scale_y_num(transform = "log10") +
    ggplot2::theme_minimal(36)

  vdiffr::expect_doppelganger("log_scale", log_scale)
})
