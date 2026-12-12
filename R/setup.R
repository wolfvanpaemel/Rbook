required_packages <- c(
  "knitr",
  "lsr",
  "psych",
  "car",
  "foreign",
  "HistData",
  "png",
  "jpeg",
  "DescTools",
  "BSDA",
  "matrixStats"
)

missing_packages <- required_packages[
  !vapply(required_packages, requireNamespace, logical(1), quietly = TRUE)
]

if (length(missing_packages) > 0) {
  stop(
    "Ontbrekende R-packages: ",
    paste(missing_packages, collapse = ", "),
    ". Installeer deze eerst met install.packages()."
  )
}

invisible(
  lapply(
    required_packages,
    library,
    character.only = TRUE
  )
)

# Shared data objects used throughout the book

sales <- 350
royalty <- 7

group <- as.factor(c(1,1,1,2,2,2,3,3,3))
age <- c(17, 19, 21, 37, 18, 19, 47, 18, 19)
score <- c(12, 10, 11, 15, 16, 14, 25, 21, 29)
gender<-as.factor(c(1, 1 ,3, 1 ,1, 2 ,2, 2 , 2))
group.f<-as.factor(group)
levels(group.f) <- c("group 1", "group 2", "group 3")
levels(gender) <- c("male", "female","other")
exptM <- cbind( age, gender, group.f, score ) #put everything in a matrix 

expt <- data.frame ( age, gender, group.f, score )


dan.sleep <- c(7.59, 7.91, 5.14, 7.71, 6.68, 5.99, 8.19, 7.19, 7.40, 6.58, 6.49, 6.27, 5.95, 6.65, 6.41, 6.33, 6.30, 8.47, 7.21, 7.53, 8.00, 7.35, 6.86, 7.86, 4.86, 5.87, 8.40, 6.93, 7.21, 6.99, 8.17, 7.85, 6.27, 8.66, 4.98, 6.19, 6.41, 4.84, 7.03, 7.66, 7.51, 7.92, 8.12, 7.47, 7.99, 5.44, 8.16, 7.62, 5.87, 9.00, 8.31, 6.71, 7.43, 5.90, 8.52, 6.03, 7.29, 7.32, 6.88, 6.22, 6.94, 7.01, 7.20, 6.30, 8.72, 7.82, 8.14, 7.27, 6.70, 7.55, 7.38, 7.73, 5.32, 7.86, 6.35, 7.11, 5.45, 7.80, 7.13, 8.35, 6.93, 7.07, 8.66, 5.09, 4.91, 7.03, 7.02, 7.67, 8.15, 5.88, 5.72, 6.66, 6.85, 5.57, 5.16, 5.31, 7.77, 5.38, 7.02, 6.45)
baby.sleep <- c(10.18, 11.66, 7.92, 9.61, 9.75, 5.04, 10.45, 8.27, 6.06, 7.09, 11.68, 6.13, 7.83, 5.60, 6.03, 8.19, 6.38, 11.11, 5.51, 6.69, 9.74, 9.02, 6.44, 9.43, 3.46, 6.32, 7.95, 7.69, 7.45, 7.56, 7.95, 11.61, 4.70, 8.52, 4.70, 8.32, 9.38, 4.18, 5.98, 9.29, 6.01, 10.54, 11.78, 11.60, 11.35, 5.63, 6.98, 6.03, 4.66, 9.81, 12.07, 7.57, 11.35, 5.47, 8.29, 6.80, 10.63, 8.59, 7.82, 7.18, 8.29, 11.08, 6.46, 3.25, 9.74, 8.75, 11.75, 9.31, 7.73, 8.68, 9.77, 9.71, 4.17, 10.18, 9.28, 7.23, 6.38, 9.20, 8.20, 10.16, 8.95, 6.80, 8.34, 6.25, 6.75, 9.09, 10.42, 8.89, 9.43, 6.79, 6.91, 6.05, 6.32, 8.62, 7.84, 5.89, 9.77, 6.97, 6.56, 7.93)
dan.grump <- c(56, 60, 82, 55, 67, 72, 53, 60, 60, 71, 72, 65, 74, 67, 66, 69, 73, 52, 61, 53, 54, 63, 74, 56, 82, 72, 59, 66, 60, 67, 44, 53, 76, 41, 86, 60, 63, 89, 61, 57, 59, 60, 48, 53, 50, 72, 57, 60, 70, 46, 58, 68, 58, 71, 52, 74, 59, 59, 67, 67, 61, 64, 61, 61, 54, 62, 52, 64, 65, 65, 57, 59, 79, 53, 67, 61, 82, 68, 67, 54, 53, 62, 50, 80, 91, 62, 64, 57, 54, 72, 78, 63, 59, 74, 76, 79, 51, 82, 55, 74)
day <- seq(1, 100, by=1)
parenthood <- data.frame(dan.sleep, baby.sleep, dan.grump, day)

dan.sleep <- c(7.59, 7.91, 5.14, 7.71, 6.68, 5.99, 8.19, 7.19, 7.40, 6.58, 6.49, 6.27, 5.95, 6.65, 6.41, 6.33, 6.30, 8.47, 7.21, 7.53, 8.00, 7.35, 6.86, 7.86, 4.86, 5.87, 8.40, 6.93, 7.21, 6.99, 8.17, 7.85, 6.27, 8.66, 4.98, 6.19, 6.41, 4.84, 7.03, 7.66, 7.51, 7.92, 8.12, 7.47, 7.99, 5.44, 8.16, 7.62, 5.87, 9.00, 8.31, 6.71, 7.43, 5.90, 8.52, 6.03, 7.29, 7.32, 6.88, 6.22, 6.94, 7.01, 7.20, 6.30, 8.72, 7.82, 8.14, 7.27, 6.70, 7.55, 7.38, 7.73, 5.32, 7.86, 6.35, 7.11, 5.45, 7.80, 7.13, 8.35, 6.93, 7.07, 8.66, 5.09, 4.91, 7.03, 7.02, 7.67, 8.15, 5.88, 5.72, 6.66, 6.85, 5.57, 5.16, 5.31, 7.77, 5.38, 7.02, 6.45)
baby.sleep <- c(10.18, 11.66, 7.92, 9.61, 9.75, 5.04, 10.45, 8.27, 6.06, 7.09, 11.68, 6.13, 7.83, 5.60, 6.03, 8.19, 6.38, 11.11, 5.51, 6.69, 9.74, 9.02, 6.44, 9.43, 3.46, 6.32, 7.95, 7.69, 7.45, 7.56, 7.95, 11.61, 4.70, 8.52, 4.70, 8.32, 9.38, 4.18, 5.98, 9.29, 6.01, 10.54, 11.78, 11.60, 11.35, 5.63, 6.98, 6.03, 4.66, 9.81, 12.07, 7.57, 11.35, 5.47, 8.29, 6.80, 10.63, 8.59, 7.82, 7.18, 8.29, 11.08, 6.46, 3.25, 9.74, 8.75, 11.75, 9.31, 7.73, 8.68, 9.77, 9.71, 4.17, 10.18, 9.28, 7.23, 6.38, 9.20, 8.20, 10.16, 8.95, 6.80, 8.34, 6.25, 6.75, 9.09, 10.42, 8.89, 9.43, 6.79, 6.91, 6.05, 6.32, 8.62, 7.84, 5.89, 9.77, 6.97, 6.56, 7.93)
dan.grump <- c(56, 60, 82, 55, 67, 72, 53, 60, 60, 71, 72, 65, 74, 67, 66, 69, 73, 52, 61, 53, 54, 63, 74, 56, 82, 72, 59, 66, 60, 67, 44, 53, 76, 41, 86, 60, 63, 89, 61, 57, 59, 60, 48, 53, 50, 72, 57, 60, 70, 46, 58, 68, 58, 71, 52, 74, 59, 59, 67, 67, 61, 64, 61, 61, 54, 62, 52, 64, 65, 65, 57, 59, 79, 53, 67, 61, 82, 68, 67, 54, 53, 62, 50, 80, 91, 62, 64, 57, 54, 72, 78, 63, 59, 74, 76, 79, 51, 82, 55, 74)
day <- seq(1, 100, by=1)
parenthood <- data.frame(dan.sleep, baby.sleep, dan.grump, day)

