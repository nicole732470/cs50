--All you know is that the theft took place on July 28, 2024 and that it took place on Humphrey Street.
SELECT *
    FROM crime_scene_reports
    WHERE street = 'Humphrey Street'
    AND year = 2024
    AND month = 7
    AND day = 28;

-- Theft of the CS50 duck took place at 10:15am at the Humphrey Street bakery.
-- Interviews were conducted today with three witnesses who were present at the time
-- – each of their interview transcripts mentions the bakery.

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

--| id  |  name   | year | month | day |                                                                                                                                                     transcript                                                                                                                                                      |
--+-----+---------+------+-------+-----+---------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------+
--| 158 | Jose    | 2024 | 7     | 28  | “Ah,” said he, “I forgot that I had not seen you for some weeks. It is a little souvenir from the King of Bohemia in return for my assistance in the case of the Irene Adler papers.”                                                                                                                               |
--| 159 | Eugene  | 2024 | 7     | 28  | “I suppose,” said Holmes, “that when Mr. Windibank came back from France he was very annoyed at your having gone to the ball.”                                                                                                                                                                                      |
--| 160 | Barbara | 2024 | 7     | 28  | “You had my note?” he asked with a deep harsh voice and a strongly marked German accent. “I told you that I would call.” He looked from one to the other of us, as if uncertain which to address.                                                                                                                   |
--| 161 | Ruth    | 2024 | 7     | 28  |
-- Sometime within ten minutes of the theft, I saw the thief get into a car in the bakery parking lot and drive away.
-- If you have security footage from the bakery parking lot, you might want to look for cars that left the parking lot in that time frame.                                                          |
--| 162 | Eugene  | 2024 | 7     | 28  |
-- I don't know the thief's name, but it was someone I recognized.
-- Earlier this morning, before I arrived at Emma's bakery, I was walking by the ATM on Leggett Street and saw the thief there withdrawing some money.                                                                                                 |

SELECT *
    FROM atm_transactions
    WHERE year = 2024
    AND month = 7
    AND day = 28
    AND atm_location = 'Leggett Street'
    AND transaction_type = 'withdraw';
--| id  | account_number | year | month | day |  atm_location  | transaction_type | amount |
--+-----+----------------+------+-------+-----+----------------+------------------+--------+
--| 246 | 28500762       | 2024 | 7     | 28  | Leggett Street | withdraw         | 48     |
--| 264 | 28296815       | 2024 | 7     | 28  | Leggett Street | withdraw         | 20     |
--| 266 | 76054385       | 2024 | 7     | 28  | Leggett Street | withdraw         | 60     |
--| 267 | 49610011       | 2024 | 7     | 28  | Leggett Street | withdraw         | 50     |
--| 269 | 16153065       | 2024 | 7     | 28  | Leggett Street | withdraw         | 80     |
--| 288 | 25506511       | 2024 | 7     | 28  | Leggett Street | withdraw         | 20     |
--| 313 | 81061156       | 2024 | 7     | 28  | Leggett Street | withdraw         | 30     |
--| 336 | 26013199       | 2024 | 7     | 28  | Leggett Street | withdraw         | 35     |
--+-----+----------------+------+-------+-----+----------------+------------------+--------+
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

--+----------------+-----------+---------------+
--| account_number | person_id | creation_year |
--+----------------+-----------+---------------+
--| 49610011       | 686048    | 2010          |
--| 26013199       | 514354    | 2012          |
--| 16153065       | 458378    | 2012          |
--| 28296815       | 395717    | 2014          |
--| 25506511       | 396669    | 2014          |
--| 28500762       | 467400    | 2014          |
--| 76054385       | 449774    | 2015          |
--| 81061156       | 438727    | 2018          |
--+----------------+-----------+---------------+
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

--+--------+---------+----------------+-----------------+---------------+
--|   id   |  name   |  phone_number  | passport_number | license_plate |
--+--------+---------+----------------+-----------------+---------------+
--| 395717 | Kenny   | (826) 555-1652 | 9878712108      | 30G67EN       |
--| 396669 | Iman    | (829) 555-5269 | 7049073643      | L93JTIZ       |
--| 438727 | Benista | (338) 555-6650 | 9586786673      | 8X428L0       |
--| 449774 | Taylor  | (286) 555-6063 | 1988161715      | 1106N58       |
--| 458378 | Brooke  | (122) 555-4581 | 4408372428      | QX4YZN3       |
--| 467400 | Luca    | (389) 555-5198 | 8496433585      | 4328GD8       |
--| 514354 | Diana   | (770) 555-1861 | 3592750733      | 322W7JE       |
--| 686048 | Bruce   | (367) 555-5533 | 5773159633      | 94KL13X       |
--+--------+---------+----------------+-----------------+---------------+

--| 163 | Raymond | 2024 | 7     | 28  | As the thief was leaving the bakery,
--they called someone who talked to them for less than a minute.
--In the call, I heard the thief say that they were planning to take the earliest flight out of Fiftyville tomorrow.
--The thief then asked the person on the other end of the phone to purchase the flight ticket. |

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

