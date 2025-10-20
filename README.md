# Properties and Benefits of Calibrated Classifiers



---

## Project Overview
This project investigates the **importance of calibration in classification models** and analyzes the **statistical properties and benefits** that arise from properly calibrated classifiers.  
The work focuses on theoretical foundations, analytical proofs, and experimental validation using artificially generated datasets.

---

## Objectives
The main objectives of the project are:
1. To explain why calibration is essential to obtain **reliable estimates** of true class membership probabilities.  
2. To demonstrate that calibration **does not degrade classification performance** and can improve accuracy.  
3. To analyze how **threshold optimization** minimizes classification error after calibration.  
4. To study relationships among **Bayes error**, **bias**, **refinement**, and **Brier score**.  

---

## Theoretical Framework
The project is grounded in **Bayesian decision theory** and **probability calibration** concepts.  
Key notions and definitions include:

- **Set of Classes (C)** and corresponding feature vector **X**.  
- **Posterior probability** \( p(C|X) \) and its estimate \( \hat{p}(C|X) \).  
- **MAP (Maximum A Posteriori) rule** and **Bayes optimal decision rule**.  
- **Bayes error**, representing the minimum achievable probability of misclassification.  
- **Brier Score (BS)** as a measure of both calibration and refinement of probabilistic predictions.  

The **Brier Score decomposition** highlights:
- **Calibration term:** how close predicted probabilities are to true frequencies.  
- **Refinement term:** how well predictions distinguish between classes.  

A predictor must be both **well-calibrated** and **refined** to minimize the Brier Score.

---

## Relationships Studied
The project explores several theoretical relationships:
- **Bias and Calibration:** an unbiased classifier is also well-calibrated.  
- **Bayes Error and Refinement:** upper and lower bounds of Bayes error are related to the refinement component.  
- **Threshold Optimization:** finding the optimal probabilistic threshold α that minimizes classification error.  

The study also links **calibration** with **ROC curve analysis**, showing that:
- ROC-based methods for threshold selection yield equivalent results to calibration-based methods.  
- The optimal threshold (α = 0.5) is valid for well-calibrated classifiers when the calibration map crosses 0.5 only once.

---

## Calibration Process
The **calibration process** aims to map predicted probabilities \( \hat{p}(C|X) \) closer to the true posterior \( p(C|X) \).  
The steps include:
1. Evaluation of the Bayes error bound.  
2. Verification that calibration preserves or improves classifier performance.  
3. Computation of probability thresholds to minimize classification error.  

---

## Experimental Design
To validate the theoretical results, the team performed controlled experiments using **synthetic datasets**.

### Data Generation
- Artificial datasets with varying **dimensionalities** were created.  
- The **training**, **validation**, and **test** sets followed fixed proportions:  
  - Validation: 15–20% of the training set size.  
  - Test: 50% of the training set size.  

### Classifiers Used
- **Naive Bayes**  
- **Decision Tree**

### Calibration Algorithm
- **Isotonic Regression** was used for probability calibration.  
- The **optimal number of bins** was determined using **Sturges' rule**:  
  \[
  \text{Number of bins} = \log_2(n) + 1
  \]
- The **decision threshold α** was explored across 100 possible values to determine the optimal cutoff.

### Model Evaluation
- Pre-calibration and post-calibration results were compared through **Reliability Plots**, illustrating how predicted probabilities align with empirical frequencies.  
- Metrics such as the **Brier Score**, **Accuracy**, and **AUC** were used to assess calibration quality (without reporting specific values).

---



## Summary of Workflow
1. Generate artificial datasets with controlled dimensions.  
2. Train baseline classifiers (Naive Bayes, Decision Tree).  
3. Evaluate uncalibrated model outputs.  
4. Apply isotonic regression for calibration.  
5. Optimize thresholds using Sturges’ rule and validation testing.  
6. Compare calibrated and uncalibrated models using reliability analysis.