#speaker <- c("upsydaisy", "upsydaisy", "upsydaisy", "upsydaisy", "tombliboo", "tombliboo", #"makkapakka", "makkapakka", "makkapakka", "makkapakka")
#utterance <- c("pip", "pip", "onk", "onk", "ee", "oo", "pip", "pip", "onk", "onk")
speaker <- c("upsydaisy", "upsydaisy", "upsydaisy", "upsydaisy", "tombliboo", "tombliboo", "makkapakka", "makkapakka", "makkapakka", "makkapakka")
utterance <- c("pip", "pip", "onk", "onk", "ee", "oo", "pip", "pip", "onk", "onk")
itng <- data.frame(speaker, utterance)
garden <- itng 
garden$mood <- c(2, 1, 1, 3, 2, 2, 1, 1, 2, 3) #mood, on a 1-3 scale 
rownames(garden) <- c("case.1", "case.2", "case.3", "case.4", "case.5", "case.6", "case.7", "case.8", "case.9", "case.10")

afl.margins <- as.numeric(c(56,31,56,8,32,14,36,56,19,1,3,104,43,44,72,9,28,25,27,55,20,16,16,7,23,40,48,64,22,55,95,15,49,52,50,10,65,12,39,36,3,26,23,20,43,108,53,38,4,8,3,13,66,67,50,61,36,38,29,9,81,3,26,12,36,37,70,1,35,12,50,35,9,54,47,8,47,2,29,61,38,41,23,24,1,9,11,10,29,47,71,38,49,65,18,0,16,9,19,36,60,24,25,44,55,3,57,83,84,35,4,35,26,22,2,14,19,30,19,68,11,75,48,32,36,39,50,11,0,63,82,26,3,82,73,19,33,48,8,10,53,20,71,75,76,54,44,5,22,94,29,8,98,9,89,1,101,7,21,52,42,21,116,3,44,29,27,16,6,44,3,28,38,29,10,10))
afl.margins <- as.numeric(c(56,31,56,8,32,14,36,56,19,1,3,104,43,44,72,9,28,25,27,55,20,16,16,7,23,40,48,64,22,55,95,15,49,52,50,10,65,12,39,36,3,26,23,20,43,108,53,38,4,8,3,13,66,67,50,61,36,38,29,9,81,3,26,12,36,37,70,1,35,12,50,35,9,54,47,8,47,2,29,61,38,41,23,24,1,9,11,10,29,47,71,38,49,65,18,0,16,9,19,36,60,24,25,44,55,3,57,83,84,35,4,35,26,22,2,14,19,30,19,68,11,75,48,32,36,39,50,11,0,63,82,26,3,82,73,19,33,48,8,10,53,20,71,75,76,54,44,5,22,94,29,8,98,9,89,1,101,7,21,52,42,21,116,3,44,29,27,16,6,44,3,28,38,29,10,10))

fnl1 <-c("Hawthorn", "Melbourne", "Carlton","Melbourne", "Hawthorn","Carlton", "Melbourne", "Carlton", "Hawthorn", "Melbourne", "Melbourne","Hawthorn", "Melbourne", "Essendon", "Hawthorn", "Geelong", "Geelong", "Hawthorn", "Collingwood", "Melbourne", "Collingwood", "West Coast", "Collingwood", "Essendon", "Collingwood", "Melbourne", "Hawthorn", "Geelong", "Hawthorn", "West Coast", "West Coast", "Hawthorn", "St Kilda", "West Coast", "Geelong", "Western Bulldogs", "West Coast", "Geelong", "West Coast", "West Coast", "Carlton", "Adelaide", "Carlton", "Essendon", "Essendon", "Essendon", "North Melbourne", "Geelong", "West Coast", "Melbourne", "Geelong", "Melbourne", "West Coast", "Geelong", "West Coast", "North Melbourne", "Essendon", "Geelong", "Carlton", "Richmond", "North Melbourne", "Carlton", "Geelong", "Carlton", "Brisbane", "West Coast", "Sydney", "North Melbourne", "Essendon", "Brisbane", "Sydney", "North Melbourne", "North Melbourne", "Western Bulldogs", "St Kilda", "North Melbourne", "Adelaide", "North Melbourne", "Adelaide", "St Kilda", "Adelaide", "Adelaide", "North Melbourne", "Sydney", "Melbourne", "Western Bulldogs", "Melbourne", "Adelaide", "North Melbourne", "Adelaide", "Adelaide", "West Coast", "North Melbourne", "Brisbane", "Essendon", "Brisbane", "Carlton", "North Melbourne", "Carlton", "North Melbourne", "Geelong", "Essendon", "Brisbane", "Carlton", "North Melbourne", "Carlton", "Melbourne", "Essendon", "Essendon", "Essendon", "Carlton", "Brisbane", "Hawthorn", "Richmond", "Port Adelaide", "Essendon", "Brisbane", "Essendon", "Port Adelaide", "Brisbane", "Essendon", "Melbourne", "Port Adelaide", "Adelaide", "Collingwood", "Brisbane", "Brisbane",  "Fremantle", "Collingwood", "Adelaide")
        
