## plot1.R
## Course Project 1: histogram of global active power
## Reads the UCI "Individual household electric power consumption" data for
## 2007-02-01 and 2007-02-02 and writes plot1.png (480 x 480 pixels).

## Download and unzip the data if it is not already in the working directory
zip_file  <- "household_power_consumption.zip"
data_file <- "household_power_consumption.txt"
data_url  <- paste0("https://d396qusza40orc.cloudfront.net/",
                    "exdata%2Fdata%2Fhousehold_power_consumption.zip")
if (!file.exists(data_file)) {
    if (!file.exists(zip_file)) {
        download.file(data_url, zip_file, mode = "wb")
    }
    unzip(zip_file)
}

## Keep only the header and the two dates needed (dates are d/m/yyyy)
lines <- readLines(data_file)
keep  <- c(1, grep("^[12]/2/2007;", lines))
power <- read.table(text = lines[keep], header = TRUE, sep = ";",
                    na.strings = "?", stringsAsFactors = FALSE)
rm(lines)

## Draw the plot
png("plot1.png", width = 480, height = 480)
hist(power$Global_active_power, col = "red", main = "Global Active Power",
     xlab = "Global Active Power (kilowatts)")
dev.off()
