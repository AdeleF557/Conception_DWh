------------------------
-- Création des Hubs 
----------------------
CREATE TABLE IF NOT EXISTS hub_customer (
    customer_hashkey CHAR(32) PRIMARY KEY,
    customer_id INTEGER NOT NULL UNIQUE,
    load_date TIMESTAMP NOT NULL,
    record_source VARCHAR(50) NOT NULL
);

CREATE TABLE IF NOT EXISTS hub_employee (
    employee_hashkey CHAR(32) PRIMARY KEY,
    employee_id INTEGER NOT NULL UNIQUE,
    load_date TIMESTAMP NOT NULL,
    record_source VARCHAR(50) NOT NULL
);

CREATE TABLE IF NOT EXISTS hub_invoice (
    invoice_hashkey CHAR(32) PRIMARY KEY,
    invoice_id INTEGER NOT NULL UNIQUE,
    load_date TIMESTAMP NOT NULL,
    record_source VARCHAR(50) NOT NULL
);

CREATE TABLE IF NOT EXISTS hub_invoiceline (
    invoiceline_hashkey CHAR(32) PRIMARY KEY,
    invoiceline_id INTEGER NOT NULL UNIQUE,
    load_date TIMESTAMP NOT NULL,
    record_source VARCHAR(50) NOT NULL
);

CREATE TABLE IF NOT EXISTS hub_track (
    track_hashkey CHAR(32) PRIMARY KEY,
    track_id INTEGER NOT NULL UNIQUE,
    load_date TIMESTAMP NOT NULL,
    record_source VARCHAR(50) NOT NULL
);

------------------------------------------
-- Création des Hubs de Localisation
------------------------------------------
CREATE TABLE IF NOT EXISTS hub_customerlocation (
    location_hashkey CHAR(32) PRIMARY KEY,
    address TEXT NOT NULL,
    city VARCHAR(100) NOT NULL,
    state VARCHAR(100),
    country VARCHAR(100) NOT NULL,
    postal_code VARCHAR(20),
    load_date TIMESTAMP NOT NULL,
    record_source VARCHAR(50) NOT NULL,
    UNIQUE(address, city, state, country)
);

CREATE TABLE IF NOT EXISTS hub_employeelocation (
    location_hashkey CHAR(32) PRIMARY KEY,
    address TEXT NOT NULL,
    city VARCHAR(100) NOT NULL,
    state VARCHAR(100) NOT NULL,
    country VARCHAR(100) NOT NULL,
    postal_code VARCHAR(20),
    load_date TIMESTAMP NOT NULL,
    record_source VARCHAR(50) NOT NULL,
    UNIQUE(address, city, state, country)
);

CREATE TABLE IF NOT EXISTS hub_invoicelocation (
    location_hashkey CHAR(32) PRIMARY KEY,
    address TEXT NOT NULL,
    city VARCHAR(100) NOT NULL,
    state VARCHAR(100),
    country VARCHAR(100) NOT NULL,
    postal_code VARCHAR(20),
    load_date TIMESTAMP NOT NULL,
    record_source VARCHAR(50) NOT NULL,
    UNIQUE(address, city, state, country)
);

------------------------------------------
-- Création des Hubs Descriptifs
------------------------------------------
CREATE TABLE IF NOT EXISTS hub_customercompany (
    company_hashkey CHAR(32) PRIMARY KEY,
    company_name VARCHAR(255) NOT NULL UNIQUE,
    load_date TIMESTAMP NOT NULL,
    record_source VARCHAR(50) NOT NULL
);

CREATE TABLE IF NOT EXISTS hub_employeetitle (
    title_hashkey CHAR(32) PRIMARY KEY,
    title_name VARCHAR(255) NOT NULL UNIQUE,
    load_date TIMESTAMP NOT NULL,
    record_source VARCHAR(50) NOT NULL
);

------------------------------------------
-- Création des Liens entre les Hubs
------------------------------------------
CREATE TABLE IF NOT EXISTS Link_Customer_CustomerCompany (
    link_hashkey CHAR(32) PRIMARY KEY,
    customer_hashkey CHAR(32) NOT NULL REFERENCES hub_customer(customer_hashkey),
    company_hashkey CHAR(32) NOT NULL REFERENCES hub_customercompany(company_hashkey),
    load_date TIMESTAMP NOT NULL,
    record_source VARCHAR(50) NOT NULL,
    UNIQUE(customer_hashkey, company_hashkey)
);

CREATE TABLE IF NOT EXISTS Link_Customer_CustomerLocation (
    link_hashkey CHAR(32) PRIMARY KEY,
    customer_hashkey CHAR(32) NOT NULL REFERENCES hub_customer(customer_hashkey),
    location_hashkey CHAR(32) NOT NULL REFERENCES hub_customerlocation(location_hashkey),
    load_date TIMESTAMP NOT NULL,
    record_source VARCHAR(50) NOT NULL,
    UNIQUE(customer_hashkey, location_hashkey)
);