fnl2 <- c("Port Adelaide", "Brisbane", "Port Adelaide", "Collingwood", "Sydney", "Collingwood", "Brisbane", "Melbourne", "Sydney", "Port Adelaide", "St Kilda", "Geelong", "Port Adelaide", "Brisbane", "Port Adelaide", "West Coast", "Geelong", "Adelaide", "North Melbourne", "Sydney", "Adelaide", "St Kilda", "West Coast", "Sydney", "St Kilda", "Adelaide", "West Coast", "Collingwood", "Fremantle", "West Coast", "Sydney", "Adelaide", "Sydney", "Port Adelaide", "Hawthorn", "Collingwood", "Geelong", "West Coast", "North Melbourne", "Geelong", "Port Adelaide", "Geelong", "Hawthorn", "Adelaide", "Sydney", "Geelong", "Western Bulldogs", "St Kilda", "Geelong", "Hawthorn", "Geelong", "Adelaide", "Geelong", "Brisbane", "St Kilda", "Western Bulldogs", "Collingwood", "St Kilda", "Geelong", "St Kilda", "Geelong", "Fremantle", "Collingwood", "Sydney", "Geelong", "Western Bulldogs", "Collingwood", "St Kilda", "Collingwood", "Collingwood", "Sydney", "North Melbourne", "Hawthorn", "Sydney", "Melbourne", "Hawthorn", "West Coast", "Collingwood", "Carlton", "Collingwood", "Carlton", "Melbourne", "Collingwood", "Geelong", "Essendon", "Melbourne", "Essendon", "Geelong", "West Coast", "Hawthorn", "West Coast", "Melbourne", "Essendon", "West Coast", "Essendon", "Essendon", "West Coast", "St Kilda", "Geelong", "Melbourne", "Geelong", "West Coast", "Collingwood", "Hawthorn", "Western Bulldogs", "St Kilda", "Geelong", "Western Bulldogs", "Geelong", "North Melbourne", "Essendon", "Hawthorn", "Adelaide", "West Coast", "Adelaide", "Carlton", "Hawthorn", "Western Bulldogs", "Collingwood", "Carlton", "Carlton", "Western Bulldogs", "Melbourne", "North Melbourne", "Geelong", "Richmond", "West Coast", "Western Bulldogs", "Brisbane", "Essendon", "West Coast", "North Melbourne", "Richmond", "Geelong", "Essendon", "Carlton", "Hawthorn", "Geelong", "West Coast", "Carlton", "Essendon", "Brisbane", "Sydney", "Sydney", "Brisbane", "Geelong", "West Coast", "West Coast", "Geelong", "North Melbourne", "Western Bulldogs", "St Kilda", "Essendon", "St Kilda", "Adelaide", "West Coast", "St Kilda", "Sydney", "Melbourne", "Western Bulldogs", "North Melbourne", "Western Bulldogs", "Port Adelaide", "Carlton", "Sydney", "Western Bulldogs", "West Coast", "Brisbane", "Essendon", "Carlton", "Hawthorn", "North Melbourne", "Western Bulldogs", "Melbourne", "Hawthorn", "Brisbane", "North Melbourne", "Carlton", "Melbourne", "Richmond", "Adelaide", "Port Adelaide", "Sydney", "Carlton", "Hawthorn", "Hawthorn", "Richmond", "Brisbane", "Collingwood", "Adelaide", "West Coast", "North Melbourne", "Essendon", "Melbourne", "Adelaide", "Port Adelaide", "Collingwood", "Essendon", "Brisbane", "West Coast", "Sydney", "Adelaide", "Essendon", "Port Adelaide", "Brisbane", "Brisbane", "St Kilda", "Essendon", "West Coast", "Geelong", "Sydney", "Essendon", "St Kilda", "Geelong", "Brisbane", "Sydney", "Melbourne", "St Kilda", "Port Adelaide", "Geelong", "Port Adelaide", "Sydney", "Adelaide", "West Coast", "Melbourne", "Fremantle", "Sydney", "Western Bulldogs", "Melbourne", "Western Bulldogs", "Fremantle", "West Coast", "West Coast", "West Coast", "Adelaide", "Sydney", "North Melbourne", "Collingwood", "Hawthorn", "Collingwood", "North Melbourne", "Port Adelaide", "Western Bulldogs", "Collingwood", "North Melbourne", "St Kilda", "Sydney", "Collingwood", "Western Bulldogs", "St Kilda", "Hawthorn", "Essendon", "Western Bulldogs", "Carlton", "Collingwood", "Brisbane", "Adelaide", "Western Bulldogs", "Collingwood", "Geelong", "St Kilda", "Hawthorn", "Western Bulldogs", "Carlton", "Fremantle","Sydney", "Geelong", "Western Bulldogs", "St Kilda", "St Kilda")
fnl <- c(fnl1, fnl2)

afl.finalists <- as.factor(fnl)

teams <- levels( afl.finalists )
freq <- tabulate( afl.finalists )

fnl1 <-c("Hawthorn", "Melbourne", "Carlton","Melbourne", "Hawthorn","Carlton", "Melbourne", "Carlton", "Hawthorn", "Melbourne", "Melbourne","Hawthorn", "Melbourne", "Essendon", "Hawthorn", "Geelong", "Geelong", "Hawthorn", "Collingwood", "Melbourne", "Collingwood", "West Coast", "Collingwood", "Essendon", "Collingwood", "Melbourne", "Hawthorn", "Geelong", "Hawthorn", "West Coast", "West Coast", "Hawthorn", "St Kilda", "West Coast", "Geelong", "Western Bulldogs", "West Coast", "Geelong", "West Coast", "West Coast", "Carlton", "Adelaide", "Carlton", "Essendon", "Essendon", "Essendon", "North Melbourne", "Geelong", "West Coast", "Melbourne", "Geelong", "Melbourne", "West Coast", "Geelong", "West Coast", "North Melbourne", "Essendon", "Geelong", "Carlton", "Richmond", "North Melbourne", "Carlton", "Geelong", "Carlton", "Brisbane", "West Coast", "Sydney", "North Melbourne", "Essendon", "Brisbane", "Sydney", "North Melbourne", "North Melbourne", "Western Bulldogs", "St Kilda", "North Melbourne", "Adelaide", "North Melbourne", "Adelaide", "St Kilda", "Adelaide", "Adelaide", "North Melbourne", "Sydney", "Melbourne", "Western Bulldogs", "Melbourne", "Adelaide", "North Melbourne", "Adelaide", "Adelaide", "West Coast", "North Melbourne", "Brisbane", "Essendon", "Brisbane", "Carlton", "North Melbourne", "Carlton", "North Melbourne", "Geelong", "Essendon", "Brisbane", "Carlton", "North Melbourne", "Carlton", "Melbourne", "Essendon", "Essendon", "Essendon", "Carlton", "Brisbane", "Hawthorn", "Richmond", "Port Adelaide", "Essendon", "Brisbane", "Essendon", "Port Adelaide", "Brisbane", "Essendon", "Melbourne", "Port Adelaide", "Adelaide", "Collingwood", "Brisbane", "Brisbane",  "Fremantle", "Collingwood", "Adelaide")
        