--| id | origin_airport_id | destination_airport_id | year | month | day | hour | minute |
--+----+-------------------+------------------------+------+-------+-----+------+--------+
--| 36 | 8                 | 4                      | 2024 | 7     | 29  | 8    | 20     |
--| 43 | 8                 | 1                      | 2024 | 7     | 29  | 9    | 30     |
--| 23 | 8                 | 11                     | 2024 | 7     | 29  | 12   | 15     |
--| 53 | 8                 | 9                      | 2024 | 7     | 29  | 15   | 20     |
--| 18 | 8                 | 6                      | 2024 | 7     | 29  | 16   | 0      |
--+----+-------------------+------------------------+------+-------+-----+------+--------+
SELECT *
    FROM passengers
    WHERE flight_id = 36;
--+-----------+-----------------+------+
--| flight_id | passport_number | seat |
--+-----------+-----------------+------+
--| 36        | 7214083635      | 2A   |
--| 36        | 1695452385      | 3B   |
--| 36        | 5773159633      | 4A   |
--| 36        | 1540955065      | 5C   |
--| 36        | 8294398571      | 6C   |
--| 36        | 1988161715      | 6D   |
--| 36        | 9878712108      | 7A   |
--| 36        | 8496433585      | 7B   |
--+-----------+-----------------+------+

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
--+-----+----------------+----------------+------+-------+-----+----------+
--| id  |     caller     |    receiver    | year | month | day | duration |
--+-----+----------------+----------------+------+-------+-----+----------+
--| 221 | (130) 555-0289 | (996) 555-8899 | 2024 | 7     | 28  | 51       |
--| 224 | (499) 555-9472 | (892) 555-8872 | 2024 | 7     | 28  | 36       |
--| 233 | (367) 555-5533 | (375) 555-8161 | 2024 | 7     | 28  | 45       |
--| 251 | (499) 555-9472 | (717) 555-1342 | 2024 | 7     | 28  | 50       |
--| 254 | (286) 555-6063 | (676) 555-6554 | 2024 | 7     | 28  | 43       |
--| 255 | (770) 555-1861 | (725) 555-3243 | 2024 | 7     | 28  | 49       |
--| 261 | (031) 555-6622 | (910) 555-3251 | 2024 | 7     | 28  | 38       |
--| 279 | (826) 555-1652 | (066) 555-9701 | 2024 | 7     | 28  | 55       |
--| 281 | (338) 555-6650 | (704) 555-2131 | 2024 | 7     | 28  | 54       |
--+-----+----------------+----------------+------+-------+-----+----------+


--| 191 | Lily    | 2024 | 7     | 28  | Our neighboring courthouse has a very annoying rooster that crows loudly at 6am every day. My sons Robert and Patrick took the rooster to a city far, far away, so it may never bother us again. My sons have successfully arrived in Paris.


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
--+--------+--------+----------------+-----------------+---------------+-----+------+-------+-----+------+--------+----------+---------------+
--|   id   |  name  |  phone_number  | passport_number | license_plate | id  | year | month | day | hour | minute | activity | license_plate |
--+--------+--------+----------------+-----------------+---------------+-----+------+-------+-----+------+--------+----------+---------------+
--| 686048 | Bruce  | (367) 555-5533 | 5773159633      | 94KL13X       | 232 | 2024 | 7     | 28  | 8    | 23     | entrance | 94KL13X       |
--| 449774 | Taylor | (286) 555-6063 | 1988161715      | 1106N58       | 237 | 2024 | 7     | 28  | 8    | 34     | entrance | 1106N58       |
--| 560886 | Kelsey | (499) 555-9472 | 8294398571      | 0NTHK55       | 243 | 2024 | 7     | 28  | 8    | 42     | entrance | 0NTHK55       |
--| 467400 | Luca   | (389) 555-5198 | 8496433585      | 4328GD8       | 254 | 2024 | 7     | 28  | 9    | 14     | entrance | 4328GD8       |
--| 398010 | Sofia  | (130) 555-0289 | 1695452385      | G412CB7       | 257 | 2024 | 7     | 28  | 9    | 28     | entrance | G412CB7       |
--| 686048 | Bruce  | (367) 555-5533 | 5773159633      | 94KL13X       | 261 | 2024 | 7     | 28  | 10   | 18     | exit     | 94KL13X       |
--| 467400 | Luca   | (389) 555-5198 | 8496433585      | 4328GD8       | 263 | 2024 | 7     | 28  | 10   | 19     | exit     | 4328GD8       |
--| 398010 | Sofia  | (130) 555-0289 | 1695452385      | G412CB7       | 264 | 2024 | 7     | 28  | 10   | 20     | exit     | G412CB7       |
--| 560886 | Kelsey | (499) 555-9472 | 8294398571      | 0NTHK55       | 267 | 2024 | 7     | 28  | 10   | 23     | exit     | 0NTHK55       |
--| 449774 | Taylor | (286) 555-6063 | 1988161715      | 1106N58       | 268 | 2024 | 7     | 28  | 10   | 35     | exit     | 1106N58       |
--+--------+--------+----------------+-----------------+---------------+-----+------+-------+-----+------+--------+----------+---------------+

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

