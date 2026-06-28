--*****PLEASE ENTER YOUR DETAILS BELOW*****
--T2-brm-insert.sql

--Student ID: 35718625
--Student Name: Muhammad Mahad Khan

/*
Indicate if AI was used (Yes/No): Yes

If AI was used:
I used ChatGPT/CodeX
I used these prompts: 
- I asked ChatGPT to help me understand the FIT2094 Assignment 2 Task 2 data requirements.
- I asked ChatGPT to help plan valid sample data for employees, quotes, and jobs based on the BRM model.
- I asked ChatGPT to check that the sample data met the required minimums for employees, quotes, jobs, truck/trailer combinations, and quotes without jobs.
- I asked ChatGPT to help debug Oracle SQL runtime errors and verify that the insert script ran successfully as one transaction.
- I asked Codex to apply SQL edits to the Task 2 file in VS Code.
*/

--------------------------------------
-- Task 2: Insert data for BRM
-- All inserts in this file form one transaction.
-- Primary key values are hardcoded and below 100 as required for Task 2.
--------------------------------------

--------------------------------------
-- Insert employees first because QUOTE and JOB reference EMPLOYEE.
--------------------------------------

INSERT INTO employee (emp_no, emp_gname, emp_fname, emp_contact_no, emp_licenceno, emp_role, emp_no_manager)
VALUES (1, 'Sarah', 'Mitchell', '0400000001', NULL, 'B', NULL);

INSERT INTO employee (emp_no, emp_gname, emp_fname, emp_contact_no, emp_licenceno, emp_role, emp_no_manager)
VALUES (2, 'David', 'Nguyen', '0400000002', NULL, 'B', NULL);

INSERT INTO employee (emp_no, emp_gname, emp_fname, emp_contact_no, emp_licenceno, emp_role, emp_no_manager)
VALUES (3, 'Oliver', 'Chen', '0400000003', NULL, 'T', 1);

INSERT INTO employee (emp_no, emp_gname, emp_fname, emp_contact_no, emp_licenceno, emp_role, emp_no_manager)
VALUES (4, 'Emily', 'Brown', '0400000004', NULL, 'T', 1);

INSERT INTO employee (emp_no, emp_gname, emp_fname, emp_contact_no, emp_licenceno, emp_role, emp_no_manager)
VALUES (5, 'Noah', 'Wilson', '0400000005', NULL, 'M', 2);

INSERT INTO employee (emp_no, emp_gname, emp_fname, emp_contact_no, emp_licenceno, emp_role, emp_no_manager)
VALUES (6, 'Michael', 'Johnson', '0400000006', 'DLIC000001', 'D', 2);

INSERT INTO employee (emp_no, emp_gname, emp_fname, emp_contact_no, emp_licenceno, emp_role, emp_no_manager)
VALUES (7, 'Mia', 'Harris', '0400000007', 'DLIC000002', 'D', 2);

INSERT INTO employee (emp_no, emp_gname, emp_fname, emp_contact_no, emp_licenceno, emp_role, emp_no_manager)
VALUES (8, 'Grace', 'Martin', '0400000008', 'DLIC000003', 'D', 2);

INSERT INTO employee (emp_no, emp_gname, emp_fname, emp_contact_no, emp_licenceno, emp_role, emp_no_manager)
VALUES (9, 'Ethan', 'Clark', '0400000009', NULL, 'M', 2);

INSERT INTO employee (emp_no, emp_gname, emp_fname, emp_contact_no, emp_licenceno, emp_role, emp_no_manager)
VALUES (10, 'Ava', 'Lewis', '0400000010', 'DLIC000004', 'D', 2);

--------------------------------------
-- Insert quotes. At least two quotes are left without jobs.
-- Customers are existing CUSTOMER rows from the supplied data file.
--------------------------------------

INSERT INTO quote (quote_no, quote_prepared_date, quote_pref_start_date, quote_start_location, quote_end_location, quote_cost, cust_no, emp_no)
VALUES (1, TO_DATE('01-May-2026', 'dd-Mon-yyyy'), TO_DATE('05-May-2026', 'dd-Mon-yyyy'), 'Melbourne VIC 3000', 'Sydney NSW 2000', 1250.00, 1, 3);

