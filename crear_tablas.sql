CREATE TABLE Staff (
    staff_id SERIAL PRIMARY KEY,
    staff_name VARCHAR(100) NOT NULL,
    phone VARCHAR(20),
    email VARCHAR(100)
);

CREATE TABLE Customers (
    customer_id SERIAL PRIMARY KEY,
    customer_name VARCHAR(100) NOT NULL,
    phone VARCHAR(20),
    email VARCHAR(100),
    address VARCHAR(200)
);

CREATE TABLE Ref_Garment_Types (
    garment_type_code SERIAL PRIMARY KEY,
    garment_type_description VARCHAR(100) NOT NULL,
    days_to_clean INT NOT NULL DEFAULT 1
);

CREATE TABLE Ref_Repair_Types (
    repair_type_code SERIAL PRIMARY KEY,
    repair_type_description VARCHAR(100) NOT NULL,
    standard_price DECIMAL(10,2) NOT NULL DEFAULT 0.00
);

CREATE TABLE Ref_Complaint_Types (
    complaint_type_code SERIAL PRIMARY KEY,
    complaint_type_description VARCHAR(100) NOT NULL
);

CREATE TABLE Garments (
    garment_id SERIAL PRIMARY KEY,
    customer_id INT NOT NULL,
    garment_type_code INT NOT NULL,
    staff_id INT NOT NULL,
    cost DECIMAL(10,2) NOT NULL DEFAULT 0.00,
    brought_in_date DATE NOT NULL DEFAULT CURRENT_DATE,
    expected_return_date DATE,
    actual_return_date DATE,
    pickup_date DATE,
    notes_or_special_reqmts VARCHAR(300),
    other_details VARCHAR(300),
    FOREIGN KEY (customer_id) REFERENCES Customers(customer_id),
    FOREIGN KEY (garment_type_code) REFERENCES Ref_Garment_Types(garment_type_code),
    FOREIGN KEY (staff_id) REFERENCES Staff(staff_id)
);

CREATE TABLE Repairs (
    repair_id SERIAL PRIMARY KEY,
    garment_id INT NOT NULL,
    repair_type_code INT NOT NULL,
    repair_cost DECIMAL(10,2) NOT NULL DEFAULT 0.00,
    repair_details VARCHAR(300),
    notes_or_special_reqmts VARCHAR(300),
    FOREIGN KEY (garment_id) REFERENCES Garments(garment_id),
    FOREIGN KEY (repair_type_code) REFERENCES Ref_Repair_Types(repair_type_code)
);

CREATE TABLE Stains (
    stain_id SERIAL PRIMARY KEY,
    garment_id INT NOT NULL,
    stain_details VARCHAR(300),
    FOREIGN KEY (garment_id) REFERENCES Garments(garment_id)
);

CREATE TABLE Complaints (
    complaint_id SERIAL PRIMARY KEY,
    complaint_type_code INT NOT NULL,
    customer_id INT NOT NULL,
    garment_id INT NOT NULL,
    complaint_details VARCHAR(300),
    FOREIGN KEY (complaint_type_code) REFERENCES Ref_Complaint_Types(complaint_type_code),
    FOREIGN KEY (customer_id) REFERENCES Customers(customer_id),
    FOREIGN KEY (garment_id) REFERENCES Garments(garment_id)
);

ALTER TABLE Garments ADD CONSTRAINT chk_cost CHECK (cost >= 0);
ALTER TABLE Repairs ADD CONSTRAINT chk_repair_cost CHECK (repair_cost >= 0);
ALTER TABLE Ref_Repair_Types ADD CONSTRAINT chk_standard_price CHECK (standard_price >= 0);
ALTER TABLE Ref_Garment_Types ADD CONSTRAINT chk_days_to_clean CHECK (days_to_clean > 0);