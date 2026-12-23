# Airline Overbooking Simulation ✈️

## Project Overview

This project explores how airlines use probability to manage flight bookings that exceed the available seating capacity.

Airlines sometimes sell more tickets than the number of available seats because some passengers may not show up for their flights.

This phenomenon is known as **Overbooking**.

Using the Binomial Distribution and R programming, this project investigates the probability of more passengers arriving than the available seats.

## Research Question

How can probability help airlines estimate the risk of overbooking?

## Statistical Model

- Available seats: 180
- Tickets sold: 185
- Probability of a passenger showing up: 0.95
- Number of simulated flights: 10,000

Let X denote the number of passengers who show up.

We assume:

X ~ Binomial(185, 0.95)

## Methods

1. Calculate the expected number of passengers.
2. Calculate the theoretical probability of overbooking.
3. Simulate 10,000 hypothetical flights using R.
4. Estimate the probability through simulation.
5. Visualise the distribution of passenger arrivals.

## Tools Used

- R Programming
- Binomial Distribution
- Statistical Simulation
- Data Visualisation

## Project Status

In progress.
