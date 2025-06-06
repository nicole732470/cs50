from cs50 import get_float

while True:
    dollars = get_float("Change: ")
    if dollars > 0:
        break

cents = round (dollars * 100)
total = 0

quarters = cents // 25
cents = cents - 25 * quarters

dimes = cents // 10
cents = cents - 10 * dimes

nickels = cents // 5
cents = cents - 5 * nickels

pennies = cents // 1
cents = cents - 1 * pennies

total = quarters + dimes + nickels + pennies
print(total)
