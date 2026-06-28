-- ca_schema.sql
-- FreeSQL / Oracle compatible version
-- Run the whole file.

BEGIN
   EXECUTE IMMEDIATE 'DROP TABLE collection_bin CASCADE CONSTRAINTS';
EXCEPTION
   WHEN OTHERS THEN
      IF SQLCODE != -942 THEN
         RAISE;
      END IF;
END;
/

BEGIN
   EXECUTE IMMEDIATE 'DROP TABLE collection CASCADE CONSTRAINTS';
EXCEPTION
   WHEN OTHERS THEN
      IF SQLCODE != -942 THEN
         RAISE;
      END IF;
END;
/

BEGIN
   EXECUTE IMMEDIATE 'DROP TABLE bin CASCADE CONSTRAINTS';
EXCEPTION
   WHEN OTHERS THEN
      IF SQLCODE != -942 THEN
         RAISE;
      END IF;
END;
/

BEGIN
   EXECUTE IMMEDIATE 'DROP TABLE contract_bin_type CASCADE CONSTRAINTS';
EXCEPTION
   WHEN OTHERS THEN
      IF SQLCODE != -942 THEN
         RAISE;
      END IF;
END;
/

BEGIN
   EXECUTE IMMEDIATE 'DROP TABLE contract_waste CASCADE CONSTRAINTS';
EXCEPTION
   WHEN OTHERS THEN
      IF SQLCODE != -942 THEN
         RAISE;
      END IF;
END;
/

BEGIN
   EXECUTE IMMEDIATE 'DROP TABLE bin_type CASCADE CONSTRAINTS';
EXCEPTION
   WHEN OTHERS THEN
      IF SQLCODE != -942 THEN
         RAISE;
      END IF;
END;
/

BEGIN
   EXECUTE IMMEDIATE 'DROP TABLE property_owner CASCADE CONSTRAINTS';
EXCEPTION
   WHEN OTHERS THEN
      IF SQLCODE != -942 THEN
         RAISE;
      END IF;
END;
/

BEGIN
   EXECUTE IMMEDIATE 'DROP TABLE property CASCADE CONSTRAINTS';
EXCEPTION
   WHEN OTHERS THEN
      IF SQLCODE != -942 THEN
         RAISE;
      END IF;
END;
/

BEGIN
   EXECUTE IMMEDIATE 'DROP TABLE street CASCADE CONSTRAINTS';
EXCEPTION
   WHEN OTHERS THEN
      IF SQLCODE != -942 THEN
         RAISE;
      END IF;
END;
/

BEGIN
   EXECUTE IMMEDIATE 'DROP TABLE contract CASCADE CONSTRAINTS';
EXCEPTION
   WHEN OTHERS THEN
      IF SQLCODE != -942 THEN
         RAISE;
      END IF;
END;
/

BEGIN
   EXECUTE IMMEDIATE 'DROP TABLE owner CASCADE CONSTRAINTS';
EXCEPTION
   WHEN OTHERS THEN
      IF SQLCODE != -942 THEN
         RAISE;
      END IF;
END;
/

BEGIN
   EXECUTE IMMEDIATE 'DROP TABLE truck CASCADE CONSTRAINTS';
EXCEPTION
   WHEN OTHERS THEN
      IF SQLCODE != -942 THEN
         RAISE;
      END IF;
END;
/

BEGIN
   EXECUTE IMMEDIATE 'DROP TABLE waste_type CASCADE CONSTRAINTS';
EXCEPTION
   WHEN OTHERS THEN
      IF SQLCODE != -942 THEN
         RAISE;
      END IF;
END;
/

BEGIN
   EXECUTE IMMEDIATE 'DROP TABLE local_authority CASCADE CONSTRAINTS';
EXCEPTION
   WHEN OTHERS THEN
      IF SQLCODE != -942 THEN
         RAISE;
      END IF;
END;
/

CREATE TABLE local_authority (
    la_name          VARCHAR2(60) NOT NULL,
    la_ceo_givname   VARCHAR2(40) NOT NULL,
    la_ceo_famname   VARCHAR2(40) NOT NULL,
    la_phone         VARCHAR2(15) NOT NULL,
    la_area          NUMBER(8,2) NOT NULL,
    la_type          VARCHAR2(20) NOT NULL,
    CONSTRAINT local_authority_pk PRIMARY KEY (la_name),
    CONSTRAINT la_area_ck CHECK (la_area > 0),
    CONSTRAINT la_type_ck CHECK (
        la_type IN ('Borough', 'City', 'District Council', 'Shire', 'Town')
    )
);

