--*****PLEASE ENTER YOUR DETAILS BELOW*****
--T1-brm-schema.sql

--Student ID: 35718625
--Student Name: Muhammad Mahad Khan

/*
    -- Submission Declaration - must not be removed - removal will result in no marks being awarded --
    In submitting this SQL script, I confirm that this is my own work without coding assistance from Generative AI
*/


/* drop table statements - do not remove*/

DROP TABLE employee CASCADE CONSTRAINTS PURGE;

DROP TABLE job CASCADE CONSTRAINTS PURGE;

DROP TABLE quote CASCADE CONSTRAINTS PURGE;

-- Task 1 Add Create table statements for the Missing TABLES below
-- Ensure all column comments, and constraints (other than FK's)
-- are included. FK constraints are to be added at the end of this script

-- EMPLOYEE

CREATE TABLE employee (
    emp_no           NUMBER(3) NOT NULL,
    emp_gname        VARCHAR2(30) NOT NULL,
    emp_fname        VARCHAR2(30) NOT NULL,
    emp_contact_no   CHAR(10) NOT NULL,
    emp_licenceno    VARCHAR2(11),
    emp_role         CHAR(1) NOT NULL,
    emp_no_manager   NUMBER(3)
);

COMMENT ON COLUMN employee.emp_no IS
    'Employee number';

COMMENT ON COLUMN employee.emp_gname IS
    'Employee given name';

COMMENT ON COLUMN employee.emp_fname IS
    'Employee family name';

COMMENT ON COLUMN employee.emp_contact_no IS
    'Employee contact phone number';

COMMENT ON COLUMN employee.emp_licenceno IS
    'Employee driver licence number, required only for drivers';

COMMENT ON COLUMN employee.emp_role IS
    'Employee role code: B for manager, T for truck dispatcher, M for mechanic, D for driver';

COMMENT ON COLUMN employee.emp_no_manager IS
    'Employee number of the manager supervising this employee';

ALTER TABLE employee ADD CONSTRAINT employee_pk PRIMARY KEY ( emp_no );

ALTER TABLE employee ADD CONSTRAINT employee_contact_no_uq UNIQUE ( emp_contact_no );

ALTER TABLE employee ADD CONSTRAINT employee_licenceno_uq UNIQUE ( emp_licenceno );

ALTER TABLE employee
    ADD CONSTRAINT employee_role_chk CHECK ( emp_role IN ( 'B', 'T', 'M', 'D' ) );

-- JOB

CREATE TABLE job (
    job_no                  NUMBER(5) NOT NULL,
    job_pickup_dt           DATE NOT NULL,
    job_intended_dropoff_dt DATE NOT NULL,
    job_cost                NUMBER(6,2),
    job_payment_made        CHAR(1) NOT NULL,
    quote_no                NUMBER(5) NOT NULL,
    sched_emp_no            NUMBER(3) NOT NULL,
    driver_emp_no           NUMBER(3) NOT NULL,
    trailer_code            CHAR(5) NOT NULL,
    truck_vin               CHAR(17) NOT NULL
);

COMMENT ON COLUMN job.job_no IS
    'Job number';

COMMENT ON COLUMN job.job_pickup_dt IS
    'Job pickup date and time';

COMMENT ON COLUMN job.job_intended_dropoff_dt IS
    'Job intended drop off date and time';

COMMENT ON COLUMN job.job_cost IS
    'Actual job cost, recorded only when different from the quoted cost';

COMMENT ON COLUMN job.job_payment_made IS
    'Job payment made flag, Y for yes and N for no';

COMMENT ON COLUMN job.quote_no IS
    'Quote number for the accepted quote';

COMMENT ON COLUMN job.sched_emp_no IS
    'Employee number of the truck dispatcher assigned to schedule the job';

COMMENT ON COLUMN job.driver_emp_no IS
    'Employee number of the driver assigned to the job';

COMMENT ON COLUMN job.trailer_code IS
    'Trailer code used for the job';

COMMENT ON COLUMN job.truck_vin IS
    'Truck VIN used for the job';

ALTER TABLE job ADD CONSTRAINT job_pk PRIMARY KEY ( job_no );

ALTER TABLE job
    ADD CONSTRAINT job_payment_made_chk CHECK ( job_payment_made IN ( 'Y', 'N' ) );

-- QUOTE

CREATE TABLE quote (
    quote_no              NUMBER(5) NOT NULL,
    quote_prepared_date   DATE NOT NULL,
    quote_pref_start_date DATE NOT NULL,
    quote_start_location  VARCHAR2(50) NOT NULL,
    quote_end_location    VARCHAR2(60) NOT NULL,
    quote_cost            NUMBER(6,2) NOT NULL,
    cust_no               NUMBER(4) NOT NULL,
    emp_no                NUMBER(3) NOT NULL
);

COMMENT ON COLUMN quote.quote_no IS
    'Quote number';

COMMENT ON COLUMN quote.quote_prepared_date IS
    'Date the quote was prepared';

COMMENT ON COLUMN quote.quote_pref_start_date IS
    'Customer preferred start date for the quoted job';

COMMENT ON COLUMN quote.quote_start_location IS
    'Starting location for the quoted job';

COMMENT ON COLUMN quote.quote_end_location IS
    'Ending location for the quoted job';

COMMENT ON COLUMN quote.quote_cost IS
    'Quoted cost';

COMMENT ON COLUMN quote.cust_no IS
    'Customer number for the quote';

COMMENT ON COLUMN quote.emp_no IS
    'Employee number of the employee who prepared the quote';

ALTER TABLE quote ADD CONSTRAINT quote_pk PRIMARY KEY ( quote_no );

-- Add all missing FK Constraints below here

ALTER TABLE employee
    ADD CONSTRAINT employee_manager_fk FOREIGN KEY ( emp_no_manager )
        REFERENCES employee ( emp_no );

ALTER TABLE quote
    ADD CONSTRAINT quote_customer_fk FOREIGN KEY ( cust_no )
        REFERENCES customer ( cust_no );

ALTER TABLE quote
    ADD CONSTRAINT quote_employee_fk FOREIGN KEY ( emp_no )
        REFERENCES employee ( emp_no );

ALTER TABLE job
    ADD CONSTRAINT job_quote_fk FOREIGN KEY ( quote_no )
        REFERENCES quote ( quote_no );

ALTER TABLE job
    ADD CONSTRAINT job_scheduler_fk FOREIGN KEY ( sched_emp_no )
        REFERENCES employee ( emp_no );

ALTER TABLE job
    ADD CONSTRAINT job_driver_fk FOREIGN KEY ( driver_emp_no )
        REFERENCES employee ( emp_no );

ALTER TABLE job
    ADD CONSTRAINT job_combination_fk FOREIGN KEY ( truck_vin,
                                                   trailer_code )
        REFERENCES combination ( truck_vin,
                                 trailer_code );