INSERT INTO quote (quote_no, quote_prepared_date, quote_pref_start_date, quote_start_location, quote_end_location, quote_cost, cust_no, emp_no)
VALUES (2, TO_DATE('02-May-2026', 'dd-Mon-yyyy'), TO_DATE('06-May-2026', 'dd-Mon-yyyy'), 'Sydney NSW 2000', 'Brisbane QLD 4000', 1580.00, 2, 4);

INSERT INTO quote (quote_no, quote_prepared_date, quote_pref_start_date, quote_start_location, quote_end_location, quote_cost, cust_no, emp_no)
VALUES (3, TO_DATE('03-May-2026', 'dd-Mon-yyyy'), TO_DATE('08-May-2026', 'dd-Mon-yyyy'), 'Perth WA 6000', 'Adelaide SA 5000', 2100.00, 3, 3);

INSERT INTO quote (quote_no, quote_prepared_date, quote_pref_start_date, quote_start_location, quote_end_location, quote_cost, cust_no, emp_no)
VALUES (4, TO_DATE('04-May-2026', 'dd-Mon-yyyy'), TO_DATE('10-May-2026', 'dd-Mon-yyyy'), 'Melbourne VIC 3000', 'Adelaide SA 5000', 1325.00, 4, 4);

INSERT INTO quote (quote_no, quote_prepared_date, quote_pref_start_date, quote_start_location, quote_end_location, quote_cost, cust_no, emp_no)
VALUES (5, TO_DATE('05-May-2026', 'dd-Mon-yyyy'), TO_DATE('12-May-2026', 'dd-Mon-yyyy'), 'Brisbane QLD 4000', 'Sydney NSW 2000', 1475.00, 5, 3);

INSERT INTO quote (quote_no, quote_prepared_date, quote_pref_start_date, quote_start_location, quote_end_location, quote_cost, cust_no, emp_no)
VALUES (6, TO_DATE('06-May-2026', 'dd-Mon-yyyy'), TO_DATE('14-May-2026', 'dd-Mon-yyyy'), 'Perth WA 6000', 'Melbourne VIC 3000', 3250.00, 6, 4);

INSERT INTO quote (quote_no, quote_prepared_date, quote_pref_start_date, quote_start_location, quote_end_location, quote_cost, cust_no, emp_no)
VALUES (7, TO_DATE('07-May-2026', 'dd-Mon-yyyy'), TO_DATE('16-May-2026', 'dd-Mon-yyyy'), 'Adelaide SA 5000', 'Perth WA 6000', 1980.00, 7, 3);

INSERT INTO quote (quote_no, quote_prepared_date, quote_pref_start_date, quote_start_location, quote_end_location, quote_cost, cust_no, emp_no)
VALUES (8, TO_DATE('08-May-2026', 'dd-Mon-yyyy'), TO_DATE('18-May-2026', 'dd-Mon-yyyy'), 'Melbourne VIC 3000', 'Brisbane QLD 4000', 1760.00, 8, 4);

INSERT INTO quote (quote_no, quote_prepared_date, quote_pref_start_date, quote_start_location, quote_end_location, quote_cost, cust_no, emp_no)
VALUES (9, TO_DATE('09-May-2026', 'dd-Mon-yyyy'), TO_DATE('20-May-2026', 'dd-Mon-yyyy'), 'Sydney NSW 2000', 'Melbourne VIC 3000', 1150.00, 1, 3);

INSERT INTO quote (quote_no, quote_prepared_date, quote_pref_start_date, quote_start_location, quote_end_location, quote_cost, cust_no, emp_no)
VALUES (10, TO_DATE('10-May-2026', 'dd-Mon-yyyy'), TO_DATE('22-May-2026', 'dd-Mon-yyyy'), 'Brisbane QLD 4000', 'Adelaide SA 5000', 1850.00, 2, 4);

