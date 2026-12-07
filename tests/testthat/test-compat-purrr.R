# map ---------------------------------------------------------------------------------

test_that("`map()` snapshot test", {
  expect_snapshot({
    map(1:2, function(x) x + 1)
    map(c(a = 1, b = 2), `+`, 10)
  })
})


# map_mold ----------------------------------------------------------------------------

test_that("`map_mold()` snapshot test", {
  expect_snapshot({
    map_mold(c(a = 1, b = 2), function(x) x > 1, logical(1))
  })
  expect_snapshot(error = TRUE, {
    map_mold(1:2, function(x) x > 1, character(1))
  })
})


# map_lgl -----------------------------------------------------------------------------

test_that("`map_lgl()` snapshot test", {
  expect_snapshot({
    map_lgl(c(a = 1, b = 2), function(x) x > 1)
  })
})


# map_int -----------------------------------------------------------------------------

test_that("`map_int()` snapshot test", {
  expect_snapshot({
    map_int(list(1:3, 1L), length)
  })
})


# map_dbl -----------------------------------------------------------------------------

test_that("`map_dbl()` snapshot test", {
  expect_snapshot({
    map_dbl(1:2, function(x) x / 2)
  })
})


# map_chr -----------------------------------------------------------------------------

test_that("`map_chr()` snapshot test", {
  expect_snapshot({
    map_chr(c(a = 1, b = 2), function(x) paste0("<", x, ">"))
  })
})


# map_cpl -----------------------------------------------------------------------------

test_that("`map_cpl()` snapshot test", {
  expect_snapshot({
    map_cpl(1:2, function(x) complex(real = x, imaginary = 1))
  })
})


# walk --------------------------------------------------------------------------------

test_that("`walk()` snapshot test", {
  expect_snapshot({
    out <- walk(1:2, function(x) cat(x, "\n"))
    out
  })
})


# pluck -------------------------------------------------------------------------------

test_that("`pluck()` snapshot test", {
  expect_snapshot({
    pluck(list(list(a = 1, b = "x"), list(a = 2, b = "y")), "a")
  })
})


# pluck_lgl ---------------------------------------------------------------------------

test_that("`pluck_lgl()` snapshot test", {
  expect_snapshot({
    pluck_lgl(list(list(a = TRUE), list(a = FALSE)), "a")
  })
})


# pluck_int ---------------------------------------------------------------------------

test_that("`pluck_int()` snapshot test", {
  expect_snapshot({
    pluck_int(list(list(a = 1L), list(a = 2L)), "a")
  })
})


# pluck_dbl ---------------------------------------------------------------------------

test_that("`pluck_dbl()` snapshot test", {
  expect_snapshot({
    pluck_dbl(list(list(a = 1.5), list(a = 2)), "a")
  })
})


# pluck_chr ---------------------------------------------------------------------------

test_that("`pluck_chr()` snapshot test", {
  expect_snapshot({
    pluck_chr(list(list(a = 1, b = "x"), list(a = 2, b = "y")), "b")
  })
})


# pluck_cpl ---------------------------------------------------------------------------

test_that("`pluck_cpl()` snapshot test", {
  expect_snapshot({
    pluck_cpl(list(list(a = 1i), list(a = 2 + 0i)), 1)
  })
})


# map2 --------------------------------------------------------------------------------

test_that("`map2()` snapshot test", {
  expect_snapshot({
    map2(c(a = 1, b = 2), 3:4, `+`)
    map2(1, 3:4, `+`)
  })
})


# map2_lgl ----------------------------------------------------------------------------

test_that("`map2_lgl()` snapshot test", {
  expect_snapshot({
    map2_lgl(1:2, 2:1, `<`)
  })
})


# map2_int ----------------------------------------------------------------------------

test_that("`map2_int()` snapshot test", {
  expect_snapshot({
    map2_int(1:2, 3:4, `+`)
  })
})


# map2_dbl ----------------------------------------------------------------------------

test_that("`map2_dbl()` snapshot test", {
  expect_snapshot({
    map2_dbl(1:2, 3:4, `/`)
  })
})


# map2_chr ----------------------------------------------------------------------------

test_that("`map2_chr()` snapshot test", {
  expect_snapshot({
    map2_chr(c("a", "b"), 1:2, paste0)
  })
})


# map2_cpl ----------------------------------------------------------------------------

test_that("`map2_cpl()` snapshot test", {
  expect_snapshot({
    map2_cpl(1:2, 3:4, function(x, y) complex(real = x, imaginary = y))
  })
})


# args_recycle ------------------------------------------------------------------------

test_that("`args_recycle()` snapshot test", {
  expect_snapshot({
    args_recycle(list(1:3, "a"))
  })
  expect_snapshot(error = TRUE, {
    args_recycle(list(1:3, 1:2))
  })
})


# pmap --------------------------------------------------------------------------------

