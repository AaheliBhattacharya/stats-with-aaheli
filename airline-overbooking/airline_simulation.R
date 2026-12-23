
# ==========================================
# STATS WITH AAHELI
# Project: Airline Overbooking Simulation
# Application of Binomial Distribution
# ==========================================

# 1. Define the problem

seats <- 180
tickets <- 185
p <- 0.95

# 2. Calculate expected passengers

expected_passengers <- tickets * p

cat("Expected number of passengers:",
    expected_passengers, "\n")

# 3. Calculate theoretical probability

theoretical_prob <- pbinom(
  seats,
  size = tickets,
  prob = p,
  lower.tail = FALSE
)

cat("Theoretical probability of overbooking:",
    theoretical_prob, "\n")

cat("Theoretical probability in percentage:",
    theoretical_prob * 100, "%\n")

# 4. Simulate 10,000 hypothetical flights

set.seed(123)

simulated_flights <- rbinom(
  10000,
  size = tickets,
  prob = p
)

# 5. Identify overbooked flights

overbooked <- simulated_flights > seats

number_overbooked <- sum(overbooked)

cat("Number of overbooked flights:",
    number_overbooked, "\n")

# 6. Calculate simulated probability

simulation_prob <- mean(overbooked)

cat("Simulated probability:",
    simulation_prob, "\n")

cat("Simulated probability in percentage:",
    simulation_prob * 100, "%\n")

# 7. Plot the passenger distribution

hist(
  simulated_flights,
  breaks = seq(154.5, 191.5, by = 1),
  main = "Airline Passenger Simulation",
  xlab = "Number of Passengers Arriving",
  ylab = "Frequency",
  col = "pink",
  border = "white"
)

abline(
  v = seats,
  col = "red",
  lwd = 2,
  lty = 2
)

legend(
  "topright",
  legend = "Available Seats = 180",
  col = "red",
  lty = 2,
  lwd = 2
)