INSERT INTO quote (quote_no, quote_prepared_date, quote_pref_start_date, quote_start_location, quote_end_location, quote_cost, cust_no, emp_no)
VALUES (11, TO_DATE('11-May-2026', 'dd-Mon-yyyy'), TO_DATE('24-May-2026', 'dd-Mon-yyyy'), 'Perth WA 6000', 'Brisbane QLD 4000', 4100.00, 3, 3);

INSERT INTO quote (quote_no, quote_prepared_date, quote_pref_start_date, quote_start_location, quote_end_location, quote_cost, cust_no, emp_no)
VALUES (12, TO_DATE('12-May-2026', 'dd-Mon-yyyy'), TO_DATE('26-May-2026', 'dd-Mon-yyyy'), 'Adelaide SA 5000', 'Sydney NSW 2000', 1650.00, 4, 4);

INSERT INTO quote (quote_no, quote_prepared_date, quote_pref_start_date, quote_start_location, quote_end_location, quote_cost, cust_no, emp_no)
VALUES (13, TO_DATE('13-May-2026', 'dd-Mon-yyyy'), TO_DATE('28-May-2026', 'dd-Mon-yyyy'), 'Melbourne VIC 3000', 'Perth WA 6000', 3600.00, 5, 3);

INSERT INTO quote (quote_no, quote_prepared_date, quote_pref_start_date, quote_start_location, quote_end_location, quote_cost, cust_no, emp_no)
VALUES (14, TO_DATE('14-May-2026', 'dd-Mon-yyyy'), TO_DATE('30-May-2026', 'dd-Mon-yyyy'), 'Sydney NSW 2000', 'Perth WA 6000', 3900.00, 6, 4);

INSERT INTO quote (quote_no, quote_prepared_date, quote_pref_start_date, quote_start_location, quote_end_location, quote_cost, cust_no, emp_no)
VALUES (15, TO_DATE('15-May-2026', 'dd-Mon-yyyy'), TO_DATE('01-Jun-2026', 'dd-Mon-yyyy'), 'Brisbane QLD 4000', 'Melbourne VIC 3000', 1700.00, 7, 3);

INSERT INTO quote (quote_no, quote_prepared_date, quote_pref_start_date, quote_start_location, quote_end_location, quote_cost, cust_no, emp_no)
VALUES (16, TO_DATE('16-May-2026', 'dd-Mon-yyyy'), TO_DATE('03-Jun-2026', 'dd-Mon-yyyy'), 'Adelaide SA 5000', 'Melbourne VIC 3000', 1280.00, 8, 4);

INSERT INTO quote (quote_no, quote_prepared_date, quote_pref_start_date, quote_start_location, quote_end_location, quote_cost, cust_no, emp_no)
VALUES (17, TO_DATE('17-May-2026', 'dd-Mon-yyyy'), TO_DATE('05-Jun-2026', 'dd-Mon-yyyy'), 'Sydney NSW 2000', 'Adelaide SA 5000', 1625.00, 1, 3);

INSERT INTO quote (quote_no, quote_prepared_date, quote_pref_start_date, quote_start_location, quote_end_location, quote_cost, cust_no, emp_no)
VALUES (18, TO_DATE('18-May-2026', 'dd-Mon-yyyy'), TO_DATE('07-Jun-2026', 'dd-Mon-yyyy'), 'Perth WA 6000', 'Sydney NSW 2000', 4050.00, 2, 4);

INSERT INTO quote (quote_no, quote_prepared_date, quote_pref_start_date, quote_start_location, quote_end_location, quote_cost, cust_no, emp_no)
VALUES (19, TO_DATE('19-May-2026', 'dd-Mon-yyyy'), TO_DATE('09-Jun-2026', 'dd-Mon-yyyy'), 'Melbourne VIC 3000', 'Geelong VIC 3220', 950.00, 9, 3);

INSERT INTO quote (quote_no, quote_prepared_date, quote_pref_start_date, quote_start_location, quote_end_location, quote_cost, cust_no, emp_no)
VALUES (20, TO_DATE('20-May-2026', 'dd-Mon-yyyy'), TO_DATE('11-Jun-2026', 'dd-Mon-yyyy'), 'Brisbane QLD 4000', 'Gold Coast QLD 4217', 875.00, 10, 4);