fnl2 <- c("Port Adelaide", "Brisbane", "Port Adelaide", "Collingwood", "Sydney", "Collingwood", "Brisbane", "Melbourne", "Sydney", "Port Adelaide", "St Kilda", "Geelong", "Port Adelaide", "Brisbane", "Port Adelaide", "West Coast", "Geelong", "Adelaide", "North Melbourne", "Sydney", "Adelaide", "St Kilda", "West Coast", "Sydney", "St Kilda", "Adelaide", "West Coast", "Collingwood", "Fremantle", "West Coast", "Sydney", "Adelaide", "Sydney", "Port Adelaide", "Hawthorn", "Collingwood", "Geelong", "West Coast", "North Melbourne", "Geelong", "Port Adelaide", "Geelong", "Hawthorn", "Adelaide", "Sydney", "Geelong", "Western Bulldogs", "St Kilda", "Geelong", "Hawthorn", "Geelong", "Adelaide", "Geelong", "Brisbane", "St Kilda", "Western Bulldogs", "Collingwood", "St Kilda", "Geelong", "St Kilda", "Geelong", "Fremantle", "Collingwood", "Sydney", "Geelong", "Western Bulldogs", "Collingwood", "St Kilda", "Collingwood", "Collingwood", "Sydney", "North Melbourne", "Hawthorn", "Sydney", "Melbourne", "Hawthorn", "West Coast", "Collingwood", "Carlton", "Collingwood", "Carlton", "Melbourne", "Collingwood", "Geelong", "Essendon", "Melbourne", "Essendon", "Geelong", "West Coast", "Hawthorn", "West Coast", "Melbourne", "Essendon", "West Coast", "Essendon", "Essendon", "West Coast", "St Kilda", "Geelong", "Melbourne", "Geelong", "West Coast", "Collingwood", "Hawthorn", "Western Bulldogs", "St Kilda", "Geelong", "Western Bulldogs", "Geelong", "North Melbourne", "Essendon", "Hawthorn", "Adelaide", "West Coast", "Adelaide", "Carlton", "Hawthorn", "Western Bulldogs", "Collingwood", "Carlton", "Carlton", "Western Bulldogs", "Melbourne", "North Melbourne", "Geelong", "Richmond", "West Coast", "Western Bulldogs", "Brisbane", "Essendon", "West Coast", "North Melbourne", "Richmond", "Geelong", "Essendon", "Carlton", "Hawthorn", "Geelong", "West Coast", "Carlton", "Essendon", "Brisbane", "Sydney", "Sydney", "Brisbane", "Geelong", "West Coast", "West Coast", "Geelong", "North Melbourne", "Western Bulldogs", "St Kilda", "Essendon", "St Kilda", "Adelaide", "West Coast", "St Kilda", "Sydney", "Melbourne", "Western Bulldogs", "North Melbourne", "Western Bulldogs", "Port Adelaide", "Carlton", "Sydney", "Western Bulldogs", "West Coast", "Brisbane", "Essendon", "Carlton", "Hawthorn", "North Melbourne", "Western Bulldogs", "Melbourne", "Hawthorn", "Brisbane", "North Melbourne", "Carlton", "Melbourne", "Richmond", "Adelaide", "Port Adelaide", "Sydney", "Carlton", "Hawthorn", "Hawthorn", "Richmond", "Brisbane", "Collingwood", "Adelaide", "West Coast", "North Melbourne", "Essendon", "Melbourne", "Adelaide", "Port Adelaide", "Collingwood", "Essendon", "Brisbane", "West Coast", "Sydney", "Adelaide", "Essendon", "Port Adelaide", "Brisbane", "Brisbane", "St Kilda", "Essendon", "West Coast", "Geelong", "Sydney", "Essendon", "St Kilda", "Geelong", "Brisbane", "Sydney", "Melbourne", "St Kilda", "Port Adelaide", "Geelong", "Port Adelaide", "Sydney", "Adelaide", "West Coast", "Melbourne", "Fremantle", "Sydney", "Western Bulldogs", "Melbourne", "Western Bulldogs", "Fremantle", "West Coast", "West Coast", "West Coast", "Adelaide", "Sydney", "North Melbourne", "Collingwood", "Hawthorn", "Collingwood", "North Melbourne", "Port Adelaide", "Western Bulldogs", "Collingwood", "North Melbourne", "St Kilda", "Sydney", "Collingwood", "Western Bulldogs", "St Kilda", "Hawthorn", "Essendon", "Western Bulldogs", "Carlton", "Collingwood", "Brisbane", "Adelaide", "Western Bulldogs", "Collingwood", "Geelong", "St Kilda", "Hawthorn", "Western Bulldogs", "Carlton", "Fremantle","Sydney", "Geelong", "Western Bulldogs", "St Kilda", "St Kilda")
fnl <- c(fnl1, fnl2)

afl.finalists <- as.factor(fnl)

teams <- levels( afl.finalists )
freq <- tabulate( afl.finalists )

drug <- factor(c("placebo", "placebo", "placebo", "anxifree", "anxifree", "anxifree", "joyzepam", "joyzepam", "joyzepam", "placebo", "placebo", "placebo", "anxifree", "anxifree", "anxifree", "joyzepam", "joyzepam", "joyzepam")) 
therapy <- factor(c(rep("no.therapy", 9), rep("CBT", 9)))
mood.gain <- c(0.5, 0.3, 0.1, 0.6, 0.4, 0.2, 1.4, 1.7, 1.3, 0.6, 0.9, 0.3, 1.1, 0.8, 1.2, 1.8, 1.3, 1.4)
clin.trial <- data.frame(drug, therapy, mood.gain)

sales.by.month <- c(
  0, 100, 200, 50, 0, 0,
  0, 0, 0, 0, 0, 0
)


##### old
sales <- 350
royalty <- 7

group <- as.factor(c(1,1,1,2,2,2,3,3,3))
age <- c(17, 19, 21, 37, 18, 19, 47, 18, 19)
score <- c(12, 10, 11, 15, 16, 14, 25, 21, 29)
gender<-as.factor(c(1, 1 ,3, 1 ,1, 2 ,2, 2 , 2))
group.f<-as.factor(group)
levels(group.f) <- c("group 1", "group 2", "group 3")
levels(gender) <- c("male", "female","other")
exptM <- cbind( age, gender, group.f, score ) #put everything in a matrix 

