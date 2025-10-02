# process.dinesafe.R

args <- commandArgs(trailingOnly = TRUE)
filename <- args[1]
data <- read.csv(filename, stringsAsFactors = FALSE)
cat("Processing data from file:", basename(filename), "\n") # basename gives you just the file name and gets rid everything before the last / in a path (https://docs.tibco.com/pub/enterprise-runtime-for-R/6.1.0/doc/html/Language_Reference/base/basename.html)

statuses <- unique(data$Establishment.Status) # identifies unique elements in Establishment Status column
cat("Total number of establishments per status type:\n")
for (status in statuses) {
  num <- sum(data$Establishment.Status == status)
  cat("   ", status, "--", num, "\n")
}

north <- data[data$Latitude > 43.75, ]
averageFine <- mean(north$Amount.Fined, na.rm = TRUE) # na.rm tells R to ignore the NAs and compute the mean only with the available numbers (https://www.datacamp.com/tutorial/na-rm-in-r)
cat("Average fine for establishments north of latitude 43.75:", averageFine, "\n")

bakery <- data$Establishment.Type == "Bakery"
january <- substr(data$Inspection.Date, 6, 7) == "01" # checks which rows in the dataset have an inspection date in January by taking characters 6–7 of the date string and seeing if they equal 01
BakeryJanFines <- sum(data[bakery & january, "Amount.Fined"], na.rm = TRUE)
cat("The total amount of January fines from bakeries is", BakeryJanFines, "\n")