INSERT INTO quote (quote_no, quote_prepared_date, quote_pref_start_date, quote_start_location, quote_end_location, quote_cost, cust_no, emp_no)
VALUES (21, TO_DATE('21-May-2026', 'dd-Mon-yyyy'), TO_DATE('13-Jun-2026', 'dd-Mon-yyyy'), 'Sydney NSW 2000', 'Newcastle NSW 2300', 990.00, 1, 3);

INSERT INTO quote (quote_no, quote_prepared_date, quote_pref_start_date, quote_start_location, quote_end_location, quote_cost, cust_no, emp_no)
VALUES (22, TO_DATE('22-May-2026', 'dd-Mon-yyyy'), TO_DATE('15-Jun-2026', 'dd-Mon-yyyy'), 'Melbourne VIC 3000', 'Ballarat VIC 3350', 780.00, 2, 4);

INSERT INTO quote (quote_no, quote_prepared_date, quote_pref_start_date, quote_start_location, quote_end_location, quote_cost, cust_no, emp_no)
VALUES (23, TO_DATE('23-May-2026', 'dd-Mon-yyyy'), TO_DATE('17-Jun-2026', 'dd-Mon-yyyy'), 'Perth WA 6000', 'Fremantle WA 6160', 720.00, 3, 3);

INSERT INTO quote (quote_no, quote_prepared_date, quote_pref_start_date, quote_start_location, quote_end_location, quote_cost, cust_no, emp_no)
VALUES (24, TO_DATE('24-May-2026', 'dd-Mon-yyyy'), TO_DATE('19-Jun-2026', 'dd-Mon-yyyy'), 'Adelaide SA 5000', 'Mount Gambier SA 5290', 1350.00, 4, 4);

INSERT INTO quote (quote_no, quote_prepared_date, quote_pref_start_date, quote_start_location, quote_end_location, quote_cost, cust_no, emp_no)
VALUES (25, TO_DATE('25-May-2026', 'dd-Mon-yyyy'), TO_DATE('21-Jun-2026', 'dd-Mon-yyyy'), 'Brisbane QLD 4000', 'Toowoomba QLD 4350', 820.00, 5, 3);

INSERT INTO quote (quote_no, quote_prepared_date, quote_pref_start_date, quote_start_location, quote_end_location, quote_cost, cust_no, emp_no)
VALUES (26, TO_DATE('26-May-2026', 'dd-Mon-yyyy'), TO_DATE('23-Jun-2026', 'dd-Mon-yyyy'), 'Sydney NSW 2000', 'Canberra ACT 2600', 1125.00, 6, 4);

INSERT INTO quote (quote_no, quote_prepared_date, quote_pref_start_date, quote_start_location, quote_end_location, quote_cost, cust_no, emp_no)
VALUES (27, TO_DATE('27-May-2026', 'dd-Mon-yyyy'), TO_DATE('25-Jun-2026', 'dd-Mon-yyyy'), 'Melbourne VIC 3000', 'Canberra ACT 2600', 1420.00, 7, 3);

INSERT INTO quote (quote_no, quote_prepared_date, quote_pref_start_date, quote_start_location, quote_end_location, quote_cost, cust_no, emp_no)
VALUES (28, TO_DATE('28-May-2026', 'dd-Mon-yyyy'), TO_DATE('27-Jun-2026', 'dd-Mon-yyyy'), 'Adelaide SA 5000', 'Brisbane QLD 4000', 2300.00, 8, 4);

INSERT INTO quote (quote_no, quote_prepared_date, quote_pref_start_date, quote_start_location, quote_end_location, quote_cost, cust_no, emp_no)
VALUES (29, TO_DATE('29-May-2026', 'dd-Mon-yyyy'), TO_DATE('29-Jun-2026', 'dd-Mon-yyyy'), 'Perth WA 6000', 'Darwin NT 0800', 4350.00, 9, 3);

INSERT INTO quote (quote_no, quote_prepared_date, quote_pref_start_date, quote_start_location, quote_end_location, quote_cost, cust_no, emp_no)
VALUES (30, TO_DATE('30-May-2026', 'dd-Mon-yyyy'), TO_DATE('01-Jul-2026', 'dd-Mon-yyyy'), 'Darwin NT 0800', 'Perth WA 6000', 4200.00, 10, 4);

