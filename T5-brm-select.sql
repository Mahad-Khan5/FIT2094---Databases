--*****PLEASE ENTER YOUR DETAILS BELOW*****
--T5-brm-select.sql

--Student ID:35718625
--Student Name: Muhammad Mahad Khan

/*
    -- Submission Declaration - must not be removed - removal will result in no marks being awarded --
    In submitting this SQL script, I confirm that this is my own work without coding assistance from Generative AI
*/

/* (a) */
-- PLEASE PLACE REQUIRED SQL SELECT STATEMENT FOR THIS PART HERE
-- ENSURE that your query is formatted and has a semicolon
-- (;) at the end of this answer

SELECT c.cust_no AS "CUST_NO",
       CASE
           WHEN c.cust_bname IS NOT NULL THEN
               c.cust_bname
           ELSE
               TRIM(c.cust_gname || ' ' || c.cust_fname)
       END AS "CUSTOMER_NAME",
       COUNT(q.quote_no) AS "NUM_QUOTES",
       TRIM(TO_CHAR(AVG(q.quote_cost), '$999,999.00')) AS "AVG_QUOTED_COST"
FROM customer c
     JOIN quote q
       ON c.cust_no = q.cust_no
GROUP BY c.cust_no,
         CASE
             WHEN c.cust_bname IS NOT NULL THEN
                 c.cust_bname
             ELSE
                 TRIM(c.cust_gname || ' ' || c.cust_fname)
         END
HAVING COUNT(q.quote_no) > 1
   AND AVG(q.quote_cost) > (
       SELECT AVG(quote_cost)
       FROM quote
   )
ORDER BY AVG(q.quote_cost) DESC,
         c.cust_no;



/* (b) */
-- PLEASE PLACE REQUIRED SQL SELECT STATEMENT FOR THIS PART HERE
-- ENSURE that your query is formatted and has a semicolon
-- (;) at the end of this answer

SELECT e.emp_no AS "EMP_NO",
       TRIM(e.emp_gname || ' ' || e.emp_fname) AS "EMP_NAME",
       CASE e.emp_role
           WHEN 'B' THEN 'Manager'
           WHEN 'T' THEN 'Truck Dispatcher'
           WHEN 'M' THEN 'Mechanic'
           WHEN 'D' THEN 'Driver'
       END AS "EMP_ROLE_FULL",
       NVL(TRIM(m.emp_gname || ' ' || m.emp_fname), 'No Manager') AS "MANAGER_NAME",
       CASE
           WHEN e.emp_role = 'T' THEN
               TO_CHAR(COUNT(j.job_no))
           ELSE
               NULL
       END AS "JOBS_DISPATCHED"
FROM employee e
     LEFT JOIN employee m
       ON e.emp_no_manager = m.emp_no
     LEFT JOIN job j
       ON e.emp_no = j.sched_emp_no
GROUP BY e.emp_no,
         TRIM(e.emp_gname || ' ' || e.emp_fname),
         e.emp_role,
         NVL(TRIM(m.emp_gname || ' ' || m.emp_fname), 'No Manager')
ORDER BY e.emp_no;


/* (c) */
-- PLEASE PLACE REQUIRED SQL SELECT STATEMENT FOR THIS PART HERE
-- ENSURE that your query is formatted and has a semicolon
-- (;) at the end of this answer

SELECT co.truck_vin AS "TRUCK_VIN",
       tr.truck_rego AS "TRUCK_REGO",
       co.trailer_code AS "TRAILER_CODE",
       LPAD(TO_CHAR(tl.trailer_purchase_cost, '$999,999,990.00'), 21) AS "TRAILER_PURCHASE_COST",
       COUNT(j.job_no) AS "NUM_JOBS",
       CASE
           WHEN COUNT(j.job_no) = 0 THEN
               LPAD('No jobs', 17)
           ELSE
               LPAD(TRIM(TO_CHAR(SUM(q.quote_cost), '$9,999,990.00')), 17)
       END AS "TOTAL_QUOTED_COST",
       CASE
           WHEN COUNT(j.job_no) = 0 THEN
               'Never Used'
           WHEN COUNT(j.job_no) > (
               SELECT AVG(jc)
               FROM (
                   SELECT COUNT(*) jc
                   FROM job
                   GROUP BY truck_vin,
                            trailer_code
               )
           ) THEN
               'High Use'
           ELSE
               'Standard Use'
       END AS "USAGE"
FROM combination co
     JOIN truck tr
       ON co.truck_vin = tr.truck_vin
     JOIN trailer tl
       ON co.trailer_code = tl.trailer_code
     LEFT JOIN job j
       ON co.truck_vin = j.truck_vin
      AND co.trailer_code = j.trailer_code
     LEFT JOIN quote q
       ON j.quote_no = q.quote_no
GROUP BY co.truck_vin,
         tr.truck_rego,
         co.trailer_code,
         tl.trailer_purchase_cost
ORDER BY COUNT(j.job_no) DESC,
         co.truck_vin,
         co.trailer_code;

