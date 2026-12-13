files <- list.files("Domestic data ", pattern = "^player_shooting_.*\\.csv$",
                    recursive = TRUE, full.names = TRUE)
length(files)

shooting <- do.call(rbind, lapply(sort(files), function(path) {
  read.csv(path, stringsAsFactors = FALSE, check.names = FALSE,
           na.strings = c("", "NA"))
}))
rownames(shooting) <- NULL

nrow(shooting)
sort(unique(shooting$Season))
sort(unique(shooting$League))
