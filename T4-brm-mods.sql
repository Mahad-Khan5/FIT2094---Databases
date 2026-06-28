--*****PLEASE ENTER YOUR DETAILS BELOW*****
--T4-brm-mods.sql

--Student ID: 35718625
--Student Name: Muhammad Mahad Khan

/*
    -- Submission Declaration - must not be removed - removal will result in no marks being awarded --
    In submitting this SQL script, I confirm that this is my own work without coding assistance from Generative AI
*/

--4(a)
-- Add quote status details so each quote records whether it became a job.

ALTER TABLE quote ADD (
    quote_job_assigned CHAR(1) DEFAULT 'N' NOT NULL,
    quote_not_job_reason VARCHAR2(200)
);

ALTER TABLE quote
    ADD CONSTRAINT quote_job_assigned_chk CHECK ( quote_job_assigned IN ( 'Y', 'N' ) );

COMMENT ON COLUMN quote.quote_job_assigned IS
    'Indicates whether the quote has been assigned to a job';

COMMENT ON COLUMN quote.quote_not_job_reason IS
    'Reason why the quote was not assigned to a job';

-- Mark existing quotes as assigned when a matching job already exists.
UPDATE quote
SET quote_job_assigned = 'Y'
WHERE EXISTS (
    SELECT 1
    FROM job j
    WHERE j.quote_no = quote.quote_no
);

COMMIT;

DESC quote;

SELECT quote_no,
       quote_job_assigned,
       quote_not_job_reason
FROM quote
ORDER BY quote_no;


--4(b)
-- Add truck service tables to record truck services and their individual tasks.

CREATE TABLE truck_service (
    service_no       NUMBER(5) NOT NULL,
    truck_vin        CHAR(17) NOT NULL,
    service_start_dt DATE NOT NULL,
    service_end_dt   DATE
);

COMMENT ON COLUMN truck_service.service_no IS
    'Identifier for each truck service';

COMMENT ON COLUMN truck_service.truck_vin IS
    'Vehicle Identification Number of the truck being serviced';

COMMENT ON COLUMN truck_service.service_start_dt IS
    'Date and time when the truck service starts';

COMMENT ON COLUMN truck_service.service_end_dt IS
    'Date and time when the truck service ends, null while in progress';

ALTER TABLE truck_service
    ADD CONSTRAINT truck_service_pk PRIMARY KEY ( service_no );

ALTER TABLE truck_service
    ADD CONSTRAINT truck_service_dates_chk CHECK ( service_end_dt IS NULL
                                                   OR service_end_dt > service_start_dt );

ALTER TABLE truck_service
    ADD CONSTRAINT truck_service_truck_fk FOREIGN KEY ( truck_vin )
        REFERENCES truck ( truck_vin );

CREATE TABLE service_task_type (
    task_type_id   NUMBER(3) NOT NULL,
    task_type_name VARCHAR2(50) NOT NULL
);

COMMENT ON COLUMN service_task_type.task_type_id IS
    'Identifier for each service task type';

COMMENT ON COLUMN service_task_type.task_type_name IS
    'Name of the service task type';

ALTER TABLE service_task_type
    ADD CONSTRAINT service_task_type_pk PRIMARY KEY ( task_type_id );

CREATE TABLE service_task (
    service_no   NUMBER(5) NOT NULL,
    task_seq     NUMBER(3) NOT NULL,
    task_type_id NUMBER(3) NOT NULL,
    emp_no       NUMBER(3) NOT NULL,
    task_note    VARCHAR2(200)
);

COMMENT ON COLUMN service_task.service_no IS
    'Identifier for the truck service containing this task';

COMMENT ON COLUMN service_task.task_seq IS
    'Sequence number of the task within the truck service';

COMMENT ON COLUMN service_task.task_type_id IS
    'Identifier for the type of service task performed';

COMMENT ON COLUMN service_task.emp_no IS
    'Identifier for the mechanic completing the service task';

COMMENT ON COLUMN service_task.task_note IS
    'Optional note explaining the service task';

ALTER TABLE service_task
    ADD CONSTRAINT service_task_pk PRIMARY KEY ( service_no,
                                                 task_seq );

ALTER TABLE service_task
    ADD CONSTRAINT service_task_service_fk FOREIGN KEY ( service_no )
        REFERENCES truck_service ( service_no );

ALTER TABLE service_task
    ADD CONSTRAINT service_task_type_fk FOREIGN KEY ( task_type_id )
        REFERENCES service_task_type ( task_type_id );

ALTER TABLE service_task
    ADD CONSTRAINT service_task_employee_fk FOREIGN KEY ( emp_no )
        REFERENCES employee ( emp_no );

-- Commit after completing the Task 4(b) structural changes.
COMMIT;

DESC truck_service;

DESC service_task_type;

DESC service_task;