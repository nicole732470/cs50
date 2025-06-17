--All you know is that the theft took place on July 28, 2024 and that it took place on Humphrey Street.
SELECT *
    FROM crime_scene_reports
    WHERE street = 'Humphrey Street'
    AND year = 2024
    AND month = 7
    AND day = 28;

-- Theft of the CS50 duck took place at 10:15am at the Humphrey Street bakery.

SELECT *
    FROM bakery_security_logs
    WHERE year = 2024
    AND month = 7
    AND day = 28;

SELECT *
    FROM interviews
    WHERE day = 28
    AND month = 7
    AND year = 2024;

-- 10:25内离开，早上去了atm，不到一分钟的电话，最早的一班飞机

SELECT *
    FROM atm_transactions
    WHERE year = 2024
    AND month = 7
    AND day = 28
    AND atm_location = 'Leggett Street'
    AND transaction_type = 'withdraw';


SELECT *
    FROM bank_accounts
    WHERE account_number IN
        (SELECT account_number
            FROM atm_transactions
            WHERE year = 2024
            AND month = 7
            AND day = 28
            AND atm_location = 'Leggett Street'
            AND transaction_type = 'withdraw');



SELECT *
    FROM people
    WHERE id IN
    (SELECT person_id
    FROM bank_accounts
    WHERE account_number IN
        (SELECT account_number
            FROM atm_transactions
            WHERE year = 2024
            AND month = 7
            AND day = 28
            AND atm_location = 'Leggett Street'
            AND transaction_type = 'withdraw'));




SELECT *
    FROM airports
    WHERE city = 'Fiftyville';

--+----+--------------+-----------------------------+------------+
--| id | abbreviation |          full_name          |    city    |
--+----+--------------+-----------------------------+------------+
--| 8  | CSF          | Fiftyville Regional Airport | Fiftyville |
--+----+--------------+-----------------------------+------------+
SELECT *
    from flights
    WHERE origin_airport_id = 8
    AND year = 2024
    AND month = 7
    AND day = 29
    ORDER BY hour ASC;



SELECT *
    FROM passengers
    WHERE flight_id = 36;



SELECT *
    FROM people
    WHERE passport_number in
        (SELECT passport_number
        FROM passengers
        WHERE flight_id = 36);
--+--------+--------+----------------+-----------------+---------------+
--|   id   |  name  |  phone_number  | passport_number | license_plate |
--+--------+--------+----------------+-----------------+---------------+
--| 395717 | Kenny  | (826) 555-1652 | 9878712108      | 30G67EN       |
--| 398010 | Sofia  | (130) 555-0289 | 1695452385      | G412CB7       |
--| 449774 | Taylor | (286) 555-6063 | 1988161715      | 1106N58       |
--| 467400 | Luca   | (389) 555-5198 | 8496433585      | 4328GD8       |
--| 560886 | Kelsey | (499) 555-9472 | 8294398571      | 0NTHK55       |
--| 651714 | Edward | (328) 555-1152 | 1540955065      | 130LD9Z       |
--| 686048 | Bruce  | (367) 555-5533 | 5773159633      | 94KL13X       |
--| 953679 | Doris  | (066) 555-9701 | 7214083635      | M51FA04       |
--+--------+--------+----------------+-----------------+---------------+

SELECT *
    FROM airports
    WHERE id = 4;
--+----+--------------+-------------------+---------------+
--| id | abbreviation |     full_name     |     city      |
--+----+--------------+-------------------+---------------+
--| 4  | LGA          | LaGuardia Airport | New York City |
--+----+--------------+-------------------+---------------+
SELECT *
    FROM phone_calls
    WHERE year = 2024
    AND month = 7
    AND day = 28
    AND duration < 60;
'
'

SELECT *
FROM(SELECT *
        FROM people
        WHERE passport_number in
             (SELECT passport_number
             FROM passengers
             WHERE flight_id = 36)
)AS P
    JOIN (
        SELECT *
            FROM bakery_security_logs
            WHERE year = 2024
            AND month = 7
            AND day = 28
)AS B
    ON P.license_plate = B.license_plate;


SELECT *
FROM
(
SELECT *
FROM(SELECT *
        FROM people
        WHERE passport_number in
             (SELECT passport_number
             FROM passengers
             WHERE flight_id = 36)
)AS P
    JOIN (
        SELECT *
            FROM bakery_security_logs
            WHERE year = 2024
            AND month = 7
            AND day = 28
)AS B
    ON P.license_plate = B.license_plate
)
AS A
JOIN(
SELECT *
    FROM phone_calls
    WHERE year = 2024
    AND month = 7
    AND day = 28
    AND duration < 60)
AS C
ON A.phone_number = C.caller;

SELECT * from people where phone_number in ('(375) 555-8161','(676) 555-6554');

