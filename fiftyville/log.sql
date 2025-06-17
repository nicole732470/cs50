--All you know is that the theft took place on July 28, 2024 and that it took place on Humphrey Street.
SELECT *
    FROM crime_scene_reports
    WHERE street = 'Humphrey Street'
    AND year = 2024
    AND month = 7
    AND day = 28;

-- Theft of the CS50 duck took place at 10:15am at the Humphrey Street bakery.
-- Interviews were conducted today with three witnesses who were present at the time – each of their interview transcripts mentions the bakery.

SELECT *
    FROM interviews
    WHERE day = 28
    AND month = 7
    AND year = 2024；

SELECT *
    FROM bakery_security_logs
    WHERE day = 28
    AND month = 7
    AND year = 2024
    AND activity = 'exit'
    AND hour >= 10
    AND minute >= 15;