dan.sleep <- c(7.59, 7.91, 5.14, 7.71, 6.68, 5.99, 8.19, 7.19, 7.40, 6.58, 6.49, 6.27, 5.95, 6.65, 6.41, 6.33, 6.30, 8.47, 7.21, 7.53, 8.00, 7.35, 6.86, 7.86, 4.86, 5.87, 8.40, 6.93, 7.21, 6.99, 8.17, 7.85, 6.27, 8.66, 4.98, 6.19, 6.41, 4.84, 7.03, 7.66, 7.51, 7.92, 8.12, 7.47, 7.99, 5.44, 8.16, 7.62, 5.87, 9.00, 8.31, 6.71, 7.43, 5.90, 8.52, 6.03, 7.29, 7.32, 6.88, 6.22, 6.94, 7.01, 7.20, 6.30, 8.72, 7.82, 8.14, 7.27, 6.70, 7.55, 7.38, 7.73, 5.32, 7.86, 6.35, 7.11, 5.45, 7.80, 7.13, 8.35, 6.93, 7.07, 8.66, 5.09, 4.91, 7.03, 7.02, 7.67, 8.15, 5.88, 5.72, 6.66, 6.85, 5.57, 5.16, 5.31, 7.77, 5.38, 7.02, 6.45)
baby.sleep <- c(10.18, 11.66, 7.92, 9.61, 9.75, 5.04, 10.45, 8.27, 6.06, 7.09, 11.68, 6.13, 7.83, 5.60, 6.03, 8.19, 6.38, 11.11, 5.51, 6.69, 9.74, 9.02, 6.44, 9.43, 3.46, 6.32, 7.95, 7.69, 7.45, 7.56, 7.95, 11.61, 4.70, 8.52, 4.70, 8.32, 9.38, 4.18, 5.98, 9.29, 6.01, 10.54, 11.78, 11.60, 11.35, 5.63, 6.98, 6.03, 4.66, 9.81, 12.07, 7.57, 11.35, 5.47, 8.29, 6.80, 10.63, 8.59, 7.82, 7.18, 8.29, 11.08, 6.46, 3.25, 9.74, 8.75, 11.75, 9.31, 7.73, 8.68, 9.77, 9.71, 4.17, 10.18, 9.28, 7.23, 6.38, 9.20, 8.20, 10.16, 8.95, 6.80, 8.34, 6.25, 6.75, 9.09, 10.42, 8.89, 9.43, 6.79, 6.91, 6.05, 6.32, 8.62, 7.84, 5.89, 9.77, 6.97, 6.56, 7.93)
dan.grump <- c(56, 60, 82, 55, 67, 72, 53, 60, 60, 71, 72, 65, 74, 67, 66, 69, 73, 52, 61, 53, 54, 63, 74, 56, 82, 72, 59, 66, 60, 67, 44, 53, 76, 41, 86, 60, 63, 89, 61, 57, 59, 60, 48, 53, 50, 72, 57, 60, 70, 46, 58, 68, 58, 71, 52, 74, 59, 59, 67, 67, 61, 64, 61, 61, 54, 62, 52, 64, 65, 65, 57, 59, 79, 53, 67, 61, 82, 68, 67, 54, 53, 62, 50, 80, 91, 62, 64, 57, 54, 72, 78, 63, 59, 74, 76, 79, 51, 82, 55, 74)
day <- seq(1, 100, by=1)
parenthood <- data.frame(dan.sleep, baby.sleep, dan.grump, day)

dan.sleep <- c(7.59, 7.91, 5.14, 7.71, 6.68, 5.99, 8.19, 7.19, 7.40, 6.58, 6.49, 6.27, 5.95, 6.65, 6.41, 6.33, 6.30, 8.47, 7.21, 7.53, 8.00, 7.35, 6.86, 7.86, 4.86, 5.87, 8.40, 6.93, 7.21, 6.99, 8.17, 7.85, 6.27, 8.66, 4.98, 6.19, 6.41, 4.84, 7.03, 7.66, 7.51, 7.92, 8.12, 7.47, 7.99, 5.44, 8.16, 7.62, 5.87, 9.00, 8.31, 6.71, 7.43, 5.90, 8.52, 6.03, 7.29, 7.32, 6.88, 6.22, 6.94, 7.01, 7.20, 6.30, 8.72, 7.82, 8.14, 7.27, 6.70, 7.55, 7.38, 7.73, 5.32, 7.86, 6.35, 7.11, 5.45, 7.80, 7.13, 8.35, 6.93, 7.07, 8.66, 5.09, 4.91, 7.03, 7.02, 7.67, 8.15, 5.88, 5.72, 6.66, 6.85, 5.57, 5.16, 5.31, 7.77, 5.38, 7.02, 6.45)
baby.sleep <- c(10.18, 11.66, 7.92, 9.61, 9.75, 5.04, 10.45, 8.27, 6.06, 7.09, 11.68, 6.13, 7.83, 5.60, 6.03, 8.19, 6.38, 11.11, 5.51, 6.69, 9.74, 9.02, 6.44, 9.43, 3.46, 6.32, 7.95, 7.69, 7.45, 7.56, 7.95, 11.61, 4.70, 8.52, 4.70, 8.32, 9.38, 4.18, 5.98, 9.29, 6.01, 10.54, 11.78, 11.60, 11.35, 5.63, 6.98, 6.03, 4.66, 9.81, 12.07, 7.57, 11.35, 5.47, 8.29, 6.80, 10.63, 8.59, 7.82, 7.18, 8.29, 11.08, 6.46, 3.25, 9.74, 8.75, 11.75, 9.31, 7.73, 8.68, 9.77, 9.71, 4.17, 10.18, 9.28, 7.23, 6.38, 9.20, 8.20, 10.16, 8.95, 6.80, 8.34, 6.25, 6.75, 9.09, 10.42, 8.89, 9.43, 6.79, 6.91, 6.05, 6.32, 8.62, 7.84, 5.89, 9.77, 6.97, 6.56, 7.93)
dan.grump <- c(56, 60, 82, 55, 67, 72, 53, 60, 60, 71, 72, 65, 74, 67, 66, 69, 73, 52, 61, 53, 54, 63, 74, 56, 82, 72, 59, 66, 60, 67, 44, 53, 76, 41, 86, 60, 63, 89, 61, 57, 59, 60, 48, 53, 50, 72, 57, 60, 70, 46, 58, 68, 58, 71, 52, 74, 59, 59, 67, 67, 61, 64, 61, 61, 54, 62, 52, 64, 65, 65, 57, 59, 79, 53, 67, 61, 82, 68, 67, 54, 53, 62, 50, 80, 91, 62, 64, 57, 54, 72, 78, 63, 59, 74, 76, 79, 51, 82, 55, 74)
day <- seq(1, 100, by=1)
parenthood <- data.frame(dan.sleep, baby.sleep, dan.grump, day)

