## plot4.R
## Course Project 1: four panels of household power use
## Reads the UCI "Individual household electric power consumption" data for
## 2007-02-01 and 2007-02-02 and writes plot4.png (480 x 480 pixels).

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

## Combine Date and Time into one date-time variable
power$DateTime <- as.POSIXct(strptime(paste(power$Date, power$Time),
                                      "%d/%m/%Y %H:%M:%S", tz = "UTC"))

## English day names on the x axis, whatever the computer's language
invisible(Sys.setlocale("LC_TIME", "C"))
days <- as.POSIXct(c("2007-02-01", "2007-02-02", "2007-02-03"), tz = "UTC")

## Draw the plot
png("plot4.png", width = 480, height = 480)
par(mfrow = c(2, 2))

## Top left
plot(power$DateTime, power$Global_active_power, type = "l", xaxt = "n",
     xlab = "", ylab = "Global Active Power")
axis.POSIXct(1, at = days, format = "%a")

## Top right
plot(power$DateTime, power$Voltage, type = "l", xaxt = "n",
     xlab = "datetime", ylab = "Voltage")
axis.POSIXct(1, at = days, format = "%a")

## Bottom left
plot(power$DateTime, power$Sub_metering_1, type = "l", xaxt = "n",
     xlab = "", ylab = "Energy sub metering")
lines(power$DateTime, power$Sub_metering_2, col = "red")
lines(power$DateTime, power$Sub_metering_3, col = "blue")
axis.POSIXct(1, at = days, format = "%a")
legend("topright", lty = 1, col = c("black", "red", "blue"), bty = "n",
       legend = c("Sub_metering_1", "Sub_metering_2", "Sub_metering_3"))

## Bottom right
plot(power$DateTime, power$Global_reactive_power, type = "l", xaxt = "n",
     xlab = "datetime", ylab = "Global_reactive_power")
axis.POSIXct(1, at = days, format = "%a")
dev.off()
