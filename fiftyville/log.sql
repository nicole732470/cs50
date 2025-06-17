--All you know is that the theft took place on July 28, 2024 and that it took place on Humphrey Street.
SELECT *
    FROM crime_scene_reports
    WHERE street = "Humphrey Street"
    AND year = 2024
    AND month = "July"
    AND day = 28;

