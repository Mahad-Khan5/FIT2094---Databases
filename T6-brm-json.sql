/*****PLEASE ENTER YOUR DETAILS BELOW*****/
--T6-brm-json.sql

--Student ID: 35718625
--Student Name: Muhammad Mahad Khan

/*
    -- Submission Declaration - must not be removed - removal will result in no marks being awarded --
    In submitting this SQL script, I confirm that this is my own work without coding assistance from Generative AI
*/

SET PAGESIZE 100
SET WRAP OFF
SET HEADING OFF

SELECT JSON_OBJECT(
           '_id' VALUE c.cust_no,
           'customer_name' VALUE TRIM(NVL(c.cust_gname, '') || ' ' || NVL(c.cust_fname, '')),
           'customer_business' VALUE NVL(c.cust_bname, '-'),
           'customer_address' VALUE c.cust_street || ', ' || c.cust_town || ', ' || c.cust_pcode,
           'customer_phone' VALUE c.cust_contact_no,
           'customer_stats' VALUE JSON_OBJECT(
               'number_of_quotes' VALUE COUNT(q.quote_no),
               'number_of_jobs' VALUE COUNT(j.job_no),
               'total_paid_jobcost' VALUE CASE
                   WHEN SUM(CASE
                                WHEN j.job_payment_made = 'Y' THEN NVL(j.job_cost, q.quote_cost)
                                ELSE 0
                            END) = 0 THEN '-'
                   ELSE TRIM(TO_CHAR(SUM(CASE
                                             WHEN j.job_payment_made = 'Y' THEN NVL(j.job_cost, q.quote_cost)
                                             ELSE 0
                                         END), '$999,999,990.00'))
               END,
               'total_unpaid_jobcost' VALUE CASE
                   WHEN SUM(CASE
                                WHEN j.job_payment_made = 'N' THEN NVL(j.job_cost, q.quote_cost)
                                ELSE 0
                            END) = 0 THEN '-'
                   ELSE TRIM(TO_CHAR(SUM(CASE
                                             WHEN j.job_payment_made = 'N' THEN NVL(j.job_cost, q.quote_cost)
                                             ELSE 0
                                         END), '$999,999,990.00'))
               END
           ),
           'quotes' VALUE JSON_ARRAYAGG(
               JSON_OBJECT(
                   'quote_no' VALUE q.quote_no,
                   'quote_prepared_on' VALUE TO_CHAR(q.quote_prepared_date, 'dd-Mon-yyyy'),
                   'preferred_start_date' VALUE TO_CHAR(q.quote_pref_start_date, 'dd-Mon-yyyy'),
                   'start_location' VALUE q.quote_start_location,
                   'end_location' VALUE q.quote_end_location,
                   'quote_cost' VALUE TRIM(TO_CHAR(q.quote_cost, '$999,999,990.00')),
                   'assigned_to_job' VALUE q.quote_job_assigned,
                   'job_cost' VALUE CASE
                       WHEN j.job_no IS NULL THEN '-'
                       ELSE TRIM(TO_CHAR(NVL(j.job_cost, q.quote_cost), '$999,999,990.00'))
                   END
               )
               ORDER BY q.quote_no
           )
           RETURNING CLOB
       )
FROM customer c
     JOIN quote q
       ON c.cust_no = q.cust_no
     LEFT JOIN job j
       ON q.quote_no = j.quote_no
GROUP BY c.cust_no,
         TRIM(NVL(c.cust_gname, '') || ' ' || NVL(c.cust_fname, '')),
         NVL(c.cust_bname, '-'),
         c.cust_street || ', ' || c.cust_town || ', ' || c.cust_pcode,
         c.cust_contact_no
ORDER BY c.cust_no;

