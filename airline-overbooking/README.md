# ✈️ Airline Overbooking Simulation

### A Real-World Application of the Binomial Distribution Using R

**Created by: Stats With Aaheli**

---

## 1. Project Overview

Have you ever wondered why airlines sometimes sell more tickets than the actual number of seats available on an aircraft?

This practice is known as **Overbooking**.

Airlines use passenger arrival patterns and historical booking data to estimate how many ticketed passengers will actually show up for a flight.

This project explores the statistical reasoning behind overbooking using the **Binomial Distribution** and R programming.

## 2. Research Question

How can probability help airlines estimate the risk of more passengers arriving than the available seating capacity?

## 3. Problem Statement

Consider an airline with:

- Available seats: 180
- Tickets sold: 185
- Probability of a passenger showing up: 0.95

We want to investigate the probability that more than 180 passengers arrive.

## 4. Statistical Methodology

Let X represent the number of passengers who show up.

Assuming independent passenger arrivals with the same probability of showing up:

X ~ Binomial(n = 185, p = 0.95)

### Expected Number of Passengers

E(X) = np

= 185 × 0.95

= 175.75

### Probability of Overbooking

Overbooking occurs when more than 180 passengers arrive.

P(X > 180) = 1 - P(X ≤ 180)

Using the Binomial Distribution, we calculate this probability in R using `pbinom()`.

## 5. Simulation Using R

To understand how the model behaves in practice, we simulate 10,000 hypothetical flights using:

- `rbinom()` to generate passenger arrivals.
- `pbinom()` to calculate theoretical probability.
- `mean()` to estimate probability from simulated outcomes.
- `hist()` to visualise passenger arrivals.

A random seed of 123 is used to make the simulation reproducible.

## 6. Results

### Theoretical Results

- Expected passengers: 175.75
- Probability of overbooking: 0.04325728
- Probability in percentage: 4.325728%

### Simulation Results

- Total simulated flights: 10,000
- Overbooked flights: 439
- Simulated probability: 0.0439
- Simulated percentage: 4.39%

### Comparison

The theoretical probability is approximately 4.33%, while the simulated probability is 4.39%.

The small difference occurs because simulation is based on randomly generated outcomes.

## 7. Visualisation

The histogram illustrates the distribution of passengers arriving across 10,000 simulated flights.

The red dashed vertical line represents the aircraft's seating capacity of 180 passengers.

Flights with passenger arrivals beyond this line represent overbooking situations.

![Airline Overbooking Histogram](plots/overbooking_histogram.png)

## 8. Conclusion

This project demonstrates how the Binomial Distribution can be applied to a real-world airline overbooking scenario.

Although the expected number of passengers is approximately 176, the actual number of passengers arriving can vary from flight to flight.

The theoretical calculation estimates a 4.33% probability of overbooking, while the simulation produces an estimate of 4.39%.

The close agreement between these results demonstrates how simulation can help us understand and investigate theoretical probability models.

**Statistics does not tell us exactly what will happen. It helps us understand what could happen and how likely it is.**

---

## 9. Limitations

This is a simplified statistical model based on the following assumptions:

- Each passenger has the same probability of showing up.
- Passenger arrivals are independent.
- The probability of showing up is fixed at 95%.

Real airline revenue-management systems use more complex forecasting models and additional operational information.

## 10. Tools and Technologies

- R Programming
- Binomial Distribution
- Probability Theory
- Monte Carlo Simulation
- Data Visualisation

---

**Project by Stats With Aaheli**  
*Making Statistics understandable through real-world applications.*