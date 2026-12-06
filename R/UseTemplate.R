# These functions were originally part of the BrailleR package. All active development moved to NVDA in Dec 2026
# not complete
# not documented

UseTemplateList <- function(newfile, fileList, find = NULL, replace = NULL) {
  if (interactive()) {
    for (Template in fileList) {
      cat(
        UseTemplate(Template, find = find, replace = replace),
        file = newfile,
        append = TRUE
      )
    }
  } else {
    .InteractiveOnly()
  }
  return(invisible(TRUE))
}


UseTemplate <- function(file, find = NULL, replace = NULL) {
  if (interactive()) {
    TXT <- readLines(system.file(
      paste0("Templates/", file),
      package = "BrailleR"
    ))
    if (!is.null(replace)) {
      for (i in seq_along(replace)) {
        TXT <- gsub(find[i], replace[i], TXT)
      }
    }
    return(paste0(TXT, collapse = "\n"))
  } else {
    .InteractiveOnly()
  }
}


.UseTemplate <- function(templateFile, NewFile = NULL, Changes = list()) {
  if (interactive()) {
    TXT <- readLines(system.file(
      paste0("Templates/", templateFile),
      package = "BrailleR"
    ))
    OutText <- whisker::whisker.render(template = TXT, data = Changes)
    if (!is.null(NewFile)) {
      cat(OutText, file = NewFile)
      .NewFile(NewFile)
    }
    return(OutText)
  } else {
    .InteractiveOnly()
  }
}

.ChooseTemplate <- function() {
  if (interactive()) {
    Templates <- names(whisker_list)
# bits chopped out here
  } else {
    .InteractiveOnly()
    file <- NULL
  }
  return(file)
}

.BuildRmdFile <- function(
  TemplateList = c(
    "simpleYAMLHeader.Rmd",
    "StandardSetupChunk.Rmd",
    "GetLibs.Rmd",
    "GetData.Rmd"
  ),
  Changes = list(),
  Outfile = "test.Rmd"
) {
  if (interactive()) {
    for (Template in TemplateList) {
      cat(
        .UseTemplate(Template, Changes = Changes),
        "\n\n\n",
        file = Outfile,
        append = TRUE
      )
    }
    .NewFile(Outfile)
    message(
      "N.B. it will not be processed untill all {{.}} elements have been replaced with meaningful text."
    )
  } else {
    .InteractiveOnly()
  }
  return(invisible(TRUE))
}
