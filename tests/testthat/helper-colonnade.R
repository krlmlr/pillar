# A colonnade object as `colonnade()` created it before it became defunct,
# for testing the helpers that still operate on it.
new_test_colonnade <- function(x, has_row_id = TRUE, width = NULL) {
  ret <- new_data_frame(
    flatten_colonnade(x),
    has_row_id = has_row_id,
    class = "pillar_colonnade"
  )
  set_width(ret, width)
}

# Callbacks for `emit_pillars()` and friends that record the events they receive.
# `events()` returns the events recorded so far.
new_test_emit_pillars_callbacks <- function(controller = new_tbl()) {
  events <- character()
  log <- function(...) {
    events <<- c(events, paste0(...))
  }

  cb <- new_emit_pillars_callbacks(
    controller,
    on_start_tier = function() log("start_tier"),
    on_end_tier = function() log("end_tier"),
    on_pillar = function(formatted) {
      log("pillar: ", paste(trimws(formatted$aligned), collapse = " | "))
    },
    on_top_level_pillar = function() log("top_level_pillar"),
    on_extra_cols = function(x, title, cols) {
      log("extra_cols: ", paste(c(title, cols), collapse = "$"))
    },
    on_abbrev_col = function(title) log("abbrev_col: ", title),
    on_get_n_abbrev_cols = function() 0L
  )

  list(cb = cb, events = function() events)
}