CREATE TABLE owner (
    own_id       NUMBER(8) NOT NULL,
    own_name     VARCHAR2(80) NOT NULL,
    own_email    VARCHAR2(80) NOT NULL,
    own_phone    VARCHAR2(15) NOT NULL,
    CONSTRAINT owner_pk PRIMARY KEY (own_id),
    CONSTRAINT owner_id_ck CHECK (own_id > 0),
    CONSTRAINT owner_email_uq UNIQUE (own_email)
);

CREATE TABLE truck (
    truck_vin     VARCHAR2(17) NOT NULL,
    truck_rego    VARCHAR2(10) NOT NULL,
    truck_make    VARCHAR2(30) NOT NULL,
    truck_model   VARCHAR2(30) NOT NULL,
    truck_year    NUMBER(4) NOT NULL,
    CONSTRAINT truck_pk PRIMARY KEY (truck_vin),
    CONSTRAINT truck_year_ck CHECK (truck_year >= 1980)
);

CREATE TABLE waste_type (
    waste_type_id     VARCHAR2(5) NOT NULL,
    waste_type_desc   VARCHAR2(40) NOT NULL,
    CONSTRAINT waste_type_pk PRIMARY KEY (waste_type_id),
    CONSTRAINT waste_type_desc_uq UNIQUE (waste_type_desc)
);

CREATE TABLE street (
    la_name       VARCHAR2(60) NOT NULL,
    str_id        NUMBER(4) NOT NULL,
    str_name      VARCHAR2(60) NOT NULL,
    str_length    NUMBER(8,2) NOT NULL,
    str_surface   VARCHAR2(20) NOT NULL,
    str_lanes     NUMBER(2) NOT NULL,
    CONSTRAINT street_pk PRIMARY KEY (la_name, str_id),
    CONSTRAINT street_la_fk FOREIGN KEY (la_name)
        REFERENCES local_authority (la_name),
    CONSTRAINT street_id_ck CHECK (str_id > 0),
    CONSTRAINT str_length_ck CHECK (str_length > 0),
    CONSTRAINT str_lanes_ck CHECK (str_lanes > 0),
    CONSTRAINT str_surface_ck CHECK (
        str_surface IN ('Asphalt', 'Concrete', 'Unsealed')
    )
);

CREATE TABLE property (
    la_name    VARCHAR2(60) NOT NULL,
    str_id     NUMBER(4) NOT NULL,
    prop_no    NUMBER(5) NOT NULL,
    CONSTRAINT property_pk PRIMARY KEY (la_name, str_id, prop_no),
    CONSTRAINT property_street_fk FOREIGN KEY (la_name, str_id)
        REFERENCES street (la_name, str_id),
    CONSTRAINT prop_no_ck CHECK (prop_no > 0)
);

CREATE TABLE property_owner (
    prop_owner_id   NUMBER(8) NOT NULL,
    la_name         VARCHAR2(60) NOT NULL,
    str_id          NUMBER(4) NOT NULL,
    prop_no         NUMBER(5) NOT NULL,
    own_id          NUMBER(8) NOT NULL,
    CONSTRAINT property_owner_pk PRIMARY KEY (prop_owner_id),
    CONSTRAINT prop_owner_prop_fk FOREIGN KEY (la_name, str_id, prop_no)
        REFERENCES property (la_name, str_id, prop_no),
    CONSTRAINT prop_owner_owner_fk FOREIGN KEY (own_id)
        REFERENCES owner (own_id),
    CONSTRAINT prop_owner_uq UNIQUE (la_name, str_id, prop_no, own_id),
    CONSTRAINT prop_owner_id_ck CHECK (prop_owner_id > 0)
);

CREATE TABLE contract (
    contract_no           NUMBER(8) NOT NULL,
    contract_start_date   DATE NOT NULL,
    contract_end_date     DATE NOT NULL,
    la_name               VARCHAR2(60) NOT NULL,
    CONSTRAINT contract_pk PRIMARY KEY (contract_no),
    CONSTRAINT contract_la_fk FOREIGN KEY (la_name)
        REFERENCES local_authority (la_name),
    CONSTRAINT contract_no_ck CHECK (contract_no > 0),
    CONSTRAINT contract_dates_ck CHECK (contract_end_date >= contract_start_date)
);