--------------------------------------
-- Insert jobs. The scheduler and driver are stored separately.
-- job_cost is NULL when the actual cost is the same as the quote cost.
-- Quotes 27 to 30 are intentionally not assigned to jobs.
--------------------------------------
INSERT INTO job (job_no, job_pickup_dt, job_intended_dropoff_dt, job_cost, job_payment_made, quote_no, sched_emp_no, driver_emp_no, truck_vin, trailer_code)
VALUES (1, TO_DATE('05-May-2026 08:00', 'dd-Mon-yyyy hh24:mi'), TO_DATE('06-May-2026 17:00', 'dd-Mon-yyyy hh24:mi'), NULL, 'Y', 1, 3, 6, '1HGBH41JXMN109186', 'TRL08');

INSERT INTO job (job_no, job_pickup_dt, job_intended_dropoff_dt, job_cost, job_payment_made, quote_no, sched_emp_no, driver_emp_no, truck_vin, trailer_code)
VALUES (2, TO_DATE('06-May-2026 09:00', 'dd-Mon-yyyy hh24:mi'), TO_DATE('08-May-2026 16:30', 'dd-Mon-yyyy hh24:mi'), 1625.00, 'N', 2, 4, 7, '2FMDK3GC8BBA12345', 'TRL02');

INSERT INTO job (job_no, job_pickup_dt, job_intended_dropoff_dt, job_cost, job_payment_made, quote_no, sched_emp_no, driver_emp_no, truck_vin, trailer_code)
VALUES (3, TO_DATE('08-May-2026 07:30', 'dd-Mon-yyyy hh24:mi'), TO_DATE('10-May-2026 18:00', 'dd-Mon-yyyy hh24:mi'), 2050.00, 'Y', 3, 3, 8, '3VWFE21C04M000001', 'TRL03');

INSERT INTO job (job_no, job_pickup_dt, job_intended_dropoff_dt, job_cost, job_payment_made, quote_no, sched_emp_no, driver_emp_no, truck_vin, trailer_code)
VALUES (4, TO_DATE('10-May-2026 10:00', 'dd-Mon-yyyy hh24:mi'), TO_DATE('11-May-2026 15:00', 'dd-Mon-yyyy hh24:mi'), NULL, 'Y', 4, 4, 10, '4T1BF1FK5CU123456', 'TRL04');

INSERT INTO job (job_no, job_pickup_dt, job_intended_dropoff_dt, job_cost, job_payment_made, quote_no, sched_emp_no, driver_emp_no, truck_vin, trailer_code)
VALUES (5, TO_DATE('12-May-2026 08:30', 'dd-Mon-yyyy hh24:mi'), TO_DATE('13-May-2026 16:00', 'dd-Mon-yyyy hh24:mi'), 1500.00, 'N', 5, 3, 6, '5FNRL5H40BB098765', 'TRL05');

INSERT INTO job (job_no, job_pickup_dt, job_intended_dropoff_dt, job_cost, job_payment_made, quote_no, sched_emp_no, driver_emp_no, truck_vin, trailer_code)
VALUES (6, TO_DATE('14-May-2026 06:30', 'dd-Mon-yyyy hh24:mi'), TO_DATE('17-May-2026 19:00', 'dd-Mon-yyyy hh24:mi'), NULL, 'Y', 6, 4, 7, '1FTFW1ET5DFC10112', 'TRL06');

INSERT INTO job (job_no, job_pickup_dt, job_intended_dropoff_dt, job_cost, job_payment_made, quote_no, sched_emp_no, driver_emp_no, truck_vin, trailer_code)
VALUES (7, TO_DATE('16-May-2026 08:00', 'dd-Mon-yyyy hh24:mi'), TO_DATE('18-May-2026 14:30', 'dd-Mon-yyyy hh24:mi'), 1940.00, 'Y', 7, 3, 8, '2C4RDGCG8ER123789', 'TRL07');