#speaker <- c("upsydaisy", "upsydaisy", "upsydaisy", "upsydaisy", "tombliboo", "tombliboo", #"makkapakka", "makkapakka", "makkapakka", "makkapakka")
#utterance <- c("pip", "pip", "onk", "onk", "ee", "oo", "pip", "pip", "onk", "onk")
speaker <- c("upsydaisy", "upsydaisy", "upsydaisy", "upsydaisy", "tombliboo", "tombliboo", "makkapakka", "makkapakka", "makkapakka", "makkapakka")
utterance <- c("pip", "pip", "onk", "onk", "ee", "oo", "pip", "pip", "onk", "onk")
itng <- data.frame(speaker, utterance)
garden <- itng 
garden$mood <- c(2, 1, 1, 3, 2, 2, 1, 1, 2, 3) #mood, on a 1-3 scale 
rownames(garden) <- c("case.1", "case.2", "case.3", "case.4", "case.5", "case.6", "case.7", "case.8", "case.9", "case.10")

afl.margins <- as.numeric(c(56,31,56,8,32,14,36,56,19,1,3,104,43,44,72,9,28,25,27,55,20,16,16,7,23,40,48,64,22,55,95,15,49,52,50,10,65,12,39,36,3,26,23,20,43,108,53,38,4,8,3,13,66,67,50,61,36,38,29,9,81,3,26,12,36,37,70,1,35,12,50,35,9,54,47,8,47,2,29,61,38,41,23,24,1,9,11,10,29,47,71,38,49,65,18,0,16,9,19,36,60,24,25,44,55,3,57,83,84,35,4,35,26,22,2,14,19,30,19,68,11,75,48,32,36,39,50,11,0,63,82,26,3,82,73,19,33,48,8,10,53,20,71,75,76,54,44,5,22,94,29,8,98,9,89,1,101,7,21,52,42,21,116,3,44,29,27,16,6,44,3,28,38,29,10,10))
afl.margins <- as.numeric(c(56,31,56,8,32,14,36,56,19,1,3,104,43,44,72,9,28,25,27,55,20,16,16,7,23,40,48,64,22,55,95,15,49,52,50,10,65,12,39,36,3,26,23,20,43,108,53,38,4,8,3,13,66,67,50,61,36,38,29,9,81,3,26,12,36,37,70,1,35,12,50,35,9,54,47,8,47,2,29,61,38,41,23,24,1,9,11,10,29,47,71,38,49,65,18,0,16,9,19,36,60,24,25,44,55,3,57,83,84,35,4,35,26,22,2,14,19,30,19,68,11,75,48,32,36,39,50,11,0,63,82,26,3,82,73,19,33,48,8,10,53,20,71,75,76,54,44,5,22,94,29,8,98,9,89,1,101,7,21,52,42,21,116,3,44,29,27,16,6,44,3,28,38,29,10,10))

fnl1 <-c("Hawthorn", "Melbourne", "Carlton","Melbourne", "Hawthorn","Carlton", "Melbourne", "Carlton", "Hawthorn", "Melbourne", "Melbourne","Hawthorn", "Melbourne", "Essendon", "Hawthorn", "Geelong", "Geelong", "Hawthorn", "Collingwood", "Melbourne", "Collingwood", "West Coast", "Collingwood", "Essendon", "Collingwood", "Melbourne", "Hawthorn", "Geelong", "Hawthorn", "West Coast", "West Coast", "Hawthorn", "St Kilda", "West Coast", "Geelong", "Western Bulldogs", "West Coast", "Geelong", "West Coast", "West Coast", "Carlton", "Adelaide", "Carlton", "Essendon", "Essendon", "Essendon", "North Melbourne", "Geelong", "West Coast", "Melbourne", "Geelong", "Melbourne", "West Coast", "Geelong", "West Coast", "North Melbourne", "Essendon", "Geelong", "Carlton", "Richmond", "North Melbourne", "Carlton", "Geelong", "Carlton", "Brisbane", "West Coast", "Sydney", "North Melbourne", "Essendon", "Brisbane", "Sydney", "North Melbourne", "North Melbourne", "Western Bulldogs", "St Kilda", "North Melbourne", "Adelaide", "North Melbourne", "Adelaide", "St Kilda", "Adelaide", "Adelaide", "North Melbourne", "Sydney", "Melbourne", "Western Bulldogs", "Melbourne", "Adelaide", "North Melbourne", "Adelaide", "Adelaide", "West Coast", "North Melbourne", "Brisbane", "Essendon", "Brisbane", "Carlton", "North Melbourne", "Carlton", "North Melbourne", "Geelong", "Essendon", "Brisbane", "Carlton", "North Melbourne", "Carlton", "Melbourne", "Essendon", "Essendon", "Essendon", "Carlton", "Brisbane", "Hawthorn", "Richmond", "Port Adelaide", "Essendon", "Brisbane", "Essendon", "Port Adelaide", "Brisbane", "Essendon", "Melbourne", "Port Adelaide", "Adelaide", "Collingwood", "Brisbane", "Brisbane",  "Fremantle", "Collingwood", "Adelaide")