CREATE TABLE bin_type (
    waste_type_id   VARCHAR2(5) NOT NULL,
    bt_size         NUMBER(4) NOT NULL,
    bt_std_cost     NUMBER(8,2) NOT NULL,
    CONSTRAINT bin_type_pk PRIMARY KEY (waste_type_id, bt_size),
    CONSTRAINT bin_type_waste_fk FOREIGN KEY (waste_type_id)
        REFERENCES waste_type (waste_type_id),
    CONSTRAINT bt_size_ck CHECK (bt_size > 0),
    CONSTRAINT bt_std_cost_ck CHECK (bt_std_cost >= 0)
);

CREATE TABLE contract_waste (
    contract_no              NUMBER(8) NOT NULL,
    waste_type_id            VARCHAR2(5) NOT NULL,
    collection_frequency     VARCHAR2(20) NOT NULL,
    collection_cost_per_kg   NUMBER(8,2) NOT NULL,
    CONSTRAINT contract_waste_pk PRIMARY KEY (contract_no, waste_type_id),
    CONSTRAINT cw_contract_fk FOREIGN KEY (contract_no)
        REFERENCES contract (contract_no),
    CONSTRAINT cw_waste_fk FOREIGN KEY (waste_type_id)
        REFERENCES waste_type (waste_type_id),
    CONSTRAINT cw_cost_ck CHECK (collection_cost_per_kg >= 0)
);

CREATE TABLE contract_bin_type (
    contract_bin_type_id   NUMBER(8) NOT NULL,
    contract_no            NUMBER(8) NOT NULL,
    waste_type_id          VARCHAR2(5) NOT NULL,
    bt_size                NUMBER(4) NOT NULL,
    contract_bin_cost      NUMBER(8,2) NOT NULL,
    CONSTRAINT contract_bin_type_pk PRIMARY KEY (contract_bin_type_id),
    CONSTRAINT cbt_cw_fk FOREIGN KEY (contract_no, waste_type_id)
        REFERENCES contract_waste (contract_no, waste_type_id),
    CONSTRAINT cbt_bin_type_fk FOREIGN KEY (waste_type_id, bt_size)
        REFERENCES bin_type (waste_type_id, bt_size),
    CONSTRAINT contract_bin_type_uq UNIQUE (contract_no, waste_type_id, bt_size),
    CONSTRAINT cbt_id_ck CHECK (contract_bin_type_id > 0),
    CONSTRAINT cbt_cost_ck CHECK (contract_bin_cost >= 0)
);

CREATE TABLE bin (
    bin_rfid               CHAR(24) NOT NULL,
    bin_supply_date        DATE NOT NULL,
    bin_replace_reason     VARCHAR2(30),
    la_name                VARCHAR2(60) NOT NULL,
    str_id                 NUMBER(4) NOT NULL,
    prop_no                NUMBER(5) NOT NULL,
    contract_bin_type_id   NUMBER(8) NOT NULL,
    CONSTRAINT bin_pk PRIMARY KEY (bin_rfid),
    CONSTRAINT bin_property_fk FOREIGN KEY (la_name, str_id, prop_no)
        REFERENCES property (la_name, str_id, prop_no),
    CONSTRAINT bin_cbt_fk FOREIGN KEY (contract_bin_type_id)
        REFERENCES contract_bin_type (contract_bin_type_id),
    CONSTRAINT bin_reason_ck CHECK (
        bin_replace_reason IS NULL OR
        bin_replace_reason IN (
            'Damaged by owner',
            'Bin Failure',
            'Damaged during pickup',
            'Stolen'
        )
    )
);

CREATE TABLE collection (
    contract_no          NUMBER(8) NOT NULL,
    waste_type_id        VARCHAR2(5) NOT NULL,
    date_of_collection   DATE NOT NULL,
    truck_vin            VARCHAR2(17) NOT NULL,
    CONSTRAINT collection_pk PRIMARY KEY (
        contract_no, waste_type_id, date_of_collection
    ),
    CONSTRAINT collection_cw_fk FOREIGN KEY (contract_no, waste_type_id)
        REFERENCES contract_waste (contract_no, waste_type_id),
    CONSTRAINT collection_truck_fk FOREIGN KEY (truck_vin)
        REFERENCES truck (truck_vin)
);