INSERT INTO job (job_no, job_pickup_dt, job_intended_dropoff_dt, job_cost, job_payment_made, quote_no, sched_emp_no, driver_emp_no, truck_vin, trailer_code)
VALUES (8, TO_DATE('18-May-2026 09:30', 'dd-Mon-yyyy hh24:mi'), TO_DATE('20-May-2026 17:00', 'dd-Mon-yyyy hh24:mi'), NULL, 'N', 8, 4, 10, '5XYKT3A69CG234567', 'TRL08');

INSERT INTO job (job_no, job_pickup_dt, job_intended_dropoff_dt, job_cost, job_payment_made, quote_no, sched_emp_no, driver_emp_no, truck_vin, trailer_code)
VALUES (9, TO_DATE('20-May-2026 07:00', 'dd-Mon-yyyy hh24:mi'), TO_DATE('21-May-2026 13:00', 'dd-Mon-yyyy hh24:mi'), 1190.00, 'Y', 9, 3, 6, '1HGBH41JXMN109186', 'TRL08');

INSERT INTO job (job_no, job_pickup_dt, job_intended_dropoff_dt, job_cost, job_payment_made, quote_no, sched_emp_no, driver_emp_no, truck_vin, trailer_code)
VALUES (10, TO_DATE('22-May-2026 08:45', 'dd-Mon-yyyy hh24:mi'), TO_DATE('24-May-2026 16:00', 'dd-Mon-yyyy hh24:mi'), NULL, 'Y', 10, 4, 7, '2FMDK3GC8BBA12345', 'TRL02');

INSERT INTO job (job_no, job_pickup_dt, job_intended_dropoff_dt, job_cost, job_payment_made, quote_no, sched_emp_no, driver_emp_no, truck_vin, trailer_code)
VALUES (11, TO_DATE('24-May-2026 06:00', 'dd-Mon-yyyy hh24:mi'), TO_DATE('28-May-2026 19:30', 'dd-Mon-yyyy hh24:mi'), 4050.00, 'N', 11, 3, 8, '3VWFE21C04M000001', 'TRL03');

INSERT INTO job (job_no, job_pickup_dt, job_intended_dropoff_dt, job_cost, job_payment_made, quote_no, sched_emp_no, driver_emp_no, truck_vin, trailer_code)
VALUES (12, TO_DATE('26-May-2026 09:15', 'dd-Mon-yyyy hh24:mi'), TO_DATE('28-May-2026 15:45', 'dd-Mon-yyyy hh24:mi'), 1700.00, 'Y', 12, 4, 10, '4T1BF1FK5CU123456', 'TRL04');

INSERT INTO job (job_no, job_pickup_dt, job_intended_dropoff_dt, job_cost, job_payment_made, quote_no, sched_emp_no, driver_emp_no, truck_vin, trailer_code)
VALUES (13, TO_DATE('28-May-2026 07:45', 'dd-Mon-yyyy hh24:mi'), TO_DATE('01-Jun-2026 18:00', 'dd-Mon-yyyy hh24:mi'), NULL, 'Y', 13, 3, 6, '5FNRL5H40BB098765', 'TRL05');

INSERT INTO job (job_no, job_pickup_dt, job_intended_dropoff_dt, job_cost, job_payment_made, quote_no, sched_emp_no, driver_emp_no, truck_vin, trailer_code)
VALUES (14, TO_DATE('30-May-2026 06:45', 'dd-Mon-yyyy hh24:mi'), TO_DATE('03-Jun-2026 18:30', 'dd-Mon-yyyy hh24:mi'), 3825.00, 'N', 14, 4, 7, '1FTFW1ET5DFC10112', 'TRL06');

INSERT INTO job (job_no, job_pickup_dt, job_intended_dropoff_dt, job_cost, job_payment_made, quote_no, sched_emp_no, driver_emp_no, truck_vin, trailer_code)
VALUES (15, TO_DATE('01-Jun-2026 08:30', 'dd-Mon-yyyy hh24:mi'), TO_DATE('03-Jun-2026 16:00', 'dd-Mon-yyyy hh24:mi'), NULL, 'Y', 15, 3, 8, '2C4RDGCG8ER123789', 'TRL07');