test_that("`pmap()` snapshot test", {
  expect_snapshot({
    pmap(list(1:2, 3:4, 5), function(x, y, z) x + y + z)
    pmap(list(a = 1:2, b = c("x", "y")), function(a, b, sep) paste(a, b, sep = sep), sep = "-")
  })
})


# probe -------------------------------------------------------------------------------

test_that("`probe()` snapshot test", {
  expect_snapshot({
    probe(1:3, function(x) x > 1)
    probe(1:3, c(TRUE, FALSE, TRUE))
  })
  expect_snapshot(error = TRUE, {
    probe(1:3, TRUE)
  })
})


# keep --------------------------------------------------------------------------------

test_that("`keep()` snapshot test", {
  expect_snapshot({
    keep(1:5, function(x) x > 3)
    keep(list(a = 1, b = "x"), is.character)
  })
})


# discard -----------------------------------------------------------------------------

test_that("`discard()` snapshot test", {
  expect_snapshot({
    discard(1:5, function(x) x > 3)
    discard(1:3, c(TRUE, NA, FALSE))
  })
})


# map_if ------------------------------------------------------------------------------

test_that("`map_if()` snapshot test", {
  expect_snapshot({
    map_if(list(1, "a", 3), is.numeric, function(x) x * 2)
  })
})


# compact -----------------------------------------------------------------------------

test_that("`compact()` snapshot test", {
  expect_snapshot({
    compact(list(a = 1, b = NULL, c = integer(), d = "x"))
  })
})


# transpose ---------------------------------------------------------------------------

test_that("`transpose()` snapshot test", {
  expect_snapshot({
    transpose(list(list(a = 1, b = "x"), list(a = 2, b = "y")))
    transpose(list(list(1, "x"), list(2, "y")))
  })
})


# every -------------------------------------------------------------------------------

test_that("`every()` snapshot test", {
  expect_snapshot({
    every(1:3, function(x) x > 0)
    every(1:3, function(x) x > 1)
    every(list(), function(x) FALSE)
  })
})


# some --------------------------------------------------------------------------------

test_that("`some()` snapshot test", {
  expect_snapshot({
    some(1:3, function(x) x > 2)
    some(1:3, function(x) x > 3)
    some(list(), function(x) TRUE)
  })
})


# negate ------------------------------------------------------------------------------

test_that("`negate()` snapshot test", {
  expect_snapshot({
    is_not_null <- negate(is.null)
    is_not_null(1)
    is_not_null(NULL)
  })
})


# reduce ------------------------------------------------------------------------------

test_that("`reduce()` snapshot test", {
  expect_snapshot({
    reduce(1:4, `+`)
    reduce(1:4, function(x, y) paste0(x, y), .init = "")
  })
})


# reduce_right ------------------------------------------------------------------------

test_that("`reduce_right()` snapshot test", {
  expect_snapshot({
    reduce_right(1:4, function(x, y) paste0(x, y))
    reduce_right(1:4, function(x, y) paste0(x, y), .init = "")
  })
})


# accumulate --------------------------------------------------------------------------

test_that("`accumulate()` snapshot test", {
  expect_snapshot({
    accumulate(1:4, `+`)
    accumulate(1:4, function(x, y) paste0(x, y), .init = "")
  })
})


# accumulate_right --------------------------------------------------------------------

test_that("`accumulate_right()` snapshot test", {
  expect_snapshot({
    accumulate_right(1:4, `+`)
    accumulate_right(1:4, function(x, y) paste0(x, y))
  })
})


# detect ------------------------------------------------------------------------------

test_that("`detect()` snapshot test", {
  expect_snapshot({
    detect(1:5, function(x) x > 2)
    detect(1:5, function(x) x > 2, .right = TRUE)
    detect(1:5, function(x) x > 5)
  })
})


# detect_index ------------------------------------------------------------------------

test_that("`detect_index()` snapshot test", {
  expect_snapshot({
    detect_index(c(10, 20, 30), function(x) x > 15)
    detect_index(c(10, 20, 30), function(x) x > 15, .right = TRUE)
    detect_index(c(10, 20, 30), function(x) x > 30)
  })
})


# index -------------------------------------------------------------------------------

test_that("`index()` snapshot test", {
  expect_snapshot({
    index(c("a", "b", "c"))
    index(c("a", "b", "c"), right = TRUE)
    index(NULL)
  })
})


# imap --------------------------------------------------------------------------------

test_that("`imap()` snapshot test", {
  expect_snapshot({
    imap(c(a = 1, b = 2), function(x, name) paste0(name, "=", x))
    imap(c(10, 20), function(x, i) x + i)
  })
})


# vec_index ---------------------------------------------------------------------------

test_that("`vec_index()` snapshot test", {
  expect_snapshot({
    vec_index(c(a = 1, b = 2))
    vec_index(c(10, 20))
  })
})