CREATE TABLE collection_bin (
    contract_no          NUMBER(8) NOT NULL,
    waste_type_id        VARCHAR2(5) NOT NULL,
    date_of_collection   DATE NOT NULL,
    bin_rfid             CHAR(24) NOT NULL,
    collected_kgs        NUMBER(8,2),
    overweight           CHAR(1) NOT NULL,
    CONSTRAINT collection_bin_pk PRIMARY KEY (
        contract_no, waste_type_id, date_of_collection, bin_rfid
    ),
    CONSTRAINT cb_collection_fk FOREIGN KEY (
        contract_no, waste_type_id, date_of_collection
    )
        REFERENCES collection (
            contract_no, waste_type_id, date_of_collection
        ),
    CONSTRAINT cb_bin_fk FOREIGN KEY (bin_rfid)
        REFERENCES bin (bin_rfid),
    CONSTRAINT cb_kgs_ck CHECK (collected_kgs IS NULL OR collected_kgs >= 0),
    CONSTRAINT cb_overweight_ck CHECK (overweight IN ('Y', 'N'))
);

COMMENT ON TABLE local_authority IS 'Local government authority that contracts Clear Away for waste collection.';
COMMENT ON COLUMN local_authority.la_name IS 'Unique name of the local authority.';
COMMENT ON COLUMN local_authority.la_ceo_givname IS 'Given name of the local authority CEO.';
COMMENT ON COLUMN local_authority.la_ceo_famname IS 'Family name of the local authority CEO.';
COMMENT ON COLUMN local_authority.la_phone IS 'Contact phone number of the local authority.';
COMMENT ON COLUMN local_authority.la_area IS 'Total area of the local authority in square kilometres.';
COMMENT ON COLUMN local_authority.la_type IS 'Type of local authority.';

COMMENT ON TABLE owner IS 'Property owner recorded by Clear Away.';
COMMENT ON COLUMN owner.own_id IS 'Unique identifier assigned to an owner.';
COMMENT ON COLUMN owner.own_name IS 'Full name of the owner.';
COMMENT ON COLUMN owner.own_email IS 'Email address of the owner.';
COMMENT ON COLUMN owner.own_phone IS 'Phone number of the owner.';

COMMENT ON TABLE truck IS 'Truck used to perform collection runs.';
COMMENT ON COLUMN truck.truck_vin IS 'Vehicle Identification Number of the truck.';
COMMENT ON COLUMN truck.truck_rego IS 'Custom registration number of the truck.';
COMMENT ON COLUMN truck.truck_make IS 'Truck manufacturer.';
COMMENT ON COLUMN truck.truck_model IS 'Truck model.';
COMMENT ON COLUMN truck.truck_year IS 'Truck year.';

COMMENT ON TABLE waste_type IS 'Type of waste collected by Clear Away.';
COMMENT ON COLUMN waste_type.waste_type_id IS 'Unique identifier of the waste type.';
COMMENT ON COLUMN waste_type.waste_type_desc IS 'Description of the waste type.';

COMMENT ON TABLE street IS 'Street within a local authority area.';
COMMENT ON COLUMN street.la_name IS 'Local authority responsible for the street.';
COMMENT ON COLUMN street.str_id IS 'Street identifier unique within a local authority.';
COMMENT ON COLUMN street.str_name IS 'Name of the street.';
COMMENT ON COLUMN street.str_length IS 'Length of the street in metres.';
COMMENT ON COLUMN street.str_surface IS 'Road surface type.';
COMMENT ON COLUMN street.str_lanes IS 'Number of lanes on the street.';

COMMENT ON TABLE property IS 'Property located on a street.';
COMMENT ON COLUMN property.la_name IS 'Local authority of the property.';
COMMENT ON COLUMN property.str_id IS 'Street identifier of the property.';
COMMENT ON COLUMN property.prop_no IS 'Property number within the street.';

COMMENT ON TABLE property_owner IS 'Associative relation between property and owner.';
COMMENT ON COLUMN property_owner.prop_owner_id IS 'Surrogate identifier for a property ownership record.';
COMMENT ON COLUMN property_owner.la_name IS 'Local authority of the owned property.';
COMMENT ON COLUMN property_owner.str_id IS 'Street identifier of the owned property.';
COMMENT ON COLUMN property_owner.prop_no IS 'Property number of the owned property.';
COMMENT ON COLUMN property_owner.own_id IS 'Owner linked to the property.';