INSERT INTO job (job_no, job_pickup_dt, job_intended_dropoff_dt, job_cost, job_payment_made, quote_no, sched_emp_no, driver_emp_no, truck_vin, trailer_code)
VALUES (16, TO_DATE('03-Jun-2026 09:00', 'dd-Mon-yyyy hh24:mi'), TO_DATE('04-Jun-2026 17:00', 'dd-Mon-yyyy hh24:mi'), 1310.00, 'Y', 16, 4, 10, '5XYKT3A69CG234567', 'TRL08');

INSERT INTO job (job_no, job_pickup_dt, job_intended_dropoff_dt, job_cost, job_payment_made, quote_no, sched_emp_no, driver_emp_no, truck_vin, trailer_code)
VALUES (17, TO_DATE('05-Jun-2026 07:30', 'dd-Mon-yyyy hh24:mi'), TO_DATE('07-Jun-2026 14:30', 'dd-Mon-yyyy hh24:mi'), 1600.00, 'N', 17, 3, 6, '1HGBH41JXMN109186', 'TRL08');

INSERT INTO job (job_no, job_pickup_dt, job_intended_dropoff_dt, job_cost, job_payment_made, quote_no, sched_emp_no, driver_emp_no, truck_vin, trailer_code)
VALUES (18, TO_DATE('07-Jun-2026 06:15', 'dd-Mon-yyyy hh24:mi'), TO_DATE('11-Jun-2026 19:00', 'dd-Mon-yyyy hh24:mi'), NULL, 'Y', 18, 4, 7, '2FMDK3GC8BBA12345', 'TRL02');

INSERT INTO job (job_no, job_pickup_dt, job_intended_dropoff_dt, job_cost, job_payment_made, quote_no, sched_emp_no, driver_emp_no, truck_vin, trailer_code)
VALUES (19, TO_DATE('09-Jun-2026 10:00', 'dd-Mon-yyyy hh24:mi'), TO_DATE('09-Jun-2026 18:00', 'dd-Mon-yyyy hh24:mi'), NULL, 'Y', 19, 3, 8, '3VWFE21C04M000001', 'TRL03');

INSERT INTO job (job_no, job_pickup_dt, job_intended_dropoff_dt, job_cost, job_payment_made, quote_no, sched_emp_no, driver_emp_no, truck_vin, trailer_code)
VALUES (20, TO_DATE('11-Jun-2026 09:30', 'dd-Mon-yyyy hh24:mi'), TO_DATE('11-Jun-2026 17:30', 'dd-Mon-yyyy hh24:mi'), 900.00, 'N', 20, 4, 10, '4T1BF1FK5CU123456', 'TRL04');

INSERT INTO job (job_no, job_pickup_dt, job_intended_dropoff_dt, job_cost, job_payment_made, quote_no, sched_emp_no, driver_emp_no, truck_vin, trailer_code)
VALUES (21, TO_DATE('13-Jun-2026 08:00', 'dd-Mon-yyyy hh24:mi'), TO_DATE('13-Jun-2026 17:00', 'dd-Mon-yyyy hh24:mi'), 1025.00, 'Y', 21, 3, 6, '5FNRL5H40BB098765', 'TRL05');

INSERT INTO job (job_no, job_pickup_dt, job_intended_dropoff_dt, job_cost, job_payment_made, quote_no, sched_emp_no, driver_emp_no, truck_vin, trailer_code)
VALUES (22, TO_DATE('15-Jun-2026 09:00', 'dd-Mon-yyyy hh24:mi'), TO_DATE('15-Jun-2026 16:30', 'dd-Mon-yyyy hh24:mi'), NULL, 'Y', 22, 4, 7, '1FTFW1ET5DFC10112', 'TRL06');

INSERT INTO job (job_no, job_pickup_dt, job_intended_dropoff_dt, job_cost, job_payment_made, quote_no, sched_emp_no, driver_emp_no, truck_vin, trailer_code)
VALUES (23, TO_DATE('17-Jun-2026 10:00', 'dd-Mon-yyyy hh24:mi'), TO_DATE('17-Jun-2026 15:00', 'dd-Mon-yyyy hh24:mi'), 760.00, 'N', 23, 3, 8, '2C4RDGCG8ER123789', 'TRL07');