fnl2 <- c("Port Adelaide", "Brisbane", "Port Adelaide", "Collingwood", "Sydney", "Collingwood", "Brisbane", "Melbourne", "Sydney", "Port Adelaide", "St Kilda", "Geelong", "Port Adelaide", "Brisbane", "Port Adelaide", "West Coast", "Geelong", "Adelaide", "North Melbourne", "Sydney", "Adelaide", "St Kilda", "West Coast", "Sydney", "St Kilda", "Adelaide", "West Coast", "Collingwood", "Fremantle", "West Coast", "Sydney", "Adelaide", "Sydney", "Port Adelaide", "Hawthorn", "Collingwood", "Geelong", "West Coast", "North Melbourne", "Geelong", "Port Adelaide", "Geelong", "Hawthorn", "Adelaide", "Sydney", "Geelong", "Western Bulldogs", "St Kilda", "Geelong", "Hawthorn", "Geelong", "Adelaide", "Geelong", "Brisbane", "St Kilda", "Western Bulldogs", "Collingwood", "St Kilda", "Geelong", "St Kilda", "Geelong", "Fremantle", "Collingwood", "Sydney", "Geelong", "Western Bulldogs", "Collingwood", "St Kilda", "Collingwood", "Collingwood", "Sydney", "North Melbourne", "Hawthorn", "Sydney", "Melbourne", "Hawthorn", "West Coast", "Collingwood", "Carlton", "Collingwood", "Carlton", "Melbourne", "Collingwood", "Geelong", "Essendon", "Melbourne", "Essendon", "Geelong", "West Coast", "Hawthorn", "West Coast", "Melbourne", "Essendon", "West Coast", "Essendon", "Essendon", "West Coast", "St Kilda", "Geelong", "Melbourne", "Geelong", "West Coast", "Collingwood", "Hawthorn", "Western Bulldogs", "St Kilda", "Geelong", "Western Bulldogs", "Geelong", "North Melbourne", "Essendon", "Hawthorn", "Adelaide", "West Coast", "Adelaide", "Carlton", "Hawthorn", "Western Bulldogs", "Collingwood", "Carlton", "Carlton", "Western Bulldogs", "Melbourne", "North Melbourne", "Geelong", "Richmond", "West Coast", "Western Bulldogs", "Brisbane", "Essendon", "West Coast", "North Melbourne", "Richmond", "Geelong", "Essendon", "Carlton", "Hawthorn", "Geelong", "West Coast", "Carlton", "Essendon", "Brisbane", "Sydney", "Sydney", "Brisbane", "Geelong", "West Coast", "West Coast", "Geelong", "North Melbourne", "Western Bulldogs", "St Kilda", "Essendon", "St Kilda", "Adelaide", "West Coast", "St Kilda", "Sydney", "Melbourne", "Western Bulldogs", "North Melbourne", "Western Bulldogs", "Port Adelaide", "Carlton", "Sydney", "Western Bulldogs", "West Coast", "Brisbane", "Essendon", "Carlton", "Hawthorn", "North Melbourne", "Western Bulldogs", "Melbourne", "Hawthorn", "Brisbane", "North Melbourne", "Carlton", "Melbourne", "Richmond", "Adelaide", "Port Adelaide", "Sydney", "Carlton", "Hawthorn", "Hawthorn", "Richmond", "Brisbane", "Collingwood", "Adelaide", "West Coast", "North Melbourne", "Essendon", "Melbourne", "Adelaide", "Port Adelaide", "Collingwood", "Essendon", "Brisbane", "West Coast", "Sydney", "Adelaide", "Essendon", "Port Adelaide", "Brisbane", "Brisbane", "St Kilda", "Essendon", "West Coast", "Geelong", "Sydney", "Essendon", "St Kilda", "Geelong", "Brisbane", "Sydney", "Melbourne", "St Kilda", "Port Adelaide", "Geelong", "Port Adelaide", "Sydney", "Adelaide", "West Coast", "Melbourne", "Fremantle", "Sydney", "Western Bulldogs", "Melbourne", "Western Bulldogs", "Fremantle", "West Coast", "West Coast", "West Coast", "Adelaide", "Sydney", "North Melbourne", "Collingwood", "Hawthorn", "Collingwood", "North Melbourne", "Port Adelaide", "Western Bulldogs", "Collingwood", "North Melbourne", "St Kilda", "Sydney", "Collingwood", "Western Bulldogs", "St Kilda", "Hawthorn", "Essendon", "Western Bulldogs", "Carlton", "Collingwood", "Brisbane", "Adelaide", "Western Bulldogs", "Collingwood", "Geelong", "St Kilda", "Hawthorn", "Western Bulldogs", "Carlton", "Fremantle","Sydney", "Geelong", "Western Bulldogs", "St Kilda", "St Kilda")
fnl <- c(fnl1, fnl2)

afl.finalists <- as.factor(fnl)

teams <- levels( afl.finalists )
freq <- tabulate( afl.finalists )

fnl1 <-c("Hawthorn", "Melbourne", "Carlton","Melbourne", "Hawthorn","Carlton", "Melbourne", "Carlton", "Hawthorn", "Melbourne", "Melbourne","Hawthorn", "Melbourne", "Essendon", "Hawthorn", "Geelong", "Geelong", "Hawthorn", "Collingwood", "Melbourne", "Collingwood", "West Coast", "Collingwood", "Essendon", "Collingwood", "Melbourne", "Hawthorn", "Geelong", "Hawthorn", "West Coast", "West Coast", "Hawthorn", "St Kilda", "West Coast", "Geelong", "Western Bulldogs", "West Coast", "Geelong", "West Coast", "West Coast", "Carlton", "Adelaide", "Carlton", "Essendon", "Essendon", "Essendon", "North Melbourne", "Geelong", "West Coast", "Melbourne", "Geelong", "Melbourne", "West Coast", "Geelong", "West Coast", "North Melbourne", "Essendon", "Geelong", "Carlton", "Richmond", "North Melbourne", "Carlton", "Geelong", "Carlton", "Brisbane", "West Coast", "Sydney", "North Melbourne", "Essendon", "Brisbane", "Sydney", "North Melbourne", "North Melbourne", "Western Bulldogs", "St Kilda", "North Melbourne", "Adelaide", "North Melbourne", "Adelaide", "St Kilda", "Adelaide", "Adelaide", "North Melbourne", "Sydney", "Melbourne", "Western Bulldogs", "Melbourne", "Adelaide", "North Melbourne", "Adelaide", "Adelaide", "West Coast", "North Melbourne", "Brisbane", "Essendon", "Brisbane", "Carlton", "North Melbourne", "Carlton", "North Melbourne", "Geelong", "Essendon", "Brisbane", "Carlton", "North Melbourne", "Carlton", "Melbourne", "Essendon", "Essendon", "Essendon", "Carlton", "Brisbane", "Hawthorn", "Richmond", "Port Adelaide", "Essendon", "Brisbane", "Essendon", "Port Adelaide", "Brisbane", "Essendon", "Melbourne", "Port Adelaide", "Adelaide", "Collingwood", "Brisbane", "Brisbane",  "Fremantle", "Collingwood", "Adelaide")