COMMENT ON TABLE contract IS 'Contract signed between a local authority and Clear Away.';
COMMENT ON COLUMN contract.contract_no IS 'Unique contract number.';
COMMENT ON COLUMN contract.contract_start_date IS 'Start date of the contract.';
COMMENT ON COLUMN contract.contract_end_date IS 'End date of the contract.';
COMMENT ON COLUMN contract.la_name IS 'Local authority that signed the contract.';

COMMENT ON TABLE bin_type IS 'Bin size available for a waste type.';
COMMENT ON COLUMN bin_type.waste_type_id IS 'Waste type for the bin type.';
COMMENT ON COLUMN bin_type.bt_size IS 'Capacity of the bin in litres.';
COMMENT ON COLUMN bin_type.bt_std_cost IS 'Standard supply cost of the bin type.';

COMMENT ON TABLE contract_waste IS 'Waste type covered under a contract.';
COMMENT ON COLUMN contract_waste.contract_no IS 'Contract covering the waste type.';
COMMENT ON COLUMN contract_waste.waste_type_id IS 'Waste type covered by the contract.';
COMMENT ON COLUMN contract_waste.collection_frequency IS 'Frequency of collection for this waste type under the contract.';
COMMENT ON COLUMN contract_waste.collection_cost_per_kg IS 'Collection cost per kilogram for the waste type under the contract.';

COMMENT ON TABLE contract_bin_type IS 'Bin type available under a contract with contract-specific cost.';
COMMENT ON COLUMN contract_bin_type.contract_bin_type_id IS 'Surrogate identifier for the contract bin type.';
COMMENT ON COLUMN contract_bin_type.contract_no IS 'Contract under which the bin type is supplied.';
COMMENT ON COLUMN contract_bin_type.waste_type_id IS 'Waste type of the bin type.';
COMMENT ON COLUMN contract_bin_type.bt_size IS 'Size of the bin type in litres.';
COMMENT ON COLUMN contract_bin_type.contract_bin_cost IS 'Contract-specific supply cost of the bin type.';

COMMENT ON TABLE bin IS 'Individual RFID-tagged bin supplied to a property.';
COMMENT ON COLUMN bin.bin_rfid IS 'RFID tag that uniquely identifies the bin.';
COMMENT ON COLUMN bin.bin_supply_date IS 'Date the bin was supplied to the property.';
COMMENT ON COLUMN bin.bin_replace_reason IS 'Reason for replacement if the bin replaced a damaged or lost bin.';
COMMENT ON COLUMN bin.la_name IS 'Local authority of the property the bin is assigned to.';
COMMENT ON COLUMN bin.str_id IS 'Street identifier of the property the bin is assigned to.';
COMMENT ON COLUMN bin.prop_no IS 'Property number the bin is assigned to.';
COMMENT ON COLUMN bin.contract_bin_type_id IS 'Contract bin type under which the bin was supplied.';

COMMENT ON TABLE collection IS 'Collection run for a waste type under a contract on a date.';
COMMENT ON COLUMN collection.contract_no IS 'Contract under which the collection occurs.';
COMMENT ON COLUMN collection.waste_type_id IS 'Waste type collected.';
COMMENT ON COLUMN collection.date_of_collection IS 'Date of the collection run.';
COMMENT ON COLUMN collection.truck_vin IS 'Truck used for the collection run.';

COMMENT ON TABLE collection_bin IS 'Bin detected during a collection run.';
COMMENT ON COLUMN collection_bin.contract_no IS 'Contract number of the collection run.';
COMMENT ON COLUMN collection_bin.waste_type_id IS 'Waste type of the collection run.';
COMMENT ON COLUMN collection_bin.date_of_collection IS 'Date of the collection run.';
COMMENT ON COLUMN collection_bin.bin_rfid IS 'RFID of the bin collected or detected.';
COMMENT ON COLUMN collection_bin.collected_kgs IS 'Weight collected from the bin in kilograms.';
COMMENT ON COLUMN collection_bin.overweight IS 'Indicates whether the bin was overweight, Y or N.';
