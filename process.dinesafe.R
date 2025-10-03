# process.dinesafe.R

args <- commandArgs(trailingOnly = TRUE)
filename <- args[1]
data <- read.csv(filename, stringsAsFactors = FALSE)
cat("\nProcessing data from file:", basename(filename), "\n") # basename gives you just the file name and gets rid everything before the last / in a path (https://docs.tibco.com/pub/enterprise-runtime-for-R/6.1.0/doc/html/Language_Reference/base/basename.html)

statuses <- unique(data$Establishment.Status) # identifies unique elements in Establishment Status column
cat("Total number of establishments per status type:\n")
for (status in statuses) {
  num <- sum(data$Establishment.Status == status)
  cat("   ", status, "--", num, "\n")
}

north <- data[data$Latitude > 43.75, ]
if (nrow(north) == 0) { # no establishments north of latitude 43.75
  cat("No establishments north of latitude 43.75 received a fine\n")
} else {
    averageFine <- mean(north$Amount.Fined, na.rm = TRUE) # na.rm tells R to ignore the NAs and compute the mean only with the available numbers (https://www.datacamp.com/tutorial/na-rm-in-r)
    if (is.nan(averageFine)) { # rows exist, but all fines are NA or 0
      cat("No establishments north of latitude 43.75 received a fine\n")
    } else {
      cat("Average fine for establishments north of latitude 43.75:", averageFine, "\n")
    }
}

bakery <- data$Establishment.Type == "Bakery"
january <- substr(data$Inspection.Date, 6, 7) == "01" # checks which rows in the dataset have an inspection date in January by taking characters 6–7 of the date string and seeing if they equal 01
BakeryJanFines <- sum(data[bakery & january, "Amount.Fined"], na.rm = TRUE) # number of rows that meet both "bakery" and "january" conditions
cat("The total amount of January fines from bakeries is", BakeryJanFines, "\n")

fines <- data[!is.na(data$Amount.Fined) & data$Amount.Fined > 0, ] # filter for rows where amount fined is greater than 0 (excludes NAs and 0)
if (nrow(fines) == 0) { # only NAs or 0 exists in Amount Fined column
  cat("No establishments received a fine this year\n")
} else {
  fineNum <- table(fines$Establishment.Type) # table looks at each unique value in fines$Establishment.Type, and counts how many times it appears
  sortedFineNum <- sort(fineNum, decreasing = TRUE)
  establishmentType <- names(sortedFineNum)[2]
  cat("The establishment type with the second-most non-zero fines is:", establishmentType, "\n")
}