fnl2 <- c("Port Adelaide", "Brisbane", "Port Adelaide", "Collingwood", "Sydney", "Collingwood", "Brisbane", "Melbourne", "Sydney", "Port Adelaide", "St Kilda", "Geelong", "Port Adelaide", "Brisbane", "Port Adelaide", "West Coast", "Geelong", "Adelaide", "North Melbourne", "Sydney", "Adelaide", "St Kilda", "West Coast", "Sydney", "St Kilda", "Adelaide", "West Coast", "Collingwood", "Fremantle", "West Coast", "Sydney", "Adelaide", "Sydney", "Port Adelaide", "Hawthorn", "Collingwood", "Geelong", "West Coast", "North Melbourne", "Geelong", "Port Adelaide", "Geelong", "Hawthorn", "Adelaide", "Sydney", "Geelong", "Western Bulldogs", "St Kilda", "Geelong", "Hawthorn", "Geelong", "Adelaide", "Geelong", "Brisbane", "St Kilda", "Western Bulldogs", "Collingwood", "St Kilda", "Geelong", "St Kilda", "Geelong", "Fremantle", "Collingwood", "Sydney", "Geelong", "Western Bulldogs", "Collingwood", "St Kilda", "Collingwood", "Collingwood", "Sydney", "North Melbourne", "Hawthorn", "Sydney", "Melbourne", "Hawthorn", "West Coast", "Collingwood", "Carlton", "Collingwood", "Carlton", "Melbourne", "Collingwood", "Geelong", "Essendon", "Melbourne", "Essendon", "Geelong", "West Coast", "Hawthorn", "West Coast", "Melbourne", "Essendon", "West Coast", "Essendon", "Essendon", "West Coast", "St Kilda", "Geelong", "Melbourne", "Geelong", "West Coast", "Collingwood", "Hawthorn", "Western Bulldogs", "St Kilda", "Geelong", "Western Bulldogs", "Geelong", "North Melbourne", "Essendon", "Hawthorn", "Adelaide", "West Coast", "Adelaide", "Carlton", "Hawthorn", "Western Bulldogs", "Collingwood", "Carlton", "Carlton", "Western Bulldogs", "Melbourne", "North Melbourne", "Geelong", "Richmond", "West Coast", "Western Bulldogs", "Brisbane", "Essendon", "West Coast", "North Melbourne", "Richmond", "Geelong", "Essendon", "Carlton", "Hawthorn", "Geelong", "West Coast", "Carlton", "Essendon", "Brisbane", "Sydney", "Sydney", "Brisbane", "Geelong", "West Coast", "West Coast", "Geelong", "North Melbourne", "Western Bulldogs", "St Kilda", "Essendon", "St Kilda", "Adelaide", "West Coast", "St Kilda", "Sydney", "Melbourne", "Western Bulldogs", "North Melbourne", "Western Bulldogs", "Port Adelaide", "Carlton", "Sydney", "Western Bulldogs", "West Coast", "Brisbane", "Essendon", "Carlton", "Hawthorn", "North Melbourne", "Western Bulldogs", "Melbourne", "Hawthorn", "Brisbane", "North Melbourne", "Carlton", "Melbourne", "Richmond", "Adelaide", "Port Adelaide", "Sydney", "Carlton", "Hawthorn", "Hawthorn", "Richmond", "Brisbane", "Collingwood", "Adelaide", "West Coast", "North Melbourne", "Essendon", "Melbourne", "Adelaide", "Port Adelaide", "Collingwood", "Essendon", "Brisbane", "West Coast", "Sydney", "Adelaide", "Essendon", "Port Adelaide", "Brisbane", "Brisbane", "St Kilda", "Essendon", "West Coast", "Geelong", "Sydney", "Essendon", "St Kilda", "Geelong", "Brisbane", "Sydney", "Melbourne", "St Kilda", "Port Adelaide", "Geelong", "Port Adelaide", "Sydney", "Adelaide", "West Coast", "Melbourne", "Fremantle", "Sydney", "Western Bulldogs", "Melbourne", "Western Bulldogs", "Fremantle", "West Coast", "West Coast", "West Coast", "Adelaide", "Sydney", "North Melbourne", "Collingwood", "Hawthorn", "Collingwood", "North Melbourne", "Port Adelaide", "Western Bulldogs", "Collingwood", "North Melbourne", "St Kilda", "Sydney", "Collingwood", "Western Bulldogs", "St Kilda", "Hawthorn", "Essendon", "Western Bulldogs", "Carlton", "Collingwood", "Brisbane", "Adelaide", "Western Bulldogs", "Collingwood", "Geelong", "St Kilda", "Hawthorn", "Western Bulldogs", "Carlton", "Fremantle","Sydney", "Geelong", "Western Bulldogs", "St Kilda", "St Kilda")
fnl <- c(fnl1, fnl2)

afl.finalists <- as.factor(fnl)

teams <- levels( afl.finalists )
freq <- tabulate( afl.finalists )

drug <- factor(c("placebo", "placebo", "placebo", "anxifree", "anxifree", "anxifree", "joyzepam", "joyzepam", "joyzepam", "placebo", "placebo", "placebo", "anxifree", "anxifree", "anxifree", "joyzepam", "joyzepam", "joyzepam")) 
therapy <- factor(c(rep("no.therapy", 9), rep("CBT", 9)))
mood.gain <- c(0.5, 0.3, 0.1, 0.6, 0.4, 0.2, 1.4, 1.7, 1.3, 0.6, 0.9, 0.3, 1.1, 0.8, 1.2, 1.8, 1.3, 1.4)
clin.trial <- data.frame(drug, therapy, mood.gain)

stopifnot(exists("afl.margins"))
print(length(afl.margins))

# Shared objects for exercises in More fun with R

greeting <- "hello"

months <- c(
  "January", "February", "March", "April",
  "May", "June", "July", "August",
  "September", "October", "November", "December"
)

no.sales.this.month <- sales.by.month == 0

stock.levels <- c(
  "high", "high", "low", "out", "out", "high",
  "high", "high", "high", "high", "high", "high"
)

# Shared objects for exercises in Functions

text <- c("lIfe", "Impact")

hw <- c("hello", "world")

ng <- c("nasty", "government")

# Numeric version for the factor exercises
group.numeric <- c(1, 1, 1, 2, 2, 2, 3, 3, 3)

# Shared matrix objects for exercises in Variables

cake.1 <- c(100, 80, 0, 0, 0)
cake.2 <- c(100, 100, 90, 30, 10)

Mr <- rbind(cake.1, cake.2)

M <- matrix(
  c(cake.1, cake.2),
  nrow = 2,
  byrow = TRUE
)

cake.mat1 <- cbind(cake.1, cake.2)
cake.mat2 <- rbind(cake.1, cake.2)

# Shared data for exercises with missing values
partial <- c(10, 20, NA, 30)

# Factor for exercises in Variables
group.f <- factor(c(1,1,1,2,2,2,3,3,3))

# Dataframe for exercises in Variables

age <- c(17, 19, 21, 37, 18, 19, 47, 18, 19)
score <- c(12, 10, 11, 15, 16, 14, 25, 21, 29)

group.df <- factor(
  rep(c("group 1", "group 2", "group 3"), each = 3),
  levels = c("group 1", "group 2", "group 3")
)

gender <- factor(
  c("male", "male", "male", "other", "male",
    "female", "female", "female", "female"),
  levels = c("male", "other", "female")
)

expt <- data.frame(
  age,
  gender,
  group.f = group.df,
  score
)


# Data for chapter 7: Data handling

garden <- itng
garden$mymood <- c(2, 1, 1, 3, 2, 2, 1, 1, 2, 3)

# Fibonacci data for chapter 10
Fibonacci <- c(1, 1, 2, 3, 5, 8, 13)