--+--------+--------+----------------+-----------------+---------------+------+------+-------+-----+------+--------+----------+-----------------+-----+----------------+----------------+------+-------+-----+----------+
--|   id   |  name  |  phone_number  | passport_number | license_plate | id:1 | year | month | day | hour | minute | activity | license_plate:1 | id  |     caller     |    receiver    | year | month | day | duration |
--+--------+--------+----------------+-----------------+---------------+------+------+-------+-----+------+--------+----------+-----------------+-----+----------------+----------------+------+-------+-----+----------+
--| 686048 | Bruce  | (367) 555-5533 | 5773159633      | 94KL13X       | 232  | 2024 | 7     | 28  | 8    | 23     | entrance | 94KL13X         | 233 | (367) 555-5533 | (375) 555-8161 | 2024 | 7     | 28  | 45       |
--| 449774 | Taylor | (286) 555-6063 | 1988161715      | 1106N58       | 237  | 2024 | 7     | 28  | 8    | 34     | entrance | 1106N58         | 254 | (286) 555-6063 | (676) 555-6554 | 2024 | 7     | 28  | 43       |
--| 560886 | Kelsey | (499) 555-9472 | 8294398571      | 0NTHK55       | 243  | 2024 | 7     | 28  | 8    | 42     | entrance | 0NTHK55         | 251 | (499) 555-9472 | (717) 555-1342 | 2024 | 7     | 28  | 50       |
--| 560886 | Kelsey | (499) 555-9472 | 8294398571      | 0NTHK55       | 243  | 2024 | 7     | 28  | 8    | 42     | entrance | 0NTHK55         | 224 | (499) 555-9472 | (892) 555-8872 | 2024 | 7     | 28  | 36       |
--| 398010 | Sofia  | (130) 555-0289 | 1695452385      | G412CB7       | 257  | 2024 | 7     | 28  | 9    | 28     | entrance | G412CB7         | 221 | (130) 555-0289 | (996) 555-8899 | 2024 | 7     | 28  | 51       |
--| 686048 | Bruce  | (367) 555-5533 | 5773159633      | 94KL13X       | 261  | 2024 | 7     | 28  | 10   | 18     | exit     | 94KL13X         | 233 | (367) 555-5533 | (375) 555-8161 | 2024 | 7     | 28  | 45       |
--| 398010 | Sofia  | (130) 555-0289 | 1695452385      | G412CB7       | 264  | 2024 | 7     | 28  | 10   | 20     | exit     | G412CB7         | 221 | (130) 555-0289 | (996) 555-8899 | 2024 | 7     | 28  | 51       |
--| 560886 | Kelsey | (499) 555-9472 | 8294398571      | 0NTHK55       | 267  | 2024 | 7     | 28  | 10   | 23     | exit     | 0NTHK55         | 251 | (499) 555-9472 | (717) 555-1342 | 2024 | 7     | 28  | 50       |
--| 560886 | Kelsey | (499) 555-9472 | 8294398571      | 0NTHK55       | 267  | 2024 | 7     | 28  | 10   | 23     | exit     | 0NTHK55         | 224 | (499) 555-9472 | (892) 555-8872 | 2024 | 7     | 28  | 36       |
--| 449774 | Taylor | (286) 555-6063 | 1988161715      | 1106N58       | 268  | 2024 | 7     | 28  | 10   | 35     | exit     | 1106N58         | 254 | (286) 555-6063 | (676) 555-6554 | 2024 | 7     | 28  | 43       |
--+--------+--------+----------------+-----------------+---------------+------+------+-------+-----+------+--------+----------+-----------------+-----+----------------+----------------+------+-------+-----+----------+

--+--------+---------+----------------+-----------------+---------------+
--|   id   |  name   |  phone_number  | passport_number | license_plate |
--+--------+---------+----------------+-----------------+---------------+
--| 395717 | Kenny   | (826) 555-1652 | 9878712108      | 30G67EN       |
--| 396669 | Iman    | (829) 555-5269 | 7049073643      | L93JTIZ       |
--| 438727 | Benista | (338) 555-6650 | 9586786673      | 8X428L0       |
--| 449774 | Taylor  | (286) 555-6063 | 1988161715      | 1106N58       |
--| 458378 | Brooke  | (122) 555-4581 | 4408372428      | QX4YZN3       |
--| 467400 | Luca    | (389) 555-5198 | 8496433585      | 4328GD8       |
--| 514354 | Diana   | (770) 555-1861 | 3592750733      | 322W7JE       |
--| 686048 | Bruce   | (367) 555-5533 | 5773159633      | 94KL13X       |
--+--------+---------+----------------+-----------------+---------------+

SELECT * from people where phone_number in ('(375) 555-8161','(676) 555-6554');

