# process.dinesafe.R

args <- commandArgs(trailingOnly = TRUE)
filename <- args[1]
data <- read.csv(filename, stringsAsFactors = FALSE)
cat("Processing data from file:", basename(filename), "\n") # basename gives you just the file name and gets rid everything before the last / in a path (https://docs.tibco.com/pub/enterprise-runtime-for-R/6.1.0/doc/html/Language_Reference/base/basename.html)
