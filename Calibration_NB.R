library(CORElearn)
# generate data set separately for training the model, 
#calibration of probabilities and testing
train <-classDataGen(noInst=600000)
cal <-classDataGen(noInst=120000)
test <- classDataGen(noInst=300000)


library(R6)
library(superml)
# fitting the model
modelNB <- CoreModel(class~., train, model="bayes")

# prediction 
predCal <- predict(modelNB, cal)
predTest <- predict(modelNB, test )


# calibrate for a chosen class1 and method
class1<-1
calibration <- calibrate(cal$class, predCal$prob[,class1], class1=class1, 
                         method="isoReg",noBins = 19,assumeProbabilities=TRUE)
reliabilityPlot(predCal$prob[,class1], cal$class, titleText="", boxing="equipotent", 
                noBins=19, classValue = 1, printWeight=FALSE) 

# apply the calibration to the testing set
calibratedProbs <- applyCalibration(predTest$prob[,class1], calibration)
reliabilityPlot(calibratedProbs,test$class , titleText="", boxing="equipotent", 
                noBins=19, classValue = 1, printWeight=FALSE) 


# label encoding to calculate the Brier Score
library(scoring)

cal_class_copy<-cal$class
# create a label encoder object
encoder = LabelEncoder$new()

# fitting the data over the x vector
encoder$fit(cal_class_copy)

# transforming the data
cal_class_copy = encoder$fit_transform(cal_class_copy)

uncalibration_data <- data.frame(class = cal_class_copy, prob = predCal$prob[,class1])




# calculate Brier Score for uncalibrated model
brier_uncalibrate<-brierscore(class~prob, data = uncalibration_data, group = NULL, decomp = FALSE, bounds = NULL,
           reverse = FALSE, wt = NULL, decompControl = list())
mean(brier_uncalibrate)

library(ggplot2)
library(caret)
library(lattice)
test_class_copy = test$class
predTest$class<-factor(predTest$class)
test$class<-factor(test$class)
confusionMatrix(predTest$class, test$class)


# create a label encoder object
encoder = LabelEncoder$new()

# fitting the data over the x vector
encoder$fit(test_class_copy)

# transforming the data
test_class_copy = encoder$fit_transform(test_class_copy)
calibration_data <- data.frame(class = test_class_copy, prob =calibratedProbs)

# calculate Brier Score for calibrated data
y<-brierscore(class~prob, data = calibration_data, group = NULL, decomp = FALSE, bounds = NULL,
              reverse = FALSE, wt = NULL, decompControl = list())
mean(y)

# Convert the calibrated probabilities to predicted classes
calibrated_class <- ifelse(calibratedProbs > 0.5, 1,2)
calibrated_class<-factor(calibrated_class)

# calculate performance
confusionMatrix(calibrated_class, test$class)
confusionMatrix(predTest$class, test$class)


# calculate AUC
library(pROC)

# uncalibrated model
roc_object <- roc( test$class, predTest$probabilities[,class1])
auc(roc_object)

# calibrated model
roc_object <- roc( test$class, calibratedProbs)
auc(roc_object)






