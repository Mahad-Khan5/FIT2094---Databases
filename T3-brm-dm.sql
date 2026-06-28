--*****PLEASE ENTER YOUR DETAILS BELOW*****
--T3-brm-dm.sql

--Student ID: 35718625
--Student Name: Muhammad Mahad Khan

/*
    -- Submission Declaration - must not be removed - removal will result in no marks being awarded --
    In submitting this SQL script, I confirm that this is my own work without coding assistance from Generative AI
*/

--3(a)
-- Create the three required sequences for new numeric primary keys from Task 3 onwards.

DROP SEQUENCE employee_seq;
DROP SEQUENCE quote_seq;
DROP SEQUENCE job_seq;

CREATE SEQUENCE employee_seq
    START WITH 300
    INCREMENT BY 5;

CREATE SEQUENCE quote_seq
    START WITH 300
    INCREMENT BY 5;

CREATE SEQUENCE job_seq
    START WITH 300
    INCREMENT BY 5;

--3(b)
-- Insert the new truck dispatcher Aurello Brown.
-- The manager is found using a subquery instead of a hardcoded employee number.

INSERT INTO employee (
    emp_no,
    emp_gname,
    emp_fname,
    emp_contact_no,
    emp_licenceno,
    emp_role,
    emp_no_manager
) VALUES (
    employee_seq.NEXTVAL,
    'Aurello',
    'Brown',
    '0431952053',
    NULL,
    'T',
    (
        SELECT emp_no
        FROM employee
        WHERE emp_gname = 'Sarah'
          AND emp_fname = 'Mitchell'
          AND emp_role = 'B'
    )
);

COMMIT;

--3(c)
-- Insert the quote and matching job for Victoria Ella as one transaction.
-- The new job cost is NULL because the actual cost is the same as the quoted cost.

INSERT INTO quote (
    quote_no,
    quote_prepared_date,
    quote_pref_start_date,
    quote_start_location,
    quote_end_location,
    quote_cost,
    cust_no,
    emp_no
) VALUES (
    quote_seq.NEXTVAL,
    TO_DATE('17-May-2026', 'dd-Mon-yyyy'),
    TO_DATE('25-May-2026', 'dd-Mon-yyyy'),
    '29 Kuranda Road, Adelaide SA 5030',
    '9 Albatros Drive, Mount Gambier SA 5270',
    1000,
    (
        SELECT cust_no
        FROM customer
        WHERE UPPER(cust_gname) = 'VICTORIA'
          AND UPPER(cust_fname) = 'ELLA'
          AND cust_bname = 'Flintstone Store'
    ),
    (
        SELECT emp_no
        FROM employee
        WHERE emp_gname = 'Aurello'
          AND emp_fname = 'Brown'
          AND emp_role = 'T'
    )
);

INSERT INTO job (
    job_no,
    job_pickup_dt,
    job_intended_dropoff_dt,
    job_cost,
    job_payment_made,
    quote_no,
    sched_emp_no,
    driver_emp_no,
    truck_vin,
    trailer_code
) VALUES (
    job_seq.NEXTVAL,
    TO_DATE('25-May-2026 09:00', 'dd-Mon-yyyy hh24:mi'),
    TO_DATE('25-May-2026 14:00', 'dd-Mon-yyyy hh24:mi'),
    NULL,
    'Y',
    quote_seq.CURRVAL,
    (
        SELECT emp_no
        FROM employee
        WHERE emp_gname = 'Aurello'
          AND emp_fname = 'Brown'
          AND emp_role = 'T'
    ),
    (
        SELECT emp_no
        FROM employee
        WHERE emp_gname = 'Michael'
          AND emp_fname = 'Johnson'
          AND emp_role = 'D'
    ),
    '1HGBH41JXMN109186',
    'TRL08'
);

COMMIT;


--3(d)
-- Move the pickup and drop-off times five hours later.
-- Record the actual cost because it is now 20 percent higher than the quote.

UPDATE job
SET job_pickup_dt = TO_DATE('25-May-2026 14:00', 'dd-Mon-yyyy hh24:mi'),
    job_intended_dropoff_dt = TO_DATE('25-May-2026 19:00', 'dd-Mon-yyyy hh24:mi'),
    job_cost = (
        SELECT quote_cost * 1.2
        FROM quote
        WHERE quote_no = job.quote_no
    ),
    job_payment_made = 'Y'
WHERE job_no = (
    SELECT j.job_no
    FROM job j
         JOIN quote q
           ON j.quote_no = q.quote_no
         JOIN customer c
           ON q.cust_no = c.cust_no
    WHERE UPPER(c.cust_gname) = 'VICTORIA'
      AND UPPER(c.cust_fname) = 'ELLA'
      AND c.cust_bname = 'Flintstone Store'
      AND q.quote_prepared_date = TO_DATE('17-May-2026', 'dd-Mon-yyyy')
);

COMMIT;


--3(e)
-- Delete the job created for Victoria Ella.
-- The quote remains in the database.

DELETE FROM job
WHERE job_no = (
    SELECT j.job_no
    FROM job j
         JOIN quote q
           ON j.quote_no = q.quote_no
         JOIN customer c
           ON q.cust_no = c.cust_no
    WHERE UPPER(c.cust_gname) = 'VICTORIA'
      AND UPPER(c.cust_fname) = 'ELLA'
      AND c.cust_bname = 'Flintstone Store'
      AND q.quote_prepared_date = TO_DATE('17-May-2026', 'dd-Mon-yyyy')
);

COMMIT;
