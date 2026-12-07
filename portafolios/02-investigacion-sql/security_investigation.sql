-- Camile Carrasco Soto | Google Cybersecurity | MariaDB
-- Read-only investigation of fictional lab data
USE organization;
-- 01: 19 failed after-hours logins
SELECT * FROM log_in_attempts WHERE login_time > '18:00:00' AND success = FALSE;
-- 02: 75 records
SELECT * FROM log_in_attempts WHERE login_date = '2022-05-09' OR login_date = '2022-05-08';
-- 03: 144 records outside Mexico
SELECT * FROM log_in_attempts WHERE NOT country LIKE 'MEX%';
-- 04: 7 Marketing employees
SELECT * FROM employees WHERE department = 'Marketing' AND office LIKE 'East%';
-- 05: 71 Finance and Sales employees
SELECT * FROM employees WHERE department = 'Finance' OR department = 'Sales';
-- 06: 161 employees outside IT
SELECT * FROM employees WHERE NOT department = 'Information Technology';
-- 07: zero actual SQL nulls
SELECT * FROM employees WHERE device_id IS NULL;
-- 08: 14 accounts with at least three failures
SELECT username, COUNT(*) AS failed_attempts FROM log_in_attempts WHERE success = FALSE GROUP BY username HAVING COUNT(*) >= 3 ORDER BY failed_attempts DESC;
-- 09: six country labels, 107 failures in total
SELECT country, COUNT(*) AS failed_attempts FROM log_in_attempts WHERE success = FALSE GROUP BY country ORDER BY failed_attempts DESC;
-- 10: 15 literal NULL strings
SELECT * FROM employees WHERE device_id = 'NULL';
-- 11: verify result 01
SELECT COUNT(*) AS failed_after_hours FROM log_in_attempts WHERE login_time > '18:00:00' AND success = FALSE;
