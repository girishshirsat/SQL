DROP TABLE IF EXISTS q5_users;
CREATE TABLE q5_users (user_id INT PRIMARY KEY, name VARCHAR(30), email VARCHAR(50), created_at TIMESTAMP);
INSERT INTO q5_users VALUES
(1,'Amit','amit@mail.com','2026-01-10 09:00:00'),
(2,'Amit K','Amit@mail.com','2026-03-15 10:00:00'),
(3,'Bina','bina@mail.com','2026-02-01 11:00:00'),
(4,'Chetan','chetan@mail.com','2026-02-05 08:00:00'),
(5,'Chetan P','chetan@mail.com','2026-05-05 08:00:00'),
(6,'Chetan Patil','chetan@mail.com','2026-04-01 12:00:00'),
(7,'Divya','divya@mail.com','2026-06-01 14:00:00'),
(8,'Divya S','divya@mail.com','2026-06-01 14:00:00');

SELECT * FROM q5_users;


-- =====================================================================
-- Q5. Find duplicate emails and keep only the latest record.
-- Watch for: upper/lower case, two records with the same timestamp.
-- =====================================================================

-- 1. Delete the older duplicates permanently
WITH rnk AS (
    SELECT 
        user_id,
        ROW_NUMBER() OVER (
            PARTITION BY LOWER(email) 
            ORDER BY created_at DESC, user_id DESC
        ) AS R_NO
    FROM q5_users
)
DELETE FROM q5_users
WHERE user_id IN (
    SELECT user_id 
    FROM rnk 
    WHERE R_NO > 1
);

-- 2. View the kept records from the cleaned table
SELECT user_id, name, email, created_at
FROM q5_users
ORDER BY user_id;