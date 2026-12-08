CREATE TABLE vehicles (
    vehicle_id INT PRIMARY KEY,
    vehicle_owner VARCHAR(100),
    vehicle_type VARCHAR(50)
);

CREATE TABLE officers (
    officer_id INT PRIMARY KEY,
    officer_name VARCHAR(100),
    officer_station VARCHAR(100)
);

CREATE TABLE violations (
    vehicle_id INT,
    officer_id INT,
    violation_date DATE,
    fine_amount DECIMAL(8,2),
    violation_status VARCHAR(20),
    PRIMARY KEY (vehicle_id, officer_id),
    FOREIGN KEY (vehicle_id) REFERENCES vehicles(vehicle_id),
    FOREIGN KEY (officer_id) REFERENCES officers(officer_id)
);