INSERT INTO job (job_no, job_pickup_dt, job_intended_dropoff_dt, job_cost, job_payment_made, quote_no, sched_emp_no, driver_emp_no, truck_vin, trailer_code)
VALUES (24, TO_DATE('19-Jun-2026 07:45', 'dd-Mon-yyyy hh24:mi'), TO_DATE('20-Jun-2026 18:30', 'dd-Mon-yyyy hh24:mi'), NULL, 'Y', 24, 4, 10, '5XYKT3A69CG234567', 'TRL08');

INSERT INTO job (job_no, job_pickup_dt, job_intended_dropoff_dt, job_cost, job_payment_made, quote_no, sched_emp_no, driver_emp_no, truck_vin, trailer_code)
SELECT 25,
       TO_DATE('21-Jun-2026 08:30', 'dd-Mon-yyyy hh24:mi'),
       TO_DATE('21-Jun-2026 17:30', 'dd-Mon-yyyy hh24:mi'),
       850.00,
       'N',
       25,
       3,
       6,
       truck_vin,
       trailer_code
FROM (
    SELECT c.truck_vin,
           c.trailer_code,
           ROW_NUMBER() OVER (ORDER BY c.truck_vin, c.trailer_code) AS rn
    FROM combination c
    WHERE NOT (
        (c.truck_vin = '1HGBH41JXMN109186' AND c.trailer_code = 'TRL08')
        OR (c.truck_vin = '2FMDK3GC8BBA12345' AND c.trailer_code = 'TRL02')
        OR (c.truck_vin = '3VWFE21C04M000001' AND c.trailer_code = 'TRL03')
        OR (c.truck_vin = '4T1BF1FK5CU123456' AND c.trailer_code = 'TRL04')
        OR (c.truck_vin = '5FNRL5H40BB098765' AND c.trailer_code = 'TRL05')
        OR (c.truck_vin = '1FTFW1ET5DFC10112' AND c.trailer_code = 'TRL06')
        OR (c.truck_vin = '2C4RDGCG8ER123789' AND c.trailer_code = 'TRL07')
        OR (c.truck_vin = '5XYKT3A69CG234567' AND c.trailer_code = 'TRL08')
    )
)
WHERE rn = 1;

INSERT INTO job (job_no, job_pickup_dt, job_intended_dropoff_dt, job_cost, job_payment_made, quote_no, sched_emp_no, driver_emp_no, truck_vin, trailer_code)
SELECT 26,
       TO_DATE('23-Jun-2026 09:15', 'dd-Mon-yyyy hh24:mi'),
       TO_DATE('24-Jun-2026 18:00', 'dd-Mon-yyyy hh24:mi'),
       NULL,
       'Y',
       26,
       4,
       7,
       truck_vin,
       trailer_code
FROM (
    SELECT c.truck_vin,
           c.trailer_code,
           ROW_NUMBER() OVER (ORDER BY c.truck_vin, c.trailer_code) AS rn
    FROM combination c
    WHERE NOT (
        (c.truck_vin = '1HGBH41JXMN109186' AND c.trailer_code = 'TRL08')
        OR (c.truck_vin = '2FMDK3GC8BBA12345' AND c.trailer_code = 'TRL02')
        OR (c.truck_vin = '3VWFE21C04M000001' AND c.trailer_code = 'TRL03')
        OR (c.truck_vin = '4T1BF1FK5CU123456' AND c.trailer_code = 'TRL04')
        OR (c.truck_vin = '5FNRL5H40BB098765' AND c.trailer_code = 'TRL05')
        OR (c.truck_vin = '1FTFW1ET5DFC10112' AND c.trailer_code = 'TRL06')
        OR (c.truck_vin = '2C4RDGCG8ER123789' AND c.trailer_code = 'TRL07')
        OR (c.truck_vin = '5XYKT3A69CG234567' AND c.trailer_code = 'TRL08')
    )
)
WHERE rn = 2;

COMMIT;