CREATE TABLE IF NOT EXISTS Link_Employee_EmployeeTitle (
    link_hashkey CHAR(32) PRIMARY KEY,
    employee_hashkey CHAR(32) NOT NULL REFERENCES hub_employee(employee_hashkey),
    title_hashkey CHAR(32) NOT NULL REFERENCES hub_employeetitle(title_hashkey),
    load_date TIMESTAMP NOT NULL,
    record_source VARCHAR(50) NOT NULL,
    UNIQUE(employee_hashkey, title_hashkey)
);

CREATE TABLE IF NOT EXISTS Link_Employee_EmployeeLocation (
    link_hashkey CHAR(32) PRIMARY KEY,
    employee_hashkey CHAR(32) NOT NULL REFERENCES hub_employee(employee_hashkey),
    location_hashkey CHAR(32) NOT NULL REFERENCES hub_employeelocation(location_hashkey),
    load_date TIMESTAMP NOT NULL,
    record_source VARCHAR(50) NOT NULL,
    UNIQUE(employee_hashkey, location_hashkey)
);

CREATE TABLE IF NOT EXISTS Link_Invoice_InvoiceLocation (
    link_hashkey CHAR(32) PRIMARY KEY,
    invoice_hashkey CHAR(32) NOT NULL REFERENCES hub_invoice(invoice_hashkey),
    location_hashkey CHAR(32) NOT NULL REFERENCES hub_invoicelocation(location_hashkey),
    load_date TIMESTAMP NOT NULL,
    record_source VARCHAR(50) NOT NULL,
    UNIQUE(invoice_hashkey, location_hashkey)
);

CREATE TABLE IF NOT EXISTS Link_Customer_Invoice (
    link_hashkey CHAR(32) PRIMARY KEY,
    customer_hashkey CHAR(32) NOT NULL REFERENCES hub_customer(customer_hashkey),
    invoice_hashkey CHAR(32) NOT NULL REFERENCES hub_invoice(invoice_hashkey),
    load_date TIMESTAMP NOT NULL,
    record_source VARCHAR(50) NOT NULL,
    UNIQUE(customer_hashkey, invoice_hashkey)
);

CREATE TABLE IF NOT EXISTS Link_Employee_Invoice (
    link_hashkey CHAR(32) PRIMARY KEY,
    employee_hashkey CHAR(32) NOT NULL REFERENCES hub_employee(employee_hashkey),
    invoice_hashkey CHAR(32) NOT NULL REFERENCES hub_invoice(invoice_hashkey),
    load_date TIMESTAMP NOT NULL,
    record_source VARCHAR(50) NOT NULL,
    UNIQUE(employee_hashkey, invoice_hashkey)
);

CREATE TABLE IF NOT EXISTS Link_Invoice_InvoiceLine (
    link_hashkey CHAR(32) PRIMARY KEY,
    invoice_hashkey CHAR(32) NOT NULL REFERENCES hub_invoice(invoice_hashkey),
    invoiceline_hashkey CHAR(32) NOT NULL REFERENCES hub_invoiceline(invoiceline_hashkey),
    load_date TIMESTAMP NOT NULL,
    record_source VARCHAR(50) NOT NULL,
    UNIQUE(invoice_hashkey, invoiceline_hashkey)
);

CREATE TABLE IF NOT EXISTS Link_InvoiceLine_Track (
    link_hashkey CHAR(32) PRIMARY KEY,
    invoiceline_hashkey CHAR(32) NOT NULL REFERENCES hub_invoiceline(invoiceline_hashkey),
    track_hashkey CHAR(32) NOT NULL REFERENCES hub_track(track_hashkey),
    load_date TIMESTAMP NOT NULL,
    record_source VARCHAR(50) NOT NULL,
    UNIQUE(invoiceline_hashkey, track_hashkey)
);

CREATE TABLE IF NOT EXISTS Link_Employee_Customer (
    link_hashkey CHAR(32) PRIMARY KEY,
    employee_hashkey CHAR(32) NOT NULL REFERENCES hub_employee(employee_hashkey),
    customer_hashkey CHAR(32) NOT NULL REFERENCES hub_customer(customer_hashkey),
    relationship_type VARCHAR(50), 
    start_date DATE,
    end_date DATE,
    load_date TIMESTAMP NOT NULL,
    record_source VARCHAR(50) NOT NULL,
    UNIQUE(employee_hashkey, customer_hashkey, relationship_type)
);

------------------------------------------
-- Satellites pour Hubs Principaux
------------------------------------------
CREATE TABLE IF NOT EXISTS sat_customer (
    customer_hashkey CHAR(32) NOT NULL REFERENCES hub_customer(customer_hashkey),
    load_date TIMESTAMP NOT NULL,
    load_end_date TIMESTAMP,
    record_source VARCHAR(50) NOT NULL,
    first_name VARCHAR(255),
    last_name VARCHAR(255),
    email VARCHAR(255),
    phone VARCHAR(50),
    PRIMARY KEY (customer_hashkey, load_date)
);

CREATE TABLE IF NOT EXISTS sat_employee (
    employee_hashkey CHAR(32) NOT NULL REFERENCES hub_employee(employee_hashkey),
    load_date TIMESTAMP NOT NULL,
    load_end_date TIMESTAMP,
    record_source VARCHAR(50) NOT NULL,
    first_name VARCHAR(255),
    last_name VARCHAR(255),
    birth_date DATE,
    hire_date DATE,
    phone VARCHAR(50),
    fax VARCHAR(50),
    email VARCHAR(255),
    PRIMARY KEY (employee_hashkey, load_date)
);

CREATE TABLE IF NOT EXISTS sat_invoice (
    invoice_hashkey CHAR(32) NOT NULL REFERENCES hub_invoice(invoice_hashkey),
    load_date TIMESTAMP NOT NULL,
    load_end_date TIMESTAMP,
    record_source VARCHAR(50) NOT NULL,
    invoice_date TIMESTAMP NOT NULL,
    PRIMARY KEY (invoice_hashkey, load_date)
);

CREATE TABLE IF NOT EXISTS sat_invoiceline (
   invoiceline_hashkey CHAR(32) NOT NULL REFERENCES hub_invoiceline(invoiceline_hashkey),
   load_date TIMESTAMP NOT NULL,
   load_end_date TIMESTAMP,
   record_source VARCHAR(50) NOT NULL,
   quantity INTEGER NOT NULL,
   unit_price NUMERIC(10,2) NOT NULL,
   discount NUMERIC(5,2) DEFAULT 0.00,
   line_total NUMERIC(10,2) GENERATED ALWAYS AS (quantity * unit_price * (1 - discount)) STORED,
   PRIMARY KEY (invoiceline_hashkey, load_date)
   );

CREATE TABLE IF NOT EXISTS sat_track (
    track_hashkey CHAR(32) NOT NULL REFERENCES hub_track(track_hashkey),
    load_date TIMESTAMP NOT NULL,
    load_end_date TIMESTAMP,
    record_source VARCHAR(50) NOT NULL,
    track_name VARCHAR(255) NOT NULL,
    PRIMARY KEY (track_hashkey, load_date)
);

------------------------------------------
-- Satellites pour Hubs de Localisation
------------------------------------------
CREATE TABLE IF NOT EXISTS sat_customerlocation (
    location_hashkey CHAR(32) NOT NULL REFERENCES hub_customerlocation(location_hashkey),
    load_date TIMESTAMP NOT NULL,
    load_end_date TIMESTAMP,
    record_source VARCHAR(50) NOT NULL,
    address TEXT,
    city VARCHAR(100),
    state VARCHAR(100),
    country VARCHAR(100),
    PRIMARY KEY (location_hashkey, load_date)
);

CREATE TABLE IF NOT EXISTS sat_employeelocation (
    location_hashkey CHAR(32) NOT NULL REFERENCES hub_employeelocation(location_hashkey),
    load_date TIMESTAMP NOT NULL,
    load_end_date TIMESTAMP,
    record_source VARCHAR(50) NOT NULL,
    address TEXT,
    city VARCHAR(100),
    state VARCHAR(100),
    country VARCHAR(100),
    PRIMARY KEY (location_hashkey, load_date)
);

CREATE TABLE IF NOT EXISTS sat_invoicelocation (
    location_hashkey CHAR(32) NOT NULL REFERENCES hub_invoicelocation(location_hashkey),
    load_date TIMESTAMP NOT NULL,
    load_end_date TIMESTAMP,
    record_source VARCHAR(50) NOT NULL,
    billing_address TEXT,
    billing_city VARCHAR(100),
    billing_state VARCHAR(100),
    billing_country VARCHAR(100),
    PRIMARY KEY (location_hashkey, load_date)
);

------------------------------------------
-- Satellites pour Hubs Descriptifs
------------------------------------------
CREATE TABLE IF NOT EXISTS sat_customercompany (
    company_hashkey CHAR(32) NOT NULL REFERENCES hub_customercompany(company_hashkey),
    load_date TIMESTAMP NOT NULL,
    load_end_date TIMESTAMP,
    record_source VARCHAR(50) NOT NULL,
    company_name VARCHAR(255) NOT NULL,
    PRIMARY KEY (company_hashkey, load_date)
);

CREATE TABLE IF NOT EXISTS sat_employeetitle (
    title_hashkey CHAR(32) NOT NULL REFERENCES hub_employeetitle(title_hashkey),
    load_date TIMESTAMP NOT NULL,
    load_end_date TIMESTAMP,
    record_source VARCHAR(50) NOT NULL,
    title_name VARCHAR(255) NOT NULL,
    job_description TEXT,
    salary_range VARCHAR(50),
    department VARCHAR(100),
    PRIMARY KEY (title_hashkey, load_date)
);

