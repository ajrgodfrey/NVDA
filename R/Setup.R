#' @title Set up NVDA session options
#' @description
#' Ask about the user's visual status and whether NVDA can write files in the
#' current working directory. Answers are stored as R options for the current
#' R session, where other NVDA functions can read them.
#'
#' @param force If `TRUE`, ask both questions again even when the corresponding
#'   options are already set. If `FALSE`, only ask questions whose options are
#'   not yet set.
#'
#' @return Invisibly returns a named list containing the session settings:
#'   `blind` and `can_write`.
#' @export
SetupNVDA <- function(force = FALSE) {
  if (!is.logical(force) || length(force) != 1L || is.na(force)) {
    stop("`force` must be TRUE or FALSE.", call. = FALSE)
  }
  if (!interactive()) {
    stop("`SetupNVDA()` must be run in an interactive R session.", call. = FALSE)
  }

  ask_choice <- function(question, choices) {
    repeat {
      answer <- utils::menu(choices, title = question, graphics = FALSE)
      if (answer >= 1L && answer <= length(choices)) {
        return(answer)
      }
      message("Please choose one of the numbered options.")
    }
  }

  blind <- getOption("NVDA.blind")
  if (force || is.null(blind)) {
    blind <- ask_choice(
      "Are you blind or sighted?",
      c("Blind", "Sighted")
    ) == 1L
  }

  can_write <- getOption("NVDA.can_write")
  if (force || is.null(can_write)) {
    can_write <- ask_choice(
      "Can NVDA write files to your current working directory?",
      c("Yes", "No")
    ) == 1L
  }

  options(NVDA.blind = blind, NVDA.can_write = can_write)
  settings <- list(blind = blind, can_write = can_write)
  invisible(settings